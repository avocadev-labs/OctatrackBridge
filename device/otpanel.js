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
        mute.push(GLOBAL_BASE + GLOBAL_CCS.indexOf(112 + m));
        solo.push(GLOBAL_BASE + GLOBAL_CCS.indexOf(120 + m));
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

/**
 * What the 16 trig keys do in a mode, like the unit's [SCENE A]/[SCENE B]/[PTN]/[BANK] + [TRIG].
 * @param mode  "" (keys 1-8 = mute T1-T8, 9-16 = cue T1-T8) | "sceneA" | "sceneB" | "ptn" | "bank"
 * @param key   0..15
 * @return {param, value} or {toggle: param index}
 */
function trigAction(mode, key) {
    if (mode === "sceneA") return {param: IDX_SCENE_A, value: key};
    if (mode === "sceneB") return {param: IDX_SCENE_B, value: key};
    if (mode === "ptn") return {param: IDX_PATTERN, value: key};
    if (mode === "bank") return {param: IDX_BANK, value: key};
    return {toggle: trackParam(key % TRACKS, key < TRACKS ? 49 : 51)};
}

/** Whether trig key `key` is lit in `mode`, given the parameter values. */
function trigLit(mode, key, values) {
    if (mode === "sceneA") return values[IDX_SCENE_A] === key;
    if (mode === "sceneB") return values[IDX_SCENE_B] === key;
    if (mode === "ptn") return values[IDX_PATTERN] === key;
    if (mode === "bank") return values[IDX_BANK] === key;
    return !!values[trigAction("", key).toggle];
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
        selectedBank: selectedBank, allBanks: allBanks, bankMessage: bankMessage};
}

// panel.js \u2014 the Octatrack MKII face (jsui, mgraphics, ES5). build_bridge.py joins model.js + panel.js + offline.js
// -> otpanel.js.
// Laid out after the unit (elektron.se top view): track keys T1-T4 | LCD | T5-T8, page keys under the LCD, LEVEL and
// data-entry knobs A-F, the crossfader between the SCENE A and SCENE B keys, 16 trig keys, transport and SYNC.
// The panel holds no state of its own: it draws the parameter values core.js mirrors to it and asks for changes.
// in:  vals <317 values> | val <i> <v> | param <name> <v> | chans <auto?> <first> <auto> <pc> | bpm <v>
//      | syncstatus <text\u2026> | rx | tx | unit <1|0> (core.js: is the Octatrack connected; 0 greys the face)
// out: ui <i> <v> | act <name> | track|page|syncbpm|syncrun|chmode|first|auto|pcch <v> | bpm <v> | realign
//      (patcher routes these to core.js, the hidden parameters and otsync.js)
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;
inlets = 1;
outlets = 1;

var VW = 1500;              // design size; the drawing scales to the box
var VH = 169;
var FONT_BUMP = 2;          // every label two points above its design size, for legibility at Live's device height
var FRAME_MS = 50;
var PRESS_MS = 140;
var FLASH_MS = 160;
var DRAG_PX = 2;            // vertical pixels per knob step
var BPM_DRAG_PX = 3;
var MIN_TEMPO = 20, MAX_TEMPO = 999;

// Geometry, left to right.
var TRACK_KEY = {w: 36, h: 23, gap: 4, left: 186, right: 498, top: 10};
var LCD = {x: 230, y: 8, w: 260, h: 110};
var PAGE_KEY = {x: 230, y: 128, w: 48, h: 26, gap: 5};
var KNOB = {x: 576, pitch: 62, top: 28, bottom: 80, r: 16};
var XF = {x: 830, w: 410, keyW: 58, keyH: 54, y: 16};
var TRIG = {x: 548, y: 127, w: 38, h: 34, gap: 5.3};
var SIDE = {x: 1262, w: 228};
var OFFLINE_AT = {x: 12, y: 27};    // the NOT CONNECTED pill, over the subtitle

var C = {
    shellTop: [0.085, 0.085, 0.09, 1], shellBottom: [0.04, 0.04, 0.045, 1], key: [0.16, 0.16, 0.17, 1],
    keyTop: [0.22, 0.22, 0.23, 1], keyEdge: [0.05, 0.05, 0.055, 1], legend: [0.80, 0.80, 0.82, 1],
    dim: [0.48, 0.48, 0.5, 1], faint: [0.28, 0.28, 0.3, 1], white: [0.96, 0.96, 0.96, 1],
    red: [1.0, 0.24, 0.20, 1], green: [0.36, 0.86, 0.42, 1], amber: [1.0, 0.66, 0.18, 1],
    lcd: [0.03, 0.03, 0.035, 1], lcdText: [0.92, 0.94, 0.95, 1], lcdDim: [0.45, 0.47, 0.5, 1]
};

