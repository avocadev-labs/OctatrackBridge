// model.js \u2014 the Octatrack MKII's MIDI surface as pure rules (ES5, no Max or Live calls), shared by the panel (jsui)
// and the core (js); the builders prepend it to both and node tests require it directly.
// Facts: UM Appendix C.7 + ~/Documents/Research/reports/octatrack_midi_map.csv (OS 1.40C / OCTABAM1).

var TRACKS = 8;
var SCENES = 16;
var BANKS = 16;                     // A..P
var PATTERNS = 16;
var BANK_NAMES = "ABCDEFGHIJKLMNOP";

// The six data-entry knobs A..F on each page, CC 16..45 (UM C.7). SRC names are the Flex/Static machine's; Thru,
// Neighbor and Pickup machines and every FX type rename them on the unit, which this device cannot read.
var PAGES = [
    {id: "src", label: "SRC", first: 16, names: ["PTCH", "STRT", "LEN", "RATE", "RTRG", "RTIM"]},
    {id: "amp", label: "AMP", first: 22, names: ["ATK", "HOLD", "REL", "VOL", "BAL", "\u2014"]},
    {id: "lfo", label: "LFO", first: 28, names: ["SPD1", "SPD2", "SPD3", "DEP1", "DEP2", "DEP3"]},
    {id: "fx1", label: "FX1", first: 34, names: ["FX A", "FX B", "FX C", "FX D", "FX E", "FX F"]},
    {id: "fx2", label: "FX2", first: 40, names: ["FX A", "FX B", "FX C", "FX D", "FX E", "FX F"]}
];
var KNOBS = "ABCDEF";
var CENTERED = {16: 1, 26: 1};      // PTCH and BAL read as -64..+63 on the unit

// Per track, in parameter order: the 30 page knobs, then these (UM C.7).
var TRACK_EXTRA = [
    {cc: 46, name: "LEVEL"}, {cc: 47, name: "CUE LVL"}, {cc: 49, name: "MUTE", toggle: 1},
    {cc: 50, name: "SOLO", toggle: 1}, {cc: 51, name: "CUE", toggle: 1}, {cc: 57, name: "PU AB"},
    {cc: 58, name: "PU CD"}
];
var TRACK_CCS = [];
(function () {
    for (var p = 0; p < PAGES.length; p++) for (var k = 0; k < 6; k++) TRACK_CCS.push(PAGES[p].first + k);
    for (var e = 0; e < TRACK_EXTRA.length; e++) TRACK_CCS.push(TRACK_EXTRA[e].cc);
})();
var PER_TRACK = TRACK_CCS.length;   // 37

// Global CCs, sent on the AUTO channel: crossfader, scene slots, the OT's eight MIDI-track mutes and solos.
var CC_XFADE = 48, CC_SCENE_A = 55, CC_SCENE_B = 56;
var GLOBAL_CCS = [CC_XFADE, CC_SCENE_A, CC_SCENE_B];
(function () { for (var m = 112; m <= 127; m++) GLOBAL_CCS.push(m); })();
// The unit SENDS the crossfader and scene slots on its lowest audio-track channel not shared with a MIDI track
// (octatrack_midi_map.csv CC 48/55/56; Octabam report), which this device cannot know (TRIG CHs may differ from
// FIRST, and auto mode has none), so they are heard on every channel. They are global and no track CC, so nothing
// else is mistaken for them. It still SENDS them on AUTO only, where the unit receives them.
var ANY_CHANNEL_CCS = [CC_XFADE, CC_SCENE_A, CC_SCENE_B];
var GLOBAL_BASE = TRACKS * PER_TRACK;                   // 296
var IDX_XFADE = GLOBAL_BASE, IDX_SCENE_A = GLOBAL_BASE + 1, IDX_SCENE_B = GLOBAL_BASE + 2;
var IDX_BANK = GLOBAL_BASE + GLOBAL_CCS.length;         // Program Change, not CC
var IDX_PATTERN = IDX_BANK + 1;
var PARAM_COUNT = IDX_PATTERN + 1;                      // 317

