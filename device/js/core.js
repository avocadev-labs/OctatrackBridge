// core.js — MIDI side of the Octatrack Bridge (Max "js", ES5). build_bridge.py prepends model.js + connection.js
// -> otcore.js.
// Every controllable CC is a Live parameter named p<index> (model.js order), so Live can automate and record it.
// inlet 0: init | p <i> <v> (a parameter changed) | ui <i> <v> (panel edit) | sel <track> | chmode|first|auto|pcch <v>
//          | act <name> | note <n> | send | link <sel> <v> (from the OT Crossfader device) | hello (panel wants every value)
//          | portscan, port <name…>, portsdone (one [midiinfo] scan, every POLL_MS) | page <p> (panel page)
//          | bankcount <n> (live.banks' answer to getcount)
// inlet 1: MIDI bytes from [midiin]
// outlet 0: MIDI bytes -> [midiout]   outlet 1: panel   outlet 2: link -> the OT Crossfader device
// outlet 3: live.banks (Push): every bank is rewritten on init, bank 0 again on each track / page change
// After every scan both the panel and the link get "unit 1|0": is the Octatrack connected (connection.js).
// Nothing is transmitted until ARM_MS after load, so recalling a set never sends anything.
inlets = 2; outlets = 4;

var ARM_MS = 800;
var values = [];
for (var i0 = 0; i0 < PARAM_COUNT; i0++) values.push(0);
var chans = {mode: "track", first: 1, auto: 10, pc: 9};
var selected = 0;
var armed = false;
var fromHw = {};            // parameter index -> value just set from the unit's own CC: not echoed back
var rx = {status: 0, data: [], msb: 0};
var device = null;          // this device's patcher, for getnamed("p<i>")
var scanned = [];           // port names of the scan in progress
var lastRxAt = -1e9;        // when the unit last sent a CC / Program Change
var track = null;           // LiveAPI on this device's track: its MIDI routing lists name the ports Live sees
var page = 0;               // the panel page (PANEL_PAGES): Push bank 0 follows it and the selected track
var banksReady = false;     // live.banks has answered getcount: banks exist and bank 0 can be edited

function init() {
    armed = false;
    banksReady = false;
    device = this.patcher || null;
    outlet(3, "getcount");
    if (typeof Task === "function") new Task(function () { armed = true; }, this).schedule(ARM_MS);
    else armed = true;
}

function hello() { outlet(1, ["vals"].concat(values)); }

// ------------------------------------------------------------------ parameters -> MIDI

/** A parameter object output a value (mouse in Live, automation, recall, or our own setParam). */
function p(i, v) {
    i = Math.round(i);
    if (i < 0 || i >= PARAM_COUNT) return;
    values[i] = v;
    outlet(1, "val", i, v);
    if (i === IDX_XFADE || i === IDX_SCENE_A || i === IDX_SCENE_B) outlet(2, "link", i, v);
    if (fromHw[i] === v) { delete fromHw[i]; return; }
    if (armed) transmit(i);
}

function transmit(i) {
    var d = describeParam(i);
    var ch = paramChannel(i, chans) - 1;
    if (d.kind === "bank" || d.kind === "pattern") {
        var pc = programChange(values[IDX_BANK], values[IDX_PATTERN]);
        bytes([0xB0 | ch, 0, pc.msb, 0xC0 | ch, pc.program]);
    } else {
        bytes([0xB0 | ch, d.cc, ccValue(i, values[i])]);
    }
}

/** The panel (or the link) changes a parameter: through the Live parameter, so Live records it. */
function ui(i, v) { setParam(Math.round(i), v); }

function setParam(i, v) {
    var obj = device ? device.getnamed("p" + i) : null;
    if (obj) obj.message(v);
    else p(i, v);                       // node tests: no patcher
}

function sel(t) { selected = Math.max(0, Math.min(TRACKS - 1, Math.round(t))); followBank(); }
function setpage(v) { page = Math.max(0, Math.min(PANEL_PAGES.length - 1, Math.round(v))); followBank(); }

// ------------------------------------------------------------------ Push banks

/**
 * live.banks reported how many banks the device holds (saved with it): edit those, create the missing ones, drop
 * the rest, so a set saved with an older layout ends up with exactly allBanks().
 */
function bankcount(n) {
    var banks = allBanks(selected, page);
    for (var b = 0; b < banks.length; b++) outlet(3, bankMessage(b < n ? "edit" : "new", b, banks[b]));
    for (var d = n - 1; d >= banks.length; d--) outlet(3, "delete", d);
    banksReady = true;
}

function followBank() {
    if (banksReady) outlet(3, bankMessage("edit", 0, selectedBank(selected, page)));
}
function chmode(v) { chans.mode = v ? "auto" : "track"; status(); }
function first(v) { chans.first = Math.max(1, Math.min(16 - TRACKS + 1, Math.round(v))); status(); }
function auto(v) { chans.auto = Math.max(1, Math.min(16, Math.round(v))); status(); }
function pcch(v) { chans.pc = Math.max(1, Math.min(16, Math.round(v))); status(); }