var state = {
    values: [], track: 0, page: 0, mode: "", chans: {auto: 0, first: 1, autoCh: 10, pc: 9}, bpm: 120,
    syncbpm: 1, syncrun: 0, syncText: "", rxAt: -1e9, txAt: -1e9, pressAt: {}, playing: 0, recording: 0,
    unit: 1                 // assume connected until the first port scan says otherwise: no grey flash on load
};
for (var v0 = 0; v0 < PARAM_COUNT; v0++) state.values.push(0);
var hits = [];
var drag = null;
var geom = {scale: 1, ox: 0, oy: 0};
var song = null;

function now() { return new Date().getTime(); }
function send() { outlet(0, arrayfromargs(arguments)); }
function clamp(v, lo, hi) { return v < lo ? lo : v > hi ? hi : v; }

// ================================================================== inputs

// live.thisdevice: the Live API is ready.
function bang() {
    if (song) return;
    song = new LiveAPI(onSong, "live_set");
    song.property = "is_playing";
    var rec = new LiveAPI(onSong, "live_set");
    rec.property = "record_mode";
    var frame = new Task(function () { mgraphics.redraw(); }, this);
    frame.interval = FRAME_MS;
    frame.repeat();
}

function onSong(args) {
    if (args[0] === "is_playing") state.playing = Number(args[1]);
    else if (args[0] === "record_mode") state.recording = Number(args[1]);
    mgraphics.redraw();
}

function vals() {
    var a = arrayfromargs(arguments);
    for (var i = 0; i < a.length && i < PARAM_COUNT; i++) state.values[i] = a[i];
    mgraphics.redraw();
}

function val(i, v) {
    state.values[i] = v;
    mgraphics.redraw();
}

/** Echo of a hidden panel parameter: track, page, syncbpm, syncrun. */
function param(name, v) {
    if (name === "track" || name === "page") state[name] = Math.round(v);
    else state[name] = v;
    mgraphics.redraw();
}

function chans(isAuto, first, auto, pc) {
    state.chans = {auto: isAuto, first: first, autoCh: auto, pc: pc};
    mgraphics.redraw();
}

function bpm(v) { state.bpm = v; mgraphics.redraw(); }
function syncstatus() { state.syncText = arrayfromargs(arguments).join(" "); mgraphics.redraw(); }
function rx() { state.rxAt = now(); }
function tx() { state.txAt = now(); }

function unit(v) {
    if (state.unit === v) return;
    state.unit = v;
    mgraphics.redraw();
}

// ================================================================== drawing helpers

function setc(c, alpha) {
    mgraphics.set_source_rgba(c[0], c[1], c[2], (c[3] === undefined ? 1 : c[3]) * (alpha === undefined ? 1 : alpha));
}

function mix(a, b, k) {
    return [a[0] + (b[0] - a[0]) * k, a[1] + (b[1] - a[1]) * k, a[2] + (b[2] - a[2]) * k, 1];
}

function gradient(p, stops) {
    for (var i = 0; i < stops.length; i++) {
        var c = stops[i][1];
        p.add_color_stop_rgba(stops[i][0], c[0], c[1], c[2], c[3] === undefined ? 1 : c[3]);
    }
    mgraphics.set_source(p);
}

function linear(x1, y1, x2, y2, stops) { gradient(mgraphics.pattern_create_linear(x1, y1, x2, y2), stops); }
function radial(cx, cy, r0, r1, stops) { gradient(mgraphics.pattern_create_radial(cx, cy, r0, cx, cy, r1), stops); }
function roundRect(x, y, w, h, r) { mgraphics.rectangle_rounded(x, y, w, h, r * 2, r * 2); }
function circle(cx, cy, r) { mgraphics.ellipse(cx - r, cy - r, r * 2, r * 2); }

/** Draws one label; a label wider than maxW (optional) is set smaller so it never runs into its neighbour. */
function text(str, x, y, size, color, align, font, maxW) {
    var g = mgraphics;
    g.select_font_face(font || "Arial Bold");
    g.set_font_size(size + FONT_BUMP);
    var w = g.text_measure(str)[0];
    if (maxW && w > maxW) {
        g.set_font_size((size + FONT_BUMP) * maxW / w);
        w = g.text_measure(str)[0];
    }
    setc(color);
    g.move_to(align === "center" ? x - w / 2 : align === "right" ? x - w : x, y);
    g.show_text(str);
    return w;
}