// Actions (not parameters): one-shot trig arming and the value dump request (UM C.7).
var CC_ARM_TRACK = 52, CC_ARM_RECORDER = 53, CC_ARM_ALL = 54, CC_DUMP = 61;

/** Parameter index of a track CC. @param t 0..7 @param cc a TRACK_CCS member @return index or -1 */
function trackParam(t, cc) {
    var k = TRACK_CCS.indexOf(cc);
    return k < 0 || t < 0 || t >= TRACKS ? -1 : t * PER_TRACK + k;
}

/** Parameter index of knob 0..5 on a page for a track. */
function knobParam(t, page, knob) {
    return trackParam(t, PAGES[page].first + knob);
}

/** What a parameter index is. @return {kind: "track"|"global"|"bank"|"pattern", track, cc} */
function describeParam(i) {
    if (i < GLOBAL_BASE) return {kind: "track", track: Math.floor(i / PER_TRACK), cc: TRACK_CCS[i % PER_TRACK]};
    if (i < IDX_BANK) return {kind: "global", track: -1, cc: GLOBAL_CCS[i - GLOBAL_BASE]};
    return {kind: i === IDX_BANK ? "bank" : "pattern", track: -1, cc: -1};
}

/** Short name shown in Live's automation chooser, e.g. "T3 SRC B", "T1 LEVEL", "XFADE", "MIDI 4 MUTE". */
function paramName(i) {
    var d = describeParam(i);
    if (d.kind === "bank") return "BANK";
    if (d.kind === "pattern") return "PATTERN";
    if (d.kind === "global") {
        if (d.cc === CC_XFADE) return "XFADE";
        if (d.cc === CC_SCENE_A) return "SCENE A";
        if (d.cc === CC_SCENE_B) return "SCENE B";
        return "MIDI " + ((d.cc - 112) % 8 + 1) + (d.cc < 120 ? " MUTE" : " SOLO");
    }
    var prefix = "T" + (d.track + 1) + " ";
    if (d.cc <= 45) {
        var page = Math.floor((d.cc - 16) / 6);
        return prefix + PAGES[page].label + " " + KNOBS.charAt((d.cc - 16) % 6);
    }
    for (var e = 0; e < TRACK_EXTRA.length; e++) if (TRACK_EXTRA[e].cc === d.cc) return prefix + TRACK_EXTRA[e].name;
    return prefix + "CC" + d.cc;
}

/** The parameter's Live name ("OT T3 SRC B"): what Live, Push and live.banks know it by. */
function paramLongName(i) {
    return "OT " + paramName(i);
}

/** Highest value of a parameter (scenes 0..15 = scene 1..16, banks and patterns 0..15, toggles 0/1, else 0..127). */
function paramMax(i) {
    if (i === IDX_SCENE_A || i === IDX_SCENE_B || i === IDX_BANK || i === IDX_PATTERN) return 15;
    return isToggle(i) ? 1 : 127;
}

function isToggle(i) {
    var d = describeParam(i);
    if (d.kind === "global") return d.cc >= 112;
    if (d.kind !== "track") return false;
    for (var e = 0; e < TRACK_EXTRA.length; e++) if (TRACK_EXTRA[e].cc === d.cc) return !!TRACK_EXTRA[e].toggle;
    return false;
}

/** CC value to send for a parameter value (toggles: on = 127). */
function ccValue(i, v) {
    return isToggle(i) ? (v ? 127 : 0) : Math.max(0, Math.min(127, Math.round(v)));
}

/**
 * The MIDI channel a parameter goes out on.
 * @param i     parameter index
 * @param chans {mode: "track"|"auto", first: 1..9, auto: 1..16, pc: 1..16}
 *              "track": T1..T8 on first..first+7 (the unit's TRIG CHANNELs); "auto": everything on the AUTO
 *              channel, which only reaches the track that is active on the unit.
 */
function paramChannel(i, chans) {
    var d = describeParam(i);
    if (d.kind === "bank" || d.kind === "pattern") return chans.pc;
    if (d.kind === "global" || chans.mode === "auto") return chans.auto;
    return chans.first + d.track;
}