function status() {
    outlet(1, "chans", chans.mode === "auto" ? 1 : 0, chans.first, chans.auto, chans.pc);
}

/** RESYNC (otsync.js): the crossfader and both scene slots again, unconditionally. */
function send() {
    if (!armed) return;
    transmit(IDX_SCENE_A); transmit(IDX_SCENE_B); transmit(IDX_XFADE);
}

/**
 * Panel actions that are not parameters (UM C.7): one-shot trig arming and the value dump request.
 * @param name  arm | disarm (selected track's sample trigs) | armrec | disarmrec | armall | disarmall | dump
 */
function act(name) {
    if (!armed) return;
    var t = activeChannel(chans, selected);
    var cc = {arm: CC_ARM_TRACK, disarm: CC_ARM_TRACK, armrec: CC_ARM_RECORDER, disarmrec: CC_ARM_RECORDER,
        armall: CC_ARM_ALL, disarmall: CC_ARM_ALL, dump: CC_DUMP}[name];
    if (cc === undefined) return;
    var v = name === "dump" || name.indexOf("dis") === 0 ? 0 : 127;
    bytes([0xB0 | (t - 1), cc, v]);
}

/**
 * A PLAY / REC trig key: one note of the unit's STANDARD note map, on then off at once (the unit acts on note on;
 * the off keeps hung-note logic out of it). @param n  0..127
 */
function note(n) {
    if (!armed) return;
    var ch = noteChannel(Math.round(n), chans, selected) - 1;
    bytes([0x90 | ch, Math.round(n), 127, 0x80 | ch, Math.round(n), 0]);
}

/** The OT Crossfader device moved the fader or picked a scene. */
function link(i, v) {
    i = Math.round(i);
    if ((i === IDX_XFADE || i === IDX_SCENE_A || i === IDX_SCENE_B) && values[i] !== v) setParam(i, v);
}

// ------------------------------------------------------------------ MIDI in -> parameters

function msg_int(b) {
    if (inlet === 1) midiByte(b);
}

function midiByte(b) {
    if (b >= 0xF8) return;                              // realtime: Live keeps clock out of tracks anyway
    if (b >= 0x80) { rx.status = b < 0xF0 ? b : 0; rx.data = []; return; }
    if (!rx.status) return;
    rx.data.push(b);
    var type = rx.status & 0xF0, ch = (rx.status & 0x0F) + 1;
    if (type === 0xC0) { fromUnit(ch, -1, b); rx.data = []; }
    else if (rx.data.length === 2) {
        if (type === 0xB0) fromUnit(ch, rx.data[0], rx.data[1]);
        rx.data = [];
    }
}

/** A CC (cc >= 0) or Program Change (cc = -1) from the unit. */
function fromUnit(ch, cc, v) {
    lastRxAt = new Date().getTime();
    outlet(1, "rx");
    if (cc === 0 && ch === chans.pc) { rx.msb = v; return; }
    if (cc < 0) {
        if (ch !== chans.pc) return;
        var bp = fromProgramChange(rx.msb, v);
        fromUnitParam(IDX_BANK, bp.bank);
        fromUnitParam(IDX_PATTERN, bp.pattern);
        return;
    }
    var i = paramForCC(ch, cc, chans, selected);
    if (i >= 0) fromUnitParam(i, isToggle(i) ? (v ? 1 : 0) : Math.min(v, paramMax(i)));
}

function fromUnitParam(i, v) {
    outlet(1, "heard", i, v);           // the panel draws this value as confirmed by the unit, not assumed
    if (values[i] === v) return;
    fromHw[i] = v;
    setParam(i, v);
}

// ------------------------------------------------------------------ is the unit connected

function portscan() { scanned = []; }

/** One port name from [midiinfo] (a name with spaces may arrive as several atoms). */
function port() { scanned.push(arrayfromargs(arguments).join(" ")); }

/** The scan is complete: tell the panel and the OT Crossfader whether the unit is there. */
function portsdone() {
    var connected = unitConnected(scanned, scanned.length ? [] : livePorts(), new Date().getTime() - lastRxAt);
    outlet(1, "unit", connected);
    outlet(2, "unit", connected);
}

/** The MIDI ports Live offers this track (only those with Track or Remote on in Live's settings). */
function livePorts() {
    if (!track && typeof LiveAPI === "function") track = new LiveAPI("this_device canonical_parent");
    if (!track || track.type !== "Track") return [];     // a rack chain has no routing lists
    return routingNames(track.get("available_input_routing_types"))
        .concat(routingNames(track.get("available_output_routing_types")));
}

function bytes(list) {
    for (var k = 0; k < list.length; k++) outlet(0, list[k]);
    outlet(1, "tx");
}

if (typeof module !== "undefined") {
    module.exports = {init: init, hello: hello, p: p, ui: ui, sel: sel, chmode: chmode, first: first, auto: auto,
        pcch: pcch, send: send, act: act, note: note, link: link, midiByte: midiByte, values: values, chans: chans,
        setpage: setpage, bankcount: bankcount,
        portscan: portscan, port: port, portsdone: portsdone,
        arm: function () { armed = true; }};
}