function glow(cx, cy, r, color, strength) {
    radial(cx, cy, 0, r, [[0, [color[0], color[1], color[2], 0.5 * strength]],
        [0.45, [color[0], color[1], color[2], 0.18 * strength]], [1, [color[0], color[1], color[2], 0]]]);
    circle(cx, cy, r);
    mgraphics.fill();
}

function led(cx, cy, r, color, on) {
    if (on > 0) glow(cx, cy, r * 3, color, on);
    setc(on > 0 ? mix([0.12, 0.12, 0.13, 1], color, on) : [0.14, 0.14, 0.15, 1]);
    circle(cx, cy, r);
    mgraphics.fill();
}

function hit(id, x, y, w, h, arg) { hits.push({id: id, x: x, y: y, w: w, h: h, arg: arg}); }
function pressed(id, t) { return t - (state.pressAt[id] || -1e9) < PRESS_MS; }

/**
 * An Elektron-style square key: dark rubber cap, label in `color` when lit, else grey.
 * @param lit  0..1, how strongly its label/LED glows
 */
function squareKey(id, x, y, w, h, label, lit, color, t, arg, size) {
    var g = mgraphics;
    var press = pressed(arg === undefined ? id : id + arg, t) ? 1 : 0;
    setc(C.keyEdge);
    roundRect(x, y + 1.5, w, h, 4);
    g.fill();
    linear(x, y, x, y + h, [[0, press ? C.key : C.keyTop], [1, C.key]]);
    roundRect(x, y + press, w, h - 1, 4);
    g.fill();
    if (lit > 0) glow(x + w / 2, y + h / 2, Math.max(w, h) * 0.7, color, lit * 0.6);
    if (label) text(label, x + w / 2, y + h / 2 + 4 + press, size || 7, lit > 0 ? mix(C.legend, color, lit) : C.legend,
        "center", null, w - 6);
    hit(id, x, y, w, h, arg);
}

/** A data-entry knob; value 0..127 sweeps 300\u00b0. */
function knob(id, cx, cy, r, value, label, sub, t, arg) {
    var g = mgraphics;
    var a = (0.75 + value / 127 * 1.5) * Math.PI;
    radial(cx - r * 0.3, cy - r * 0.4, 0, r * 1.3, [[0, [0.30, 0.30, 0.32, 1]], [1, [0.06, 0.06, 0.07, 1]]]);
    circle(cx, cy, r);
    g.fill();
    setc([0, 0, 0, 0.6]);
    g.set_line_width(1);
    circle(cx, cy, r);
    g.stroke();
    setc(C.white);
    g.set_line_width(2);
    g.move_to(cx + Math.cos(a) * r * 0.35, cy + Math.sin(a) * r * 0.35);
    g.line_to(cx + Math.cos(a) * r * 0.9, cy + Math.sin(a) * r * 0.9);
    g.stroke();
    text(label, cx, cy + r + 10, 6, C.legend, "center", null, KNOB.pitch - 6);
    if (sub) text(sub, cx, cy + r + 18, 5, C.dim, "center", null, KNOB.pitch - 6);
    hit(id, cx - r - 4, cy - r - 4, r * 2 + 8, r * 2 + 8, arg);
}

// ================================================================== the face

function drawShell() {
    var g = mgraphics;
    linear(0, 0, 0, VH, [[0, C.shellTop], [1, C.shellBottom]]);
    roundRect(0.5, 0.5, VW - 1, VH - 1, 6);
    g.fill();
    setc([1, 1, 1, 0.05]);
    g.set_line_width(1);
    roundRect(0.5, 0.5, VW - 1, VH - 1, 6);
    g.stroke();
}