/**
 * The parameter an incoming CC belongs to, or -1.
 * @param ch       1..16
 * @param cc       0..127
 * @param chans    as for paramChannel
 * @param selected the track shown on the panel: in auto mode the unit's active track is assumed to be it
 * @return the parameter index; crossfader and scene slots on any channel, MIDI mute/solo on AUTO
 */
function paramForCC(ch, cc, chans, selected) {
    if (ANY_CHANNEL_CCS.indexOf(cc) >= 0) return GLOBAL_BASE + GLOBAL_CCS.indexOf(cc);
    if (ch === chans.auto) {
        var g = GLOBAL_CCS.indexOf(cc);
        if (g >= 0) return GLOBAL_BASE + g;
        if (chans.mode === "auto") return trackParam(selected, cc);
    }
    if (chans.mode === "track" && ch >= chans.first && ch < chans.first + TRACKS) return trackParam(ch - chans.first, cc);
    return -1;
}

/** Program Change for a bank 0..15 + pattern 0..15: CC0 picks the half (A-H / I-P), PC = bank-in-half*16 + pattern. */
function programChange(bank, pattern) {
    return {msb: bank >= 8 ? 1 : 0, program: (bank % 8) * PATTERNS + pattern};
}

/** The bank/pattern a received CC0 + PC means. */
function fromProgramChange(msb, program) {
    return {bank: (msb ? 8 : 0) + Math.floor(program / PATTERNS), pattern: program % PATTERNS};
}

/** The unit's pattern name, e.g. "A01", "P16". */
function patternName(bank, pattern) {
    return BANK_NAMES.charAt(bank) + (pattern < 9 ? "0" : "") + (pattern + 1);
}

/** A knob value as the unit shows it: centred parameters -64..+63, the rest 0..127. */
function displayValue(cc, v) {
    if (!CENTERED[cc]) return String(Math.round(v));
    var c = Math.round(v) - 64;
    return (c > 0 ? "+" : "") + c;
}

// ------------------------------------------------------------------ panel pages

// The five unit pages plus PU, the pickup input levels (CC 57/58, per track): no page on the unit, but the knobs are
// where a level belongs. Each page lists its six knobs' CCs (-1 = no knob).
var PANEL_PAGES = (function () {
    var list = [];
    for (var p = 0; p < PAGES.length; p++) {
        var ccs = [];
        for (var k = 0; k < 6; k++) ccs.push(PAGES[p].first + k);
        list.push({id: PAGES[p].id, label: PAGES[p].label, names: PAGES[p].names, ccs: ccs});
    }
    list.push({id: "pu", label: "PU", names: ["PU AB", "PU CD", "", "", "", ""], ccs: [57, 58, -1, -1, -1, -1]});
    return list;
})();

/** Parameter of knob 0..5 on a panel page (PANEL_PAGES) for a track, or -1 where the page has no knob. */
function pageKnobParam(t, page, knob) {
    var cc = PANEL_PAGES[page].ccs[knob];
    return cc < 0 ? -1 : trackParam(t, cc);
}

// ------------------------------------------------------------------ Push banks (live.banks)

// Bank 0 follows the panel: the selected track's LEVEL, the page's A-F and CUE LVL, like the unit's knobs. The rest
// are fixed, ordered as on the face: crossfader + scenes + pattern, then the mixer rows.
function fixedBanks() {
    var rows = [["LEVELS", 46], ["CUE LVL", 47], ["MUTES", 49], ["SOLOS", 50], ["CUES", 51]];
    var banks = [{name: "XF SCENES", params: [IDX_XFADE, IDX_SCENE_A, IDX_SCENE_B, IDX_BANK, IDX_PATTERN, -1, -1, -1]}];
    for (var r = 0; r < rows.length; r++) {
        var params = [];
        for (var t = 0; t < TRACKS; t++) params.push(trackParam(t, rows[r][1]));
        banks.push({name: rows[r][0], params: params});
    }
    var mute = [], solo = [];
    for (var m = 0; m < 8; m++) {
        mute.push(midiTrackParam(m, false));
        solo.push(midiTrackParam(m, true));
    }
    banks.push({name: "MIDI MUTE", params: mute}, {name: "MIDI SOLO", params: solo});
    return banks;
}

/** Bank 0: what the panel's knobs edit now. @param t track 0..7 @param page PANEL_PAGES index */
function selectedBank(t, page) {
    var params = [trackParam(t, 46)];
    for (var k = 0; k < 6; k++) params.push(pageKnobParam(t, page, k));
    params.push(trackParam(t, 47));
    return {name: "T" + (t + 1) + " " + PANEL_PAGES[page].label, params: params};
}

/** Every bank, bank 0 first. */
function allBanks(t, page) {
    return [selectedBank(t, page)].concat(fixedBanks());
}

/**
 * live.banks messages.
 * @param verb   "new" (create at index) or "edit" (replace every slot of an existing bank)
 * @param index  bank index
 * @param bank   {name, params: up to 8 parameter indices, -1 = empty slot}
 * @return the message as a list of atoms (names with spaces stay one atom when sent from js)
 */
function bankMessage(verb, index, bank) {
    var msg = [verb, index, bank.name];
    for (var s = 0; s < 8; s++) {
        var i = s < bank.params.length ? bank.params[s] : -1;
        if (verb === "edit") msg.push(s);
        msg.push(i < 0 ? "-" : paramLongName(i));
    }
    return msg;
}

// ------------------------------------------------------------------ trig keys

// What the 16 trig keys do when no pick mode (A, B, PTN, BANK) is active. The unit's own [TRIG] keys mute and cue;
// SOLO and MIDI reach parameters the unit has no key for; PLAY and REC send the STANDARD note map
// (octatrack_midi_map.csv), which the unit acts on only with a TRIG CH (or AUTO) set and that track's NOTE MAP on
// STANDARD.
var TRIG_LAYERS = ["mute", "solo", "midi", "play", "rec"];
var TRIG_LAYER_LABELS = ["MUTE", "SOLO", "MIDI", "PLAY", "REC"];

// PLAY: keys 1-8 = audio track play notes 24-31, keys 9-16 = sample trigger notes 36-43.
var NOTE_TRACK_PLAY = 24, NOTE_SAMPLE_TRIG = 36;
// REC: the recorder / pickup notes 60-71 (they act on the unit's ACTIVE track), then sequencer stop/start/restart.
var REC_KEYS = [                            // labels short enough for a 36 px key at the 8.5 px floor
    {note: 60, label: "COMB"}, {note: 61, label: "IN AB"}, {note: 62, label: "IN CD"}, {note: 63, label: "SRC3"},
    {note: 64, label: "PU"}, {note: 65, label: "MULT"}, {note: 66, label: "MUTE"}, {note: 67, label: "CUE"},
    {note: 68, label: "TRK+"}, {note: 69, label: "TRK-"}, {note: 70, label: "SYNC"}, {note: 71, label: "SYN+"},
    {note: 33, label: "STOP"}, {note: 34, label: "STRT"}, {note: 35, label: "RSTR"}, null
];
var NOTE_AUTO_ONLY = {68: 1, 69: 1};        // active track up / down: AUTO channel only (UM p.138)

/** A MIDI-track mute (m 0..7) or solo parameter, CC 112-119 / 120-127. */
function midiTrackParam(m, solo) {
    return GLOBAL_BASE + GLOBAL_CCS.indexOf((solo ? 120 : 112) + m);
}

/**
 * The channel that reaches the selected track: its TRIG CH in per-track mode, else AUTO (the unit's active track).
 * Used for the one-shot arm CCs and the PLAY/REC notes.
 */
function activeChannel(chans, selected) {
    return chans.mode === "auto" ? chans.auto : chans.first + selected;
}

/** The channel a PLAY/REC note goes out on: activeChannel, but track up/down only work on AUTO. */
function noteChannel(note, chans, selected) {
    return NOTE_AUTO_ONLY[note] ? chans.auto : activeChannel(chans, selected);
}