function drawLeft(t) {
    var x = 12;
    text("Octatrack", x, 24, 13, C.white, "left", "Arial");
    text("MKII", x + 92, 24, 9, C.dim, "left", "Arial");
    if (state.unit) text("BRIDGE \u00b7 DYNAMIC PERFORMANCE SAMPLER", x, 36, 4.6, C.dim, "left", null, 150);  // else: the NOT CONNECTED pill
    // channel setup: click MODE, scroll/drag the numbers
    var ch = state.chans;
    text("CHANNELS", x, 54, 5.5, C.dim, "left");
    squareKey("chmode", x, 58, 60, 16, ch.auto ? "AUTO ONLY" : "T1-8 = CH", ch.auto ? 1 : 0.4, C.amber, t, undefined, 5.5);
    numberBox("first", x + 64, 58, 26, ch.auto ? "\u2014" : ch.first + "-" + (ch.first + 7), 0);
    text("AUTO", x + 96, 70, 5.5, C.dim, "left");
    numberBox("auto", x + 124, 58, 22, String(ch.autoCh), 0);
    text("PC", x + 96, 88, 5.5, C.dim, "left");
    numberBox("pcch", x + 124, 76, 22, String(ch.pc), 0);
    text(ch.auto ? "auto ch reaches the unit's active track only" : "set TRIG CH T1-T8 on the unit to match",
        x, 104, 4.6, ch.auto ? C.amber : C.dim, "left", null, 160);
    // MIDI activity, like the unit's MIDI LEDs
    led(x + 4, 115, 2.6, C.green, Math.max(0, 1 - (t - state.rxAt) / FLASH_MS));
    text("IN", x + 10, 118, 5, C.dim, "left");
    led(x + 34, 115, 2.6, C.red, Math.max(0, 1 - (t - state.txAt) / FLASH_MS));
    text("OUT", x + 40, 118, 5, C.dim, "left");
    // YES / NO arm the selected track's one-shot trigs (Option = recorder trigs, Shift = all tracks); DUMP asks the unit
    squareKey("yes", x + 70, 106, 28, 16, "YES", 0, C.green, t, undefined, 5.5);
    squareKey("no", x + 102, 106, 28, 16, "NO", 0, C.red, t, undefined, 5.5);
    squareKey("dump", x + 134, 106, 28, 16, "DUMP", 0, C.amber, t, undefined, 5);
    // PTN / BANK, as on the unit, beside the pattern name
    squareKey("ptn", x, 130, 40, 26, "PTN", state.mode === "ptn" ? 1 : 0, C.red, t);
    squareKey("bank", x + 46, 130, 40, 26, "BANK", state.mode === "bank" ? 1 : 0, C.red, t);
    lcdBox(x + 94, 130, 62, 26);
    text(patternName(state.values[IDX_BANK], state.values[IDX_PATTERN]), x + 125, 149, 11, C.lcdText, "center",
        "Menlo Bold");
}

function numberBox(id, x, y, w, str, lit) {
    lcdBox(x, y, w, 16);
    text(str, x + w / 2, y + 12, 6.5, lit ? C.amber : C.lcdText, "center", "Menlo Bold", w - 3);
    hit(id, x, y, w, 16);
}

function lcdBox(x, y, w, h) {
    setc(C.lcd);
    roundRect(x, y, w, h, 2);
    mgraphics.fill();
    setc([1, 1, 1, 0.08]);
    mgraphics.set_line_width(1);
    roundRect(x, y, w, h, 2);
    mgraphics.stroke();
}

function drawTrackKeys(t) {
    for (var tr = 0; tr < TRACKS; tr++) {
        var x = tr < 4 ? TRACK_KEY.left : TRACK_KEY.right;
        var y = TRACK_KEY.top + (tr % 4) * (TRACK_KEY.h + TRACK_KEY.gap + 4);
        var sel = tr === state.track;
        squareKey("trk", x, y, TRACK_KEY.w, TRACK_KEY.h, "T" + (tr + 1), sel ? 1 : 0.25, C.green, t, tr);
        // mute (red) and cue (amber) dots, the unit's Cue/Mute legend under each key
        led(x + 5, y + TRACK_KEY.h + 3.5, 1.8, C.red, state.values[trackParam(tr, 49)] ? 1 : 0);
        led(x + 12, y + TRACK_KEY.h + 3.5, 1.8, C.amber, state.values[trackParam(tr, 51)] ? 1 : 0);
        text("Cue/Mute", x + 17, y + TRACK_KEY.h + 5.5, 3.6, C.faint, "left", null, TRACK_KEY.w - 17);
    }
}