/**
 * What a trig key does, like the unit's [SCENE A]/[SCENE B]/[PTN]/[BANK] + [TRIG], else per layer.
 * @param mode   "" | "sceneA" | "sceneB" | "ptn" | "bank" (a pick mode wins over the layer)
 * @param key    0..15
 * @param layer  a TRIG_LAYERS id (default "mute": 1-8 mute T1-T8, 9-16 cue T1-T8)
 * @return {param, value} | {toggle: param index} | {note: 0..127} | null (the key does nothing in this layer)
 */
function trigAction(mode, key, layer) {
    if (mode === "sceneA") return {param: IDX_SCENE_A, value: key};
    if (mode === "sceneB") return {param: IDX_SCENE_B, value: key};
    if (mode === "ptn") return {param: IDX_PATTERN, value: key};
    if (mode === "bank") return {param: IDX_BANK, value: key};
    var t = key % TRACKS, low = key < TRACKS;
    if (layer === "solo") return low ? {toggle: trackParam(t, 50)} : null;
    if (layer === "midi") return {toggle: midiTrackParam(t, !low)};
    if (layer === "play") return {note: (low ? NOTE_TRACK_PLAY : NOTE_SAMPLE_TRIG) + t};
    if (layer === "rec") return REC_KEYS[key] ? {note: REC_KEYS[key].note} : null;
    return {toggle: trackParam(t, low ? 49 : 51)};
}

/** Whether trig key `key` is lit, given the parameter values (note keys are never lit: the unit does not say). */
function trigLit(mode, key, values, layer) {
    var a = trigAction(mode, key, layer);
    if (!a) return false;
    if (a.param !== undefined) return values[a.param] === a.value;
    return a.toggle !== undefined && !!values[a.toggle];
}

/**
 * A trig key's legend.
 * @return {main: on the key, sub: under it ("" = none), colour: perfstyle STYLE key when lit / pressed}
 */
function trigLabel(mode, key, layer) {
    var t = key % TRACKS, low = key < TRACKS;
    if (mode === "bank") return {main: BANK_NAMES.charAt(key), sub: "", colour: "red"};
    if (mode) return {main: String(key + 1), sub: "", colour: "red"};
    if (layer === "solo") return low ? {main: "T" + (t + 1), sub: "SOLO", colour: "blue"} : {main: "", sub: "", colour: "grey"};
    if (layer === "midi") return {main: "M" + (t + 1), sub: low ? "MUTE" : "SOLO", colour: low ? "red" : "blue"};
    if (layer === "play") return {main: "T" + (t + 1), sub: low ? "PLAY" : "SMPL", colour: "red"};
    if (layer === "rec") {
        var r = REC_KEYS[key];
        return r ? {main: r.label, sub: "N" + r.note, colour: "red"} : {main: "", sub: "", colour: "grey"};
    }
    return {main: "T" + (t + 1), sub: low ? "MUTE" : "CUE", colour: low ? "red" : "amber"};
}

if (typeof module !== "undefined") {
    module.exports = {TRACKS: TRACKS, SCENES: SCENES, BANKS: BANKS, PAGES: PAGES, KNOBS: KNOBS, TRACK_CCS: TRACK_CCS,
        PER_TRACK: PER_TRACK, GLOBAL_CCS: GLOBAL_CCS, GLOBAL_BASE: GLOBAL_BASE, IDX_XFADE: IDX_XFADE,
        IDX_SCENE_A: IDX_SCENE_A, IDX_SCENE_B: IDX_SCENE_B, IDX_BANK: IDX_BANK, IDX_PATTERN: IDX_PATTERN,
        PARAM_COUNT: PARAM_COUNT, CC_ARM_TRACK: CC_ARM_TRACK, CC_ARM_RECORDER: CC_ARM_RECORDER, CC_ARM_ALL: CC_ARM_ALL,
        CC_DUMP: CC_DUMP, trackParam: trackParam, knobParam: knobParam, describeParam: describeParam,
        paramName: paramName, paramMax: paramMax, isToggle: isToggle, ccValue: ccValue, paramChannel: paramChannel,
        paramForCC: paramForCC, programChange: programChange, fromProgramChange: fromProgramChange,
        patternName: patternName, displayValue: displayValue, trigAction: trigAction, trigLit: trigLit,
        paramLongName: paramLongName, PANEL_PAGES: PANEL_PAGES, pageKnobParam: pageKnobParam, fixedBanks: fixedBanks,
        selectedBank: selectedBank, allBanks: allBanks, bankMessage: bankMessage, TRIG_LAYERS: TRIG_LAYERS,
        TRIG_LAYER_LABELS: TRIG_LAYER_LABELS, REC_KEYS: REC_KEYS, midiTrackParam: midiTrackParam,
        activeChannel: activeChannel, noteChannel: noteChannel, trigLabel: trigLabel};
}

// connection.js \u2014 is the Octatrack there? Pure rules (ES5, no Max or Live calls); build_bridge.py joins it into
// otcore.js and node tests require it directly.
// The OCTABAM1 USB module gives the unit its own CoreMIDI port, "Elektron Octatrack DPS-1" (listed 2026-11-02), which
// exists only while the unit is powered and plugged in. A unit on DIN through another interface ("USB MIDI Device")
// has no port of its own, so a CC or Program Change heard from it in the last RX_ALIVE_MS also counts. The port lists
// come from Max's [midiinfo] and, should Max list nothing inside Live, from the track's Live routing choices.

var UNIT_PORT = /octatrack/i;
var RX_ALIVE_MS = 4000;

/** @param name  a MIDI port's name. @return true when it is the Octatrack's own USB port. */
function isUnitPort(name) {
    return UNIT_PORT.test(String(name));
}

/**
 * The display names in a Live API routing-types property (Track.available_input_routing_types and _output_).
 * @param raw  what LiveAPI.get returns: a JSON string, or an array holding one (Max's js wraps it)
 * @return the names, or [] when raw is missing or unreadable
 */
function routingNames(raw) {
    var textValue = raw instanceof Array ? raw.join(" ") : String(raw === undefined || raw === null ? "" : raw);
    var names = [];
    var re = /"display_name"\s*:\s*"((?:[^"\\]|\\.)*)"/g;
    var m;
    while ((m = re.exec(textValue)) !== null) names.push(m[1]);
    return names;
}

/**
 * Max's own port list (midiinfo) is the authority whenever it lists anything; Live's routing lists are the fallback
 * for a Max that sees no MIDI system inside Live (Live may also keep naming a port it lost).
 * @param maxPorts   port names from [midiinfo], inputs and outputs
 * @param livePorts  port names from this track's Live routing lists
 * @param rxAgeMs    milliseconds since the unit last sent a CC / Program Change
 * @return 1 when the Octatrack is connected, else 0
 */
function unitConnected(maxPorts, livePorts, rxAgeMs) {
    if (rxAgeMs < RX_ALIVE_MS) return 1;
    var ports = maxPorts.length ? maxPorts : livePorts;
    for (var i = 0; i < ports.length; i++) if (isUnitPort(ports[i])) return 1;
    return 0;
}

if (typeof module !== "undefined") {
    module.exports = {UNIT_PORT: UNIT_PORT, RX_ALIVE_MS: RX_ALIVE_MS, isUnitPort: isUnitPort,
        routingNames: routingNames, unitConnected: unitConnected};
}

// core.js \u2014 MIDI side of the Octatrack Bridge (Max "js", ES5). build_bridge.py prepends model.js + connection.js
// -> otcore.js.
// Every controllable CC is a Live parameter named p<index> (model.js order), so Live can automate and record it.
// inlet 0: init | p <i> <v> (a parameter changed) | ui <i> <v> (panel edit) | sel <track> | chmode|first|auto|pcch <v>
//          | act <name> | note <n> | send | link <sel> <v> (from the OT Crossfader device) | hello (panel wants every value)
//          | portscan, port <name\u2026>, portsdone (one [midiinfo] scan, every POLL_MS) | page <p> (panel page)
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