function drawLcd(t) {
    var g = mgraphics;
    lcdBox(LCD.x, LCD.y, LCD.w, LCD.h);
    var tr = state.track, page = PAGES[state.page];
    var x = LCD.x + 8, top = LCD.y + 14;
    text("T" + (tr + 1) + "  " + page.label, x, top, 8, C.lcdText, "left", "Menlo Bold");
    var lvl = state.values[trackParam(tr, 46)];
    text("LEV", LCD.x + 98, top, 5.5, C.lcdDim, "left", "Menlo");
    setc(C.lcdDim);
    g.rectangle(LCD.x + 122, top - 7, 40, 6);
    g.fill();
    setc(C.lcdText);
    g.rectangle(LCD.x + 122, top - 7, 40 * lvl / 127, 6);
    g.fill();
    text(patternName(state.values[IDX_BANK], state.values[IDX_PATTERN]), LCD.x + LCD.w - 8, top, 8, C.lcdText,
        "right", "Menlo Bold");
    // the six knobs of the page, 2 rows x 3 like the unit's screen; drag them here or on the knobs at right
    for (var k = 0; k < 6; k++) {
        var cx = LCD.x + 44 + (k % 3) * 86, cy = LCD.y + 42 + Math.floor(k / 3) * 38;
        var i = knobParam(tr, state.page, k);
        var v = state.values[i];
        text(page.names[k], cx, cy - 12, 5, C.lcdText, "center", "Menlo", 80);
        setc(C.lcdDim);
        g.set_line_width(1.2);
        g.arc(cx - 20, cy, 7, 0.75 * Math.PI, 2.25 * Math.PI);
        g.stroke();
        setc(C.lcdText);
        g.set_line_width(2);
        g.arc(cx - 20, cy, 7, 0.75 * Math.PI, (0.75 + v / 127 * 1.5) * Math.PI);
        g.stroke();
        text(displayValue(page.first + k, v), cx + 18, cy + 4, 8, C.lcdText, "right", "Menlo Bold");
        hit("knob", cx - 32, cy - 18, 70, 30, i);
    }
    // bottom line: what the trig keys do now, or the scene slots + crossfader
    var hint = {sceneA: "PICK SCENE A: TRIG 1-16", sceneB: "PICK SCENE B: TRIG 1-16", ptn: "PICK PATTERN: TRIG 1-16",
        bank: "PICK BANK A-P: TRIG 1-16"}[state.mode] || ("SCN A" + (state.values[IDX_SCENE_A] + 1) + "  XF "
        + Math.round(state.values[IDX_XFADE]) + "  SCN B" + (state.values[IDX_SCENE_B] + 1) + "   TRIG 1-8 MUTE  9-16 CUE");
    text(hint, x, LCD.y + LCD.h - 6, 5, state.mode ? C.amber : C.lcdDim, "left", "Menlo", LCD.w - 16);
}

function drawPageKeys(t) {
    for (var p = 0; p < PAGES.length; p++) {
        squareKey("page", PAGE_KEY.x + p * (PAGE_KEY.w + PAGE_KEY.gap), PAGE_KEY.y, PAGE_KEY.w, PAGE_KEY.h,
            PAGES[p].label, p === state.page ? 1 : 0, C.red, t, p);
    }
}

function drawKnobs(t) {
    var tr = state.track;
    var top = [["LEVEL", trackParam(tr, 46)], ["A", knobParam(tr, state.page, 0)], ["B", knobParam(tr, state.page, 1)],
        ["C", knobParam(tr, state.page, 2)]];
    var bottom = [["CUE", trackParam(tr, 47)], ["D", knobParam(tr, state.page, 3)], ["E", knobParam(tr, state.page, 4)],
        ["F", knobParam(tr, state.page, 5)]];
    for (var c = 0; c < 4; c++) {
        var cx = KNOB.x + c * KNOB.pitch;
        var names = PAGES[state.page].names;
        knob("knob", cx, KNOB.top, KNOB.r, state.values[top[c][1]], top[c][0], c ? names[c - 1] : "MAIN", t, top[c][1]);
        knob("knob", cx, KNOB.bottom, KNOB.r, state.values[bottom[c][1]], bottom[c][0], c ? names[c + 2] : "CUE OUT",
            t, bottom[c][1]);
    }
}

function drawCrossfader(t) {
    var g = mgraphics;
    var y = XF.y, ax = XF.x, bx = XF.x + XF.w - XF.keyW;
    squareKey("sceneA", ax, y, XF.keyW, XF.keyH, "A", state.mode === "sceneA" ? 1 : 0.35, C.red, t, undefined, 14);
    squareKey("sceneB", bx, y, XF.keyW, XF.keyH, "B", state.mode === "sceneB" ? 1 : 0.35, C.red, t, undefined, 14);
    text("SCENE " + (state.values[IDX_SCENE_A] + 1), ax + XF.keyW / 2, y + XF.keyH + 13, 6.5, C.legend, "center");
    text("SCENE " + (state.values[IDX_SCENE_B] + 1), bx + XF.keyW / 2, y + XF.keyH + 13, 6.5, C.legend, "center");
    // the fader: slot, ticks, handle; dragging anywhere on the strip moves it
    var sx = ax + XF.keyW + 18, sw = bx - 18 - sx, sy = y + XF.keyH / 2;
    for (var k = 0; k <= 16; k++) {
        var tx = sx + sw * k / 16;
        setc(k % 4 === 0 ? C.dim : C.faint);
        g.set_line_width(k % 4 === 0 ? 1.4 : 1);
        g.move_to(tx, sy + 9);
        g.line_to(tx, sy + (k % 4 === 0 ? 20 : 16));
        g.stroke();
    }
    setc([0, 0, 0, 1]);
    roundRect(sx - 2, sy - 3, sw + 4, 6, 3);
    g.fill();
    var v = state.values[IDX_XFADE];
    var hx = sx + sw * v / 127;
    linear(hx - 9, sy - 22, hx + 9, sy + 22, [[0, [0.92, 0.92, 0.93, 1]], [0.5, [0.62, 0.62, 0.64, 1]], [1, [0.85, 0.85, 0.86, 1]]]);
    roundRect(hx - 9, sy - 22, 18, 44, 4);
    g.fill();
    setc([0.1, 0.1, 0.1, 1]);
    g.set_line_width(2);
    g.move_to(hx, sy - 16);
    g.line_to(hx, sy + 16);
    g.stroke();
    text("CROSSFADER  " + Math.round(v), sx + sw / 2, y + XF.keyH + 13, 7, C.white, "center");
    text("A \u25c4", sx, y + XF.keyH + 13, 6, C.dim, "left");
    text("\u25ba B", sx + sw, y + XF.keyH + 13, 6, C.dim, "right");
    hit("xfader", sx - 10, y, sw + 20, XF.keyH, {x: sx, w: sw});
    text("click A / B, then a trig key picks the scene  \u00b7  CC 48 / 55 / 56 on the auto channel",
        XF.x + XF.w / 2, y + XF.keyH + 26, 4.6, C.faint, "center", null, XF.w);
}

function drawTrigKeys(t) {
    for (var k = 0; k < 16; k++) {
        var x = TRIG.x + k * (TRIG.w + TRIG.gap);
        var lit = trigLit(state.mode, k, state.values);
        var label = state.mode === "bank" ? BANK_NAMES.charAt(k) : String(k + 1);
        var colour = state.mode ? C.red : k < TRACKS ? C.red : C.amber;
        squareKey("trig", x, TRIG.y, TRIG.w, TRIG.h - 8, label, lit ? 1 : 0, colour, t, k, 8);
        text(state.mode ? "" : (k < TRACKS ? "MUTE " : "CUE ") + "T" + (k % TRACKS + 1), x + TRIG.w / 2,
            TRIG.y + TRIG.h + 1, 3.6, C.dim, "center", null, TRIG.w);
    }
}

function drawSide(t) {
    var x = SIDE.x, y = 10;
    text("SYNC", x, y + 8, 7, C.legend, "left");
    // BPM: Live's tempo; drag or scroll to set it when SYNC BPM is on
    lcdBox(x, y + 14, 92, 34);
    text(state.bpm.toFixed(1), x + 86, y + 40, 15, state.syncbpm ? C.lcdText : C.lcdDim, "right", "Menlo Bold");
    text("BPM (Live)", x + 46, y + 56, 5, C.dim, "center");
    if (state.syncbpm) hit("bpm", x, y + 14, 92, 34);
    squareKey("syncbpm", x + 100, y + 14, 60, 16, "SYNC BPM", state.syncbpm ? 1 : 0, C.green, t, undefined, 5.5);
    squareKey("syncrun", x + 100, y + 33, 60, 16, "SYNC RUN", state.syncrun ? 1 : 0, C.green, t, undefined, 5.5);
    squareKey("realign", x + 166, y + 14, 60, 35, "RESYNC", 0, C.amber, t, undefined, 6);
    text(state.syncText || "SYNC RUN sends Start/Stop; RESYNC restarts on the next bar", x, y + 72, 4.6, C.dim,
        "left", null, SIDE.w);
    // transport, the unit's REC / PLAY / STOP keys driving Live (REC = Live's arrangement record, for automation)
    var ty = 92;
    squareKey("rec", x, ty, 46, 30, "\u25cf", state.recording ? 1 : 0, C.red, t, undefined, 10);
    squareKey("play", x + 52, ty, 46, 30, "\u25b6", state.playing ? 1 : 0, C.green, t, undefined, 10);
    squareKey("stop", x + 104, ty, 46, 30, "\u25a0", 0, C.legend, t, undefined, 9);
    text("REC = arrangement record", x + 156, ty + 12, 4.6, C.dim, "left", null, 72);
    text("records automation", x + 156, ty + 22, 4.6, C.dim, "left", null, 72);
    text("Elektron Octatrack MKII  \u00b7  OCTABAM1 / OS 1.40C", x + SIDE.w, 160, 4.4, C.faint, "right", null, SIDE.w);
}

function paint() {
    var g = mgraphics;
    var t = now();
    var size = g.size;
    geom.scale = Math.min(size[0] / VW, size[1] / VH);
    geom.ox = (size[0] - VW * geom.scale) / 2;
    geom.oy = (size[1] - VH * geom.scale) / 2;
    hits = [];
    g.save();
    g.translate(geom.ox, geom.oy);
    g.scale(geom.scale, geom.scale);
    drawShell();
    drawLeft(t);
    drawTrackKeys(t);
    drawLcd(t);
    drawPageKeys(t);
    drawKnobs(t);
    drawCrossfader(t);
    drawTrigKeys(t);
    drawSide(t);
    if (!state.unit) drawOffline(VW, VH, OFFLINE_AT.x, OFFLINE_AT.y);
    g.restore();
}

// ================================================================== input

function findHit(x, y) {
    var vx = (x - geom.ox) / geom.scale, vy = (y - geom.oy) / geom.scale;
    for (var i = hits.length - 1; i >= 0; i--) {
        var h = hits[i];
        if (vx >= h.x && vx <= h.x + h.w && vy >= h.y && vy <= h.y + h.h) return {hit: h, x: vx, y: vy};
    }
    return null;
}

function setValue(i, v) {
    v = clamp(Math.round(v), 0, paramMax(i));
    if (v === state.values[i]) return;
    state.values[i] = v;
    send("ui", i, v);
}

function setFader(found) {
    var a = found.hit.arg;
    setValue(IDX_XFADE, clamp((found.x - a.x) / a.w, 0, 1) * 127);
}

function pickMode(mode) { state.mode = state.mode === mode ? "" : mode; }

function onclick(x, y, button, cmd, shift, capslock, option, ctrl) {
    var found = findHit(x, y);
    drag = null;
    if (!found) return;
    var h = found.hit, t = now();
    state.pressAt[h.arg === undefined || typeof h.arg === "object" ? h.id : h.id + h.arg] = t;
    if (h.id === "trk") {
        if (option) send("ui", trackParam(h.arg, 49), state.values[trackParam(h.arg, 49)] ? 0 : 1);
        else if (cmd) send("ui", trackParam(h.arg, 51), state.values[trackParam(h.arg, 51)] ? 0 : 1);
        else { state.track = h.arg; send("track", h.arg); }
    } else if (h.id === "page") {
        state.page = h.arg;
        send("page", h.arg);
    } else if (h.id === "knob") {
        drag = {id: "knob", i: h.arg, y: y, start: state.values[h.arg]};
    } else if (h.id === "xfader") {
        drag = {id: "xfader", found: found};
        setFader(found);
    } else if (h.id === "sceneA" || h.id === "sceneB" || h.id === "ptn" || h.id === "bank") {
        pickMode(h.id);
    } else if (h.id === "trig") {
        var a = trigAction(state.mode, h.arg);
        if (a.toggle !== undefined) send("ui", a.toggle, state.values[a.toggle] ? 0 : 1);
        else { setValue(a.param, a.value); state.mode = ""; }
    } else if (h.id === "chmode") {
        send("chmode", state.chans.auto ? 0 : 1);
    } else if (h.id === "yes" || h.id === "no") {
        var base = h.id === "yes" ? "arm" : "disarm";
        send("act", base + (shift ? "all" : option ? "rec" : ""));
    } else if (h.id === "dump") {
        send("act", "dump");
    } else if (h.id === "syncbpm" || h.id === "syncrun") {
        send(h.id, state[h.id] ? 0 : 1);
    } else if (h.id === "realign") {
        send("realign");
    } else if (h.id === "bpm") {
        drag = {id: "bpm", y: y, start: Math.round(state.bpm)};
    } else if (h.id === "first" || h.id === "auto" || h.id === "pcch") {
        drag = {id: h.id, y: y, start: h.id === "first" ? state.chans.first : h.id === "auto" ? state.chans.autoCh
            : state.chans.pc};
    } else if (song && (h.id === "play" || h.id === "stop")) {
        song.call(h.id === "play" ? "start_playing" : "stop_playing");
    } else if (song && h.id === "rec") {
        song.set("record_mode", state.recording ? 0 : 1);
    }
    mgraphics.redraw();
}
onclick.local = 1;

var SETTING_RANGE = {first: [1, 9], auto: [1, 16], pcch: [1, 16]};

function ondrag(x, y, button, cmd, shift, capslock, option, ctrl) {
    if (!drag) return;
    if (!button) { drag = null; return; }
    var steps = Math.round((drag.y - y) / ((drag.id === "bpm" ? BPM_DRAG_PX : DRAG_PX) * geom.scale));
    if (drag.id === "knob") setValue(drag.i, drag.start + steps);
    else if (drag.id === "xfader") setFader({hit: drag.found.hit, x: (x - geom.ox) / geom.scale});
    else if (drag.id === "bpm") send("bpm", clamp(drag.start + steps, MIN_TEMPO, MAX_TEMPO));
    else if (SETTING_RANGE[drag.id]) send(drag.id, clamp(drag.start + Math.round(steps / 4), SETTING_RANGE[drag.id][0],
        SETTING_RANGE[drag.id][1]));
    mgraphics.redraw();
}
ondrag.local = 1;

function onwheel(x, y, wheelX, wheelY, cmd, shift, capslock, option, ctrl) {
    var found = findHit(x, y);
    if (!found || wheelY === 0) return;
    var h = found.hit, dir = wheelY > 0 ? 1 : -1, step = shift ? 10 : 1;
    if (h.id === "knob") setValue(h.arg, state.values[h.arg] + dir * step);
    else if (h.id === "xfader") setValue(IDX_XFADE, state.values[IDX_XFADE] + dir * step);
    else if (h.id === "bpm") send("bpm", clamp(Math.round(state.bpm) + dir * step, MIN_TEMPO, MAX_TEMPO));
    else if (SETTING_RANGE[h.id]) {
        var cur = h.id === "first" ? state.chans.first : h.id === "auto" ? state.chans.autoCh : state.chans.pc;
        send(h.id, clamp(cur + dir, SETTING_RANGE[h.id][0], SETTING_RANGE[h.id][1]));
    }
    mgraphics.redraw();
}
onwheel.local = 1;

function onresize() { mgraphics.redraw(); }
onresize.local = 1;

// offline.js \u2014 the "unit not connected" veil shared by both faces (jsui, mgraphics, ES5). The builders join it into
// otpanel.js and otxfpanel.js after the face itself, which calls drawOffline() last in paint(), so the veil covers
// everything. It registers no hit areas: every control stays usable while the unit is away.

var OFFLINE_VEIL = [0.2, 0.2, 0.21, 0.6];       // lifts the black, halves the lit: the face reads as switched off
var OFFLINE_LABEL = "NOT CONNECTED";
var OFFLINE_TEXT = [1.0, 0.66, 0.18, 1];        // the faces' amber
var OFFLINE_PILL = [0.03, 0.03, 0.035, 0.92];

/**
 * Greys the whole face and puts a small NOT CONNECTED pill on it.
 * @param w, h      the face's design size
 * @param px, py    the pill's top-left corner, in design units
 */
function drawOffline(w, h, px, py) {
    var g = mgraphics;
    g.set_source_rgba(OFFLINE_VEIL[0], OFFLINE_VEIL[1], OFFLINE_VEIL[2], OFFLINE_VEIL[3]);
    g.rectangle_rounded(0.5, 0.5, w - 1, h - 1, 12, 12);
    g.fill();
    g.select_font_face("Arial Bold");
    g.set_font_size(8);
    var tw = g.text_measure(OFFLINE_LABEL)[0];
    g.set_source_rgba(OFFLINE_PILL[0], OFFLINE_PILL[1], OFFLINE_PILL[2], OFFLINE_PILL[3]);
    g.rectangle_rounded(px, py, tw + 18, 14, 7, 7);
    g.fill();
    g.set_source_rgba(OFFLINE_TEXT[0], OFFLINE_TEXT[1], OFFLINE_TEXT[2], OFFLINE_TEXT[3]);
    g.ellipse(px + 5, py + 4.5, 5, 5);
    g.fill();
    g.move_to(px + 13, py + 10.5);
    g.show_text(OFFLINE_LABEL);
}
