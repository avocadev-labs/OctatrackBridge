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

// perfstyle.js \u2014 the look every hardware face shares, as pure rules (ES5, no Max calls): the colour language, the
// readability floor, the two device widths, and the SYNC strip's readouts. Joined into each jsui script after
// model.js; node tests and the builders require it directly.

// Colour language. red = playing / sent, green = confirmed (by Live or the unit) / on, amber = pending,
// grey = off. A state the unit cannot report is drawn HOLLOW (outline only) in its colour: assumed, not known.
var STYLE = {
    red: [1.0, 0.24, 0.20, 1], green: [0.36, 0.86, 0.42, 1], amber: [1.0, 0.66, 0.18, 1],
    grey: [0.48, 0.48, 0.5, 1], blue: [0.38, 0.64, 1.0, 1]
};

// Readability floor, in design pixels (the faces are drawn at 1:1 in Live's 169 px device height).
var MIN_TEXT = 8.5;         // nothing smaller; longer text is cut with an ellipsis instead of shrunk
var STATE_TEXT = 12;        // state words (RUNNING, NOT CONNECTED)
var BPM_TEXT = 20;          // the tempo readout
var LED_R = 3.5;
var KEY_MIN_H = 16;
var ELLIPSIS = "\u2026";

// Device widths: WIDE is the full face, COMPACT drops the left block and the big crossfader (live.thisdevice
// setwidth; the OT Crossfader device covers the fader).
var WIDE_W = 1500;
var COMPACT_W = 900;

/**
 * The longest prefix of str (plus an ellipsis) that fits.
 * @param str      the text
 * @param maxW     available width, or 0 for no limit
 * @param measure  function(text) -> width at the size it will be drawn
 * @return str itself when it fits, else a shortened str ending in ELLIPSIS (just the ellipsis at worst)
 */
function fitText(str, maxW, measure) {
    str = String(str);
    if (!maxW || measure(str) <= maxW) return str;
    for (var n = str.length - 1; n > 0; n--) {
        var cut = str.substring(0, n).replace(/\s+$/, "") + ELLIPSIS;
        if (measure(cut) <= maxW) return cut;
    }
    return ELLIPSIS;
}

/**
 * Live's song position as the unit counts it.
 * @param beats  current_song_time, in quarter notes
 * @param num    signature numerator   @param den  signature denominator
 * @return "bar.beat", both from 1
 */
function barBeat(beats, num, den) {
    var beatLen = 4 / (den > 0 ? den : 4);
    var barLen = (num > 0 ? num : 4) * beatLen;
    var b = Math.max(0, beats || 0) + 1e-6;
    return (Math.floor(b / barLen) + 1) + "." + (Math.floor((b % barLen) / beatLen) + 1);
}

/**
 * The unit-state word on the SYNC strip: what the Bridge believes the Octatrack's transport is doing. The unit never
 * reports it, so a running or stopped transport is only assumed (hollow).
 * @param s  {unit: 0|1 connected, playing: Live plays, syncrun: SYNC RUN on, resync: RESYNC waiting for the bar}
 * @return {word, colour: STYLE key, hollow}
 */
function transportWord(s) {
    if (!s.unit) return {word: "NO UNIT", colour: "grey", hollow: false};
    if (s.resync) return {word: "RESYNC", colour: "amber", hollow: false};
    if (!s.syncrun) return {word: "FREE", colour: "grey", hollow: true};
    return s.playing ? {word: "RUNNING", colour: "red", hollow: true} : {word: "STOPPED", colour: "grey", hollow: true};
}

if (typeof module !== "undefined") {
    module.exports = {STYLE: STYLE, MIN_TEXT: MIN_TEXT, STATE_TEXT: STATE_TEXT, BPM_TEXT: BPM_TEXT, LED_R: LED_R,
        KEY_MIN_H: KEY_MIN_H, ELLIPSIS: ELLIPSIS, WIDE_W: WIDE_W, COMPACT_W: COMPACT_W, fitText: fitText,
        barBeat: barBeat, transportWord: transportWord};
}

// draw.js \u2014 drawing helpers every face shares (jsui, mgraphics, ES5). Joined after model.js + perfstyle.js.
// Everything draws into G: mgraphics normally, an offscreen MGraphics while a face caches its static shell.
// Sizes are design pixels; text() applies the readability floor (perfstyle.js MIN_TEXT) and cuts with "\u2026".

var FONT_BUMP = 2;          // every label two points above its design size, for legibility at Live's device height
var G = mgraphics;

function setc(c, alpha) {
    G.set_source_rgba(c[0], c[1], c[2], (c[3] === undefined ? 1 : c[3]) * (alpha === undefined ? 1 : alpha));
}

function mix(a, b, k) {
    return [a[0] + (b[0] - a[0]) * k, a[1] + (b[1] - a[1]) * k, a[2] + (b[2] - a[2]) * k, 1];
}

function gradient(p, stops) {
    for (var i = 0; i < stops.length; i++) {
        var c = stops[i][1];
        p.add_color_stop_rgba(stops[i][0], c[0], c[1], c[2], c[3] === undefined ? 1 : c[3]);
    }
    G.set_source(p);
}

function linear(x1, y1, x2, y2, stops) { gradient(G.pattern_create_linear(x1, y1, x2, y2), stops); }
function radial(cx, cy, r0, r1, stops) { gradient(G.pattern_create_radial(cx, cy, r0, cx, cy, r1), stops); }
function roundRect(x, y, w, h, r) { G.rectangle_rounded(x, y, w, h, r * 2, r * 2); }
function circle(cx, cy, r) { G.ellipse(cx - r, cy - r, r * 2, r * 2); }

/** The font size a label is drawn at: design size + FONT_BUMP, never under MIN_TEXT. */
function fontSize(size) { return Math.max(size + FONT_BUMP, MIN_TEXT); }

/**
 * Draws one label.
 * @param size   design size (FONT_BUMP is added; the result is at least MIN_TEXT)
 * @param align  "left" | "center" | "right"
 * @param maxW   optional: text wider than this is cut with an ellipsis, never shrunk
 * @return the drawn width
 */
function text(str, x, y, size, color, align, font, maxW) {
    G.select_font_face(font || "Arial Bold");
    G.set_font_size(fontSize(size));
    var shown = fitText(str, maxW, function (s) { return G.text_measure(s)[0]; });
    var w = G.text_measure(shown)[0];
    setc(color);
    G.move_to(align === "center" ? x - w / 2 : align === "right" ? x - w : x, y);
    G.show_text(shown);
    return w;
}

function glow(cx, cy, r, color, strength) {
    radial(cx, cy, 0, r, [[0, [color[0], color[1], color[2], 0.5 * strength]],
        [0.45, [color[0], color[1], color[2], 0.18 * strength]], [1, [color[0], color[1], color[2], 0]]]);
    circle(cx, cy, r);
    G.fill();
}

/**
 * A status LED, never smaller than LED_R.
 * @param on      0..1 brightness
 * @param hollow  the state is assumed (the unit cannot confirm it): a ring in the colour instead of a lit dot
 */
function led(cx, cy, r, color, on, hollow) {
    r = Math.max(r, LED_R);
    if (on > 0 && hollow) {
        setc([0.14, 0.14, 0.15, 1]);
        circle(cx, cy, r);
        G.fill();
        setc(color, on);
        G.set_line_width(1.5);
        circle(cx, cy, r - 0.75);
        G.stroke();
        return;
    }
    if (on > 0) glow(cx, cy, r * 3, color, on);
    setc(on > 0 ? mix([0.12, 0.12, 0.13, 1], color, on) : [0.14, 0.14, 0.15, 1]);
    circle(cx, cy, r);
    G.fill();
}

/**
 * A state word in a pill: filled when known, outlined when assumed (perfstyle.js colour language).
 * @param st  {word, colour: STYLE key, hollow}
 */
function statePill(x, y, w, h, st) {
    var c = STYLE[st.colour];
    if (st.hollow) {
        setc(c, 0.9);
        G.set_line_width(1.5);
        roundRect(x + 0.75, y + 0.75, w - 1.5, h - 1.5, h / 2 - 1);
        G.stroke();
    } else {
        setc(mix([0.05, 0.05, 0.055, 1], c, st.colour === "grey" ? 0.35 : 0.85));
        roundRect(x, y, w, h, h / 2);
        G.fill();
    }
    text(st.word, x + w / 2, y + h / 2 + STATE_TEXT * 0.36, STATE_TEXT - FONT_BUMP,
        st.hollow ? c : st.colour === "grey" ? [0.8, 0.8, 0.82, 1] : [0.05, 0.05, 0.05, 1], "center", null, w - 6);
}

/**
 * Renders a face's static layer once into an offscreen image at twice the drawn size (sharp on Retina), so paint()
 * only blits it. Rebuilt when the key (layout + scale) changes.
 * @param cache  {key, image} owned by the face
 * @param key    anything that changes the static layer, as a string
 * @param w, h   design size   @param scale  design -> box pixels
 * @param drawFn draws the static layer in design units into G
 */
function cachedLayer(cache, key, w, h, scale, drawFn) {
    if (cache.key === key && cache.image) return cache.image;
    var k = 2 * scale;
    var mg = new MGraphics(Math.ceil(w * k), Math.ceil(h * k));
    mg.relative_coords = 0;
    mg.autofill = 0;
    var main = G;
    G = mg;
    mg.scale(k, k);
    try { drawFn(); } finally { G = main; }
    cache.image = new Image(mg);
    cache.key = key;
    return cache.image;
}

/** Blits a cachedLayer image at the origin of the current design space. */
function drawLayer(image, scale) {
    G.save();
    G.scale(1 / (2 * scale), 1 / (2 * scale));
    G.image_surface_draw(image);
    G.restore();
}

// panel.js \u2014 the Octatrack MKII face (jsui, mgraphics, ES5). build_bridge.py joins model.js + perfstyle.js + draw.js
// + panel.js + offline.js -> otpanel.js.
// Laid out after the unit (elektron.se top view): track keys T1-T4 | LCD | T5-T8, page keys under the LCD, LEVEL and
// data-entry knobs A-F, the crossfader between the SCENE A and SCENE B keys, 16 trig keys, and the SYNC strip at the
// right edge (BPM, bar.beat, unit state, SYNC keys, transport, trig-key layers). COMPACT (900 px) keeps the LCD, the
// knobs, the trig keys and the SYNC strip.
// The panel holds no state of its own: it draws the parameter values core.js mirrors to it and asks for changes.
// It repaints only when something it shows changes (no frame timer); the shell and fixed captions are a cached 2x
// image, and the hit areas are rebuilt only on resize, layout or selection changes.
// in:  vals <317 values> | val <i> <v> | heard <i> <v> | param <name> <v> | chans <auto?> <first> <auto> <pc>
//      | bpm <v> | syncstatus <text\u2026> | resync <1|0> | rx | tx | unit <1|0> (0 greys the face)
// out: ui <i> <v> | act <name> | note <n> | track|page|layer|compact|perfwin|syncbpm|syncrun|chmode|first|auto|pcch <v>
//      | bpm <v> | realign  (patcher routes these to core.js, the hidden parameters and otsync.js)
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;
inlets = 1;
outlets = 1;

var VH = 169;
var PRESS_MS = 140;
var FLASH_MS = 160;
var DRAG_PX = 2;            // vertical pixels per knob step
var BPM_DRAG_PX = 3;
var MIN_TEMPO = 20, MAX_TEMPO = 999;
var OFFLINE_AT = {x: 12, y: 27};    // the NOT CONNECTED pill, over the subtitle (WIDE) or the LCD header (COMPACT)

/** Where everything sits, per width. Track key columns flank the LCD; the SYNC strip is always at the right edge. */
function layoutFor(compact) {
    if (compact) {
        return {w: COMPACT_W, left: false, xf: false, trackL: 10, trackR: 322, trackTop: 10,
            lcd: {x: 54, y: 8, w: 260, h: 110}, pages: {x: 366, y: 8, w: 44, h: 17, dx: 0, dy: 19.4},
            knobs: {x: 442, pitch: 60, top: 26, bottom: 80, r: 16},
            trig: {x: 10, y: 127, w: 36, h: 26, pitch: 40.2}, side: {x: COMPACT_W - 238, w: 228},
            offline: {x: 60, y: 101}};
    }
    return {w: WIDE_W, left: true, xf: true, trackL: 186, trackR: 498, trackTop: 10,
        lcd: {x: 230, y: 8, w: 260, h: 110}, pages: {x: 230, y: 128, w: 39, h: 26, dx: 44.2, dy: 0},
        knobs: {x: 576, pitch: 62, top: 26, bottom: 80, r: 16}, xfader: {x: 830, w: 410, keyW: 58, keyH: 54, y: 16},
        trig: {x: 548, y: 127, w: 38, h: 26, pitch: 43.3}, side: {x: WIDE_W - 238, w: 228}, offline: OFFLINE_AT};
}
var TRACK_KEY = {w: 36, h: 23, pitch: 31};

var C = {
    shellTop: [0.085, 0.085, 0.09, 1], shellBottom: [0.04, 0.04, 0.045, 1], key: [0.16, 0.16, 0.17, 1],
    keyTop: [0.22, 0.22, 0.23, 1], keyEdge: [0.05, 0.05, 0.055, 1], legend: [0.80, 0.80, 0.82, 1],
    dim: [0.52, 0.52, 0.54, 1], faint: [0.34, 0.34, 0.36, 1], white: [0.96, 0.96, 0.96, 1],
    red: STYLE.red, green: STYLE.green, amber: STYLE.amber, blue: STYLE.blue,
    lcd: [0.03, 0.03, 0.035, 1], lcdText: [0.92, 0.94, 0.95, 1], lcdDim: [0.50, 0.52, 0.55, 1]
};

var state = {
    values: [], heard: {}, track: 0, page: 0, mode: "", layer: 0, compact: 0, perfwin: 0,
    chans: {auto: 0, first: 1, autoCh: 10, pc: 9}, bpm: 120, syncbpm: 1, syncrun: 0, syncText: "", resync: 0,
    rxAt: -1e9, txAt: -1e9, pressAt: {}, playing: 0, recording: 0, barBeat: "1.1", sig: [4, 4],
    unit: 1                 // assume connected until the first port scan says otherwise: no grey flash on load
};
for (var v0 = 0; v0 < PARAM_COUNT; v0++) state.values.push(0);
var L = layoutFor(0);
var hits = [];
var hitsDirty = true;       // rebuild the hit areas on the next paint
var shell = {key: null, image: null};
var geom = {scale: 1, ox: 0, oy: 0};
var drag = null;
var song = null;
var afterglow = null;       // one-shot repaint once a key press / MIDI LED flash is over

function now() { return new Date().getTime(); }
function send() { outlet(0, arrayfromargs(arguments)); }
function clamp(v, lo, hi) { return v < lo ? lo : v > hi ? hi : v; }
function relayout() { hitsDirty = true; }

/** Repaint now, and once more when the press highlight / LED flash has faded. */
function flashRedraw() {
    if (!afterglow) afterglow = new Task(function () { mgraphics.redraw(); }, this);
    afterglow.cancel();
    afterglow.schedule(Math.max(PRESS_MS, FLASH_MS) + 10);
    mgraphics.redraw();
}

// ================================================================== inputs

// live.thisdevice: the Live API is ready. Observe the transport and song position (repaint on a new bar.beat only).
function bang() {
    if (song) return;
    song = new LiveAPI(onSong, "live_set");
    song.property = "is_playing";
    var props = ["record_mode", "current_song_time", "signature_numerator", "signature_denominator"];
    for (var k = 0; k < props.length; k++) new LiveAPI(onSong, "live_set").property = props[k];
}

function onSong(args) {
    var v = Number(args[1]);
    if (args[0] === "is_playing") state.playing = v;
    else if (args[0] === "record_mode") state.recording = v;
    else if (args[0] === "signature_numerator") state.sig[0] = v;
    else if (args[0] === "signature_denominator") state.sig[1] = v;
    else if (args[0] === "current_song_time") {
        var bb = barBeat(v, state.sig[0], state.sig[1]);
        if (bb === state.barBeat) return;
        state.barBeat = bb;
    } else return;
    mgraphics.redraw();
}

function vals() {
    var a = arrayfromargs(arguments);
    for (var i = 0; i < a.length && i < PARAM_COUNT; i++) state.values[i] = a[i];
    mgraphics.redraw();
}

function val(i, v) {
    if (state.values[i] === v) return;
    state.values[i] = v;
    mgraphics.redraw();
}

/** core.js: this value came from the unit itself, so it is confirmed rather than assumed. */
function heard(i, v) { state.heard[i] = v; }

/** Echo of a stored panel parameter: track, page, layer, compact, perfwin, syncbpm, syncrun. */
function param(name, v) {
    state[name] = name === "syncbpm" || name === "syncrun" ? v : Math.round(v);
    if (name === "compact") L = layoutFor(state.compact);
    relayout();
    mgraphics.redraw();
}

function chans(isAuto, first, auto, pc) {
    state.chans = {auto: isAuto, first: first, autoCh: auto, pc: pc};
    mgraphics.redraw();
}

function bpm(v) { state.bpm = v; mgraphics.redraw(); }
function syncstatus() { state.syncText = arrayfromargs(arguments).join(" "); mgraphics.redraw(); }
function resync(v) { state.resync = v; mgraphics.redraw(); }
function rx() { state.rxAt = now(); flashRedraw(); }
function tx() { state.txAt = now(); flashRedraw(); }

function unit(v) {
    if (state.unit === v) return;
    state.unit = v;
    mgraphics.redraw();
}

// ================================================================== drawing helpers

function hit(id, x, y, w, h, arg) { if (hitsDirty) hits.push({id: id, x: x, y: y, w: w, h: h, arg: arg}); }
function pressed(id, t) { return t - (state.pressAt[id] || -1e9) < PRESS_MS; }
function on(i) { return state.values[i] ? 1 : 0; }
function assumed(i) { return state.heard[i] !== state.values[i]; }

/**
 * An Elektron-style square key: dark rubber cap, label in `color` when lit, else grey.
 * @param lit      0..1, how strongly its label glows
 * @param hollow   lit but only assumed (the unit cannot confirm it): an outline in the colour instead of a glow
 */
function squareKey(id, x, y, w, h, label, lit, color, t, arg, size, hollow) {
    var press = pressed(arg === undefined ? id : id + arg, t) ? 1 : 0;
    setc(C.keyEdge);
    roundRect(x, y + 1.5, w, h, 4);
    G.fill();
    linear(x, y, x, y + h, [[0, press ? C.key : C.keyTop], [1, C.key]]);
    roundRect(x, y + press, w, h - 1, 4);
    G.fill();
    if (lit > 0 && hollow) {
        setc(color, lit);
        G.set_line_width(1.5);
        roundRect(x + 1, y + 1 + press, w - 2, h - 3, 3.5);
        G.stroke();
    } else if (lit > 0) glow(x + w / 2, y + h / 2, Math.max(w, h) * 0.7, color, lit * 0.6);
    var fs = fontSize(size || 7);
    if (label) text(label, x + w / 2, y + h / 2 + fs * 0.36 + press, size || 7,
        lit > 0 ? mix(C.legend, color, lit) : C.legend, "center", null, w - 4);
    hit(id, x, y, w, h, arg);
}

/** A data-entry knob; value 0..127 sweeps 300\u00b0. param < 0 = no knob on this page: an unlit cap, no hit area. */
function knob(cx, cy, r, i, label, sub) {
    var a = (0.75 + (i < 0 ? 0 : state.values[i]) / 127 * 1.5) * Math.PI;
    radial(cx - r * 0.3, cy - r * 0.4, 0, r * 1.3, [[0, [0.30, 0.30, 0.32, 1]], [1, [0.06, 0.06, 0.07, 1]]]);
    circle(cx, cy, r);
    G.fill();
    setc([0, 0, 0, 0.6]);
    G.set_line_width(1);
    circle(cx, cy, r);
    G.stroke();
    if (i >= 0) {
        setc(C.white);
        G.set_line_width(2);
        G.move_to(cx + Math.cos(a) * r * 0.35, cy + Math.sin(a) * r * 0.35);
        G.line_to(cx + Math.cos(a) * r * 0.9, cy + Math.sin(a) * r * 0.9);
        G.stroke();
        hit("knob", cx - r - 4, cy - r - 4, r * 2 + 8, r * 2 + 8, i);
    }
    text(label, cx, cy + r + 10, 6.5, i < 0 ? C.faint : C.legend, "center", null, L.knobs.pitch - 4);
    text(sub || "\u2014", cx, cy + r + 19, 6.5, C.dim, "center", null, L.knobs.pitch - 4);
}

function lcdBox(x, y, w, h) {
    setc(C.lcd);
    roundRect(x, y, w, h, 2);
    G.fill();
    setc([1, 1, 1, 0.08]);
    G.set_line_width(1);
    roundRect(x, y, w, h, 2);
    G.stroke();
}

function numberBox(id, x, y, w, str) {
    lcdBox(x, y, w, 18);
    text(str, x + w / 2, y + 13, 6.5, C.lcdText, "center", "Menlo Bold", w - 3);
    hit(id, x, y, w, 18);
}

// ================================================================== the static layer (cached at 2x)

function drawStatic() {
    linear(0, 0, 0, VH, [[0, C.shellTop], [1, C.shellBottom]]);
    roundRect(0.5, 0.5, L.w - 1, VH - 1, 6);
    G.fill();
    setc([1, 1, 1, 0.05]);
    G.set_line_width(1);
    roundRect(0.5, 0.5, L.w - 1, VH - 1, 6);
    G.stroke();
    var s = L.side;
    text("BPM", s.x + 59, 47, 6.5, C.dim, "center");
    text("BAR", s.x + 132, 47, 6.5, C.dim, "center");
    text("UNIT", s.x + 194, 47, 6.5, C.dim, "center");
    if (L.left) {
        text("Octatrack", 12, 24, 13, C.white, "left", "Arial");
        text("MKII", 104, 24, 9, C.dim, "left", "Arial");
        text("CHANNELS", 12, 53, 6.5, C.dim, "left");
        text("AUTO", 12, 92, 6.5, C.dim, "left");
        text("PC", 108, 70, 6.5, C.dim, "left");
    }
    if (L.xf) {
        var xf = L.xfader, sx = xf.x + xf.keyW + 18, sw = xf.w - 2 * xf.keyW - 36;
        text("A \u25c4", sx, xf.y + xf.keyH + 13, 6.5, C.dim, "left");
        text("\u25ba B", sx + sw, xf.y + xf.keyH + 13, 6.5, C.dim, "right");
        text("click A / B, then a trig key picks the scene  \u00b7  CC 48 / 55 / 56", xf.x + xf.w / 2, xf.y + xf.keyH + 28,
            6.5, C.faint, "center", null, xf.w);
    }
}

// ================================================================== the face

function drawLeft(t) {
    var x = 12, ch = state.chans;
    if (state.unit) text("BRIDGE \u00b7 OCTABAM1 / OS 1.40C", x, 38, 6.5, C.dim, "left", null, 164);  // else: NOT CONNECTED
    squareKey("chmode", x, 57, 58, 18, ch.auto ? "AUTO ONLY" : "T1-8 = CH", ch.auto ? 1 : 0.4, C.amber, t, undefined,
        6.5);
    numberBox("first", x + 62, 57, 32, ch.auto ? "\u2014" : ch.first + "-" + (ch.first + 7));
    numberBox("pcch", x + 124, 57, 28, String(ch.pc));
    numberBox("auto", x + 36, 78, 28, String(ch.autoCh));
    // MIDI activity, like the unit's MIDI LEDs
    led(x + 78, 87, LED_R, C.green, Math.max(0, 1 - (t - state.rxAt) / FLASH_MS));
    text("IN", x + 84, 92, 6.5, C.dim, "left");
    led(x + 112, 87, LED_R, C.red, Math.max(0, 1 - (t - state.txAt) / FLASH_MS));
    text("OUT", x + 118, 92, 6.5, C.dim, "left");
    // YES / NO arm the selected track's one-shot trigs (Option = recorder trigs, Shift = all tracks); DUMP asks the unit
    squareKey("yes", x, 101, 50, 18, "YES", 0, C.green, t, undefined, 6.5);
    squareKey("no", x + 57, 101, 50, 18, "NO", 0, C.red, t, undefined, 6.5);
    squareKey("dump", x + 114, 101, 50, 18, "DUMP", 0, C.amber, t, undefined, 6.5);
    // PTN / BANK, as on the unit, beside the pattern name
    squareKey("ptn", x, 128, 42, 28, "PTN", state.mode === "ptn" ? 1 : 0, C.red, t);
    squareKey("bank", x + 47, 128, 42, 28, "BANK", state.mode === "bank" ? 1 : 0, C.red, t);
    lcdBox(x + 94, 128, 70, 28);
    text(patternName(state.values[IDX_BANK], state.values[IDX_PATTERN]), x + 129, 148, 11, C.lcdText, "center",
        "Menlo Bold");
}

function drawTrackKeys(t) {
    for (var tr = 0; tr < TRACKS; tr++) {
        var x = tr < 4 ? L.trackL : L.trackR;
        var y = L.trackTop + (tr % 4) * TRACK_KEY.pitch;
        var sel = tr === state.track;
        squareKey("trk", x, y, TRACK_KEY.w, TRACK_KEY.h, "", sel ? 1 : 0.25, C.green, t, tr);
        text("T" + (tr + 1), x + TRACK_KEY.w / 2, y + 11, 7, sel ? C.green : C.legend, "center");
        // mute / solo / cue, hollow while only assumed (the unit has not sent them back)
        var m = trackParam(tr, 49), so = trackParam(tr, 50), cu = trackParam(tr, 51);
        led(x + 8, y + 17, LED_R, C.red, on(m), assumed(m));
        led(x + 18, y + 17, LED_R, C.blue, on(so), assumed(so));
        led(x + 28, y + 17, LED_R, C.amber, on(cu), assumed(cu));
    }
}

function lcdHint() {
    var pick = {sceneA: "PICK SCENE A: TRIG 1-16", sceneB: "PICK SCENE B: TRIG 1-16", ptn: "PICK PATTERN: TRIG 1-16",
        bank: "PICK BANK A-P: TRIG 1-16"}[state.mode];
    if (pick) return pick;
    var layer = TRIG_LAYERS[state.layer];
    if (layer === "play" || layer === "rec") return "NOTES: SET TRIG CH OR AUTO + NOTE MAP STANDARD ON THE UNIT";
    var trig = {mute: "TRIG 1-8 MUTE 9-16 CUE", solo: "TRIG 1-8 SOLO", midi: "TRIG MIDI 1-8 MUTE / SOLO"}[layer];
    return "SCN A" + (state.values[IDX_SCENE_A] + 1) + " XF " + Math.round(state.values[IDX_XFADE]) + " SCN B"
        + (state.values[IDX_SCENE_B] + 1) + "  " + trig;
}

function drawLcd() {
    var lcd = L.lcd, tr = state.track, page = PANEL_PAGES[state.page];
    lcdBox(lcd.x, lcd.y, lcd.w, lcd.h);
    var x = lcd.x + 8, top = lcd.y + 15;
    text("T" + (tr + 1) + " " + page.label, x, top, 8, C.lcdText, "left", "Menlo Bold");
    var lvl = state.values[trackParam(tr, 46)];
    text("LEV", lcd.x + 86, top, 6.5, C.lcdDim, "left", "Menlo");
    setc(C.lcdDim);
    G.rectangle(lcd.x + 112, top - 7, 50, 6);
    G.fill();
    setc(C.lcdText);
    G.rectangle(lcd.x + 112, top - 7, 50 * lvl / 127, 6);
    G.fill();
    text(patternName(state.values[IDX_BANK], state.values[IDX_PATTERN]), lcd.x + lcd.w - 8, top, 8, C.lcdText,
        "right", "Menlo Bold");
    // the six knobs of the page, 2 rows x 3 like the unit's screen; drag them here or on the knobs at right
    for (var k = 0; k < 6; k++) {
        var cx = lcd.x + 44 + (k % 3) * 86, cy = lcd.y + 44 + Math.floor(k / 3) * 37;
        var i = pageKnobParam(tr, state.page, k);
        if (i < 0) continue;
        text(page.names[k], cx, cy - 12, 6.5, C.lcdText, "center", "Menlo", 80);
        setc(C.lcdDim);
        G.set_line_width(1.2);
        G.arc(cx - 20, cy, 7, 0.75 * Math.PI, 2.25 * Math.PI);
        G.stroke();
        setc(C.lcdText);
        G.set_line_width(2);
        G.arc(cx - 20, cy, 7, 0.75 * Math.PI, (0.75 + state.values[i] / 127 * 1.5) * Math.PI);
        G.stroke();
        text(displayValue(page.ccs[k], state.values[i]), cx + 18, cy + 4, 8, C.lcdText, "right", "Menlo Bold");
        hit("knob", cx - 32, cy - 18, 70, 30, i);
    }
    text(lcdHint(), x, lcd.y + lcd.h - 6, 6.5, state.mode ? C.amber : C.lcdDim, "left", "Menlo", lcd.w - 16);
}

function drawPageKeys(t) {
    var p = L.pages;
    for (var k = 0; k < PANEL_PAGES.length; k++) {
        squareKey("page", p.x + k * p.dx, p.y + k * p.dy, p.w, p.h, PANEL_PAGES[k].label, k === state.page ? 1 : 0,
            C.red, t, k, 6.5);
    }
}

function drawKnobs() {
    var tr = state.track, kn = L.knobs, names = PANEL_PAGES[state.page].names;
    var cols = [["LEVEL", trackParam(tr, 46), "MAIN", "CUE", trackParam(tr, 47), "CUE OUT"]];
    for (var c = 0; c < 3; c++) {
        cols.push([KNOBS.charAt(c), pageKnobParam(tr, state.page, c), names[c],
            KNOBS.charAt(c + 3), pageKnobParam(tr, state.page, c + 3), names[c + 3]]);
    }
    for (var k = 0; k < 4; k++) {
        var cx = kn.x + k * kn.pitch, col = cols[k];
        knob(cx, kn.top, kn.r, col[1], col[0], col[2]);
        knob(cx, kn.bottom, kn.r, col[4], col[3], col[5]);
    }
}

function drawCrossfader(t) {
    var xf = L.xfader, y = xf.y, ax = xf.x, bx = xf.x + xf.w - xf.keyW;
    squareKey("sceneA", ax, y, xf.keyW, xf.keyH, "A", state.mode === "sceneA" ? 1 : 0.35, C.red, t, undefined, 14);
    squareKey("sceneB", bx, y, xf.keyW, xf.keyH, "B", state.mode === "sceneB" ? 1 : 0.35, C.red, t, undefined, 14);
    text("SCENE " + (state.values[IDX_SCENE_A] + 1), ax + xf.keyW / 2, y + xf.keyH + 13, 6.5, C.legend, "center");
    text("SCENE " + (state.values[IDX_SCENE_B] + 1), bx + xf.keyW / 2, y + xf.keyH + 13, 6.5, C.legend, "center");
    // the fader: slot, ticks, handle; dragging anywhere on the strip moves it
    var sx = ax + xf.keyW + 18, sw = bx - 18 - sx, sy = y + xf.keyH / 2;
    for (var k = 0; k <= 16; k++) {
        var tx = sx + sw * k / 16;
        setc(k % 4 === 0 ? C.dim : C.faint);
        G.set_line_width(k % 4 === 0 ? 1.4 : 1);
        G.move_to(tx, sy + 9);
        G.line_to(tx, sy + (k % 4 === 0 ? 20 : 16));
        G.stroke();
    }
    setc([0, 0, 0, 1]);
    roundRect(sx - 2, sy - 3, sw + 4, 6, 3);
    G.fill();
    var v = state.values[IDX_XFADE];
    var hx = sx + sw * v / 127;
    linear(hx - 9, sy - 22, hx + 9, sy + 22, [[0, [0.92, 0.92, 0.93, 1]], [0.5, [0.62, 0.62, 0.64, 1]], [1, [0.85, 0.85, 0.86, 1]]]);
    roundRect(hx - 9, sy - 22, 18, 44, 4);
    G.fill();
    setc([0.1, 0.1, 0.1, 1]);
    G.set_line_width(2);
    G.move_to(hx, sy - 16);
    G.line_to(hx, sy + 16);
    G.stroke();
    text("CROSSFADER  " + Math.round(v), sx + sw / 2, y + xf.keyH + 13, 7, C.white, "center");
    hit("xfader", sx - 10, y, sw + 20, xf.keyH, {x: sx, w: sw});
}

function drawTrigKeys(t) {
    var tg = L.trig, layer = TRIG_LAYERS[state.layer];
    for (var k = 0; k < 16; k++) {
        var x = tg.x + k * tg.pitch;
        var lab = trigLabel(state.mode, k, layer);
        var a = trigAction(state.mode, k, layer);
        var lit = trigLit(state.mode, k, state.values, layer) ? 1 : 0;
        var colour = STYLE[lab.colour];
        var isNumber = /^[A-Z]?\d+$/.test(lab.main) || lab.main.length === 1;
        squareKey("trig", x, tg.y, tg.w, tg.h, lab.main, lit, colour, t, k, isNumber ? 8 : 6.5,
            lit && a && a.toggle !== undefined && assumed(a.toggle));
        if (lab.sub) text(lab.sub, x + tg.w / 2, tg.y + tg.h + 10, 6.5, C.dim, "center", null, tg.pitch - 2);
    }
}

/** The SYNC strip, the same on every hardware face: RUN lamp, BPM, bar.beat, unit state, SYNC keys, transport. */
function drawSide(t) {
    var x = L.side.x;
    led(x + 6, 20, 4.5, C.red, state.playing ? 1 : 0);
    lcdBox(x + 14, 4, 90, 32);
    text(state.bpm.toFixed(1), x + 99, 28, BPM_TEXT - FONT_BUMP, state.syncbpm ? C.lcdText : C.lcdDim, "right",
        "Menlo Bold");
    if (state.syncbpm) hit("bpm", x + 14, 4, 90, 32);
    lcdBox(x + 108, 4, 48, 32);
    text(state.barBeat, x + 132, 26, 12, state.playing ? C.lcdText : C.lcdDim, "center", "Menlo Bold", 44);
    statePill(x + 160, 7, 68, 26, transportWord({unit: state.unit, playing: state.playing, syncrun: state.syncrun,
        resync: state.resync}));
    squareKey("syncbpm", x, 51, 74, 20, "SYNC BPM", state.syncbpm ? 1 : 0, C.green, t, undefined, 6.5);
    squareKey("syncrun", x + 77, 51, 74, 20, "SYNC RUN", state.syncrun ? 1 : 0, C.green, t, undefined, 6.5);
    squareKey("realign", x + 154, 51, 74, 20, "RESYNC", state.resync ? 1 : 0, C.amber, t, undefined, 6.5);
    text(state.syncText || "SYNC RUN sends Start/Stop \u00b7 RESYNC restarts on the bar", x, 86, 6.5, C.dim, "left", null,
        L.side.w);
    // transport: the unit's REC / PLAY / STOP keys driving Live (REC = arrangement record, records automation)
    squareKey("rec", x, 93, 36, 26, "\u25cf", state.recording ? 1 : 0, C.red, t, undefined, 10);
    squareKey("play", x + 40, 93, 36, 26, "\u25b6", state.playing ? 1 : 0, C.green, t, undefined, 10);
    squareKey("stop", x + 80, 93, 36, 26, "\u25a0", 0, C.legend, t, undefined, 9);
    squareKey("perfwin", x + 122, 93, 48, 26, "PERF", state.perfwin ? 1 : 0, C.green, t, undefined, 6.5);
    squareKey("compact", x + 176, 93, 52, 26, state.compact ? "WIDE" : "COMPACT", 0, C.legend, t, undefined, 6.5);
    // trig-key layers
    for (var k = 0; k < TRIG_LAYERS.length; k++) {
        squareKey("layer", x + k * 46.5, 127, 42, 26, TRIG_LAYER_LABELS[k], k === state.layer ? 1 : 0,
            k >= 3 ? C.red : C.amber, t, k, 6.5);
    }
}

function paint() {
    var size = mgraphics.size;
    var t = now();
    geom.scale = size[1] / VH;
    if (size[0] < L.w * geom.scale) geom.scale = size[0] / L.w;
    geom.ox = 0;
    geom.oy = (size[1] - VH * geom.scale) / 2;
    if (hitsDirty) hits = [];
    G = mgraphics;
    G.save();
    G.translate(geom.ox, geom.oy);
    G.scale(geom.scale, geom.scale);
    drawLayer(cachedLayer(shell, L.w + "x" + geom.scale, L.w, VH, geom.scale, drawStatic), geom.scale);
    if (L.left) drawLeft(t);
    drawTrackKeys(t);
    drawLcd();
    drawPageKeys(t);
    drawKnobs();
    if (L.xf) drawCrossfader(t);
    drawTrigKeys(t);
    drawSide(t);
    if (!state.unit) drawOffline(L.w, VH, L.offline.x, L.offline.y);
    G.restore();
    hitsDirty = false;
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

function toggle(i) { send("ui", i, state.values[i] ? 0 : 1); }

function setFader(found) {
    var a = found.hit.arg;
    setValue(IDX_XFADE, clamp((found.x - a.x) / a.w, 0, 1) * 127);
}

function pickMode(mode) { state.mode = state.mode === mode ? "" : mode; }

/** A stored panel setting: shown at once, saved by its hidden parameter (which echoes it back through param). */
function setting(name, v) {
    state[name] = v;
    if (name === "compact") L = layoutFor(v);
    relayout();
    send(name, v);
}

function trig(key) {
    var a = trigAction(state.mode, key, TRIG_LAYERS[state.layer]);
    if (!a) return;
    if (a.toggle !== undefined) toggle(a.toggle);
    else if (a.note !== undefined) send("note", a.note);
    else { setValue(a.param, a.value); state.mode = ""; }
}

function onclick(x, y, button, cmd, shift, capslock, option, ctrl) {
    var found = findHit(x, y);
    drag = null;
    if (!found) return;
    var h = found.hit, t = now();
    state.pressAt[h.arg === undefined || typeof h.arg === "object" ? h.id : h.id + h.arg] = t;
    if (h.id === "trk") {
        if (option) toggle(trackParam(h.arg, 49));
        else if (cmd) toggle(trackParam(h.arg, 51));
        else if (shift) toggle(trackParam(h.arg, 50));
        else setting("track", h.arg);
    } else if (h.id === "page") {
        setting("page", h.arg);
    } else if (h.id === "layer") {
        state.mode = "";
        setting("layer", h.arg);
    } else if (h.id === "knob") {
        drag = {id: "knob", i: h.arg, y: y, start: state.values[h.arg]};
    } else if (h.id === "xfader") {
        drag = {id: "xfader", found: found};
        setFader(found);
    } else if (h.id === "sceneA" || h.id === "sceneB" || h.id === "ptn" || h.id === "bank") {
        pickMode(h.id);
    } else if (h.id === "trig") {
        trig(h.arg);
    } else if (h.id === "chmode") {
        send("chmode", state.chans.auto ? 0 : 1);
    } else if (h.id === "yes" || h.id === "no") {
        send("act", (h.id === "yes" ? "arm" : "disarm") + (shift ? "all" : option ? "rec" : ""));
    } else if (h.id === "dump") {
        send("act", "dump");
    } else if (h.id === "syncbpm" || h.id === "syncrun" || h.id === "compact" || h.id === "perfwin") {
        setting(h.id, state[h.id] ? 0 : 1);
    } else if (h.id === "realign") {
        send("realign");
    } else if (h.id === "bpm") {
        drag = {id: "bpm", y: y, start: Math.round(state.bpm)};
    } else if (h.id === "first" || h.id === "auto" || h.id === "pcch") {
        drag = {id: h.id, y: y, start: channelSetting(h.id)};
    } else if (song && (h.id === "play" || h.id === "stop")) {
        song.call(h.id === "play" ? "start_playing" : "stop_playing");
    } else if (song && h.id === "rec") {
        song.set("record_mode", state.recording ? 0 : 1);
    }
    flashRedraw();
}
onclick.local = 1;

var SETTING_RANGE = {first: [1, 9], auto: [1, 16], pcch: [1, 16]};

function channelSetting(id) {
    return id === "first" ? state.chans.first : id === "auto" ? state.chans.autoCh : state.chans.pc;
}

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
        send(h.id, clamp(channelSetting(h.id) + dir, SETTING_RANGE[h.id][0], SETTING_RANGE[h.id][1]));
    }
    mgraphics.redraw();
}
onwheel.local = 1;

function onresize() { relayout(); mgraphics.redraw(); }
onresize.local = 1;

// offline.js \u2014 the "unit not connected" veil shared by every face (jsui, mgraphics, ES5; needs perfstyle.js). The
// builders join it into otpanel.js, otxfpanel.js and otperf.js after the face itself, which calls drawOffline() last in paint(), so the veil covers
// everything. It registers no hit areas: every control stays usable while the unit is away.

var OFFLINE_VEIL = [0.2, 0.2, 0.21, 0.6];       // lifts the black, halves the lit: the face reads as switched off
var OFFLINE_LABEL = "NOT CONNECTED";
var OFFLINE_TEXT = STYLE.amber;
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
    g.set_font_size(STATE_TEXT);                // a state word: perfstyle.js floor
    var tw = g.text_measure(OFFLINE_LABEL)[0];
    g.set_source_rgba(OFFLINE_PILL[0], OFFLINE_PILL[1], OFFLINE_PILL[2], OFFLINE_PILL[3]);
    g.rectangle_rounded(px, py, tw + 24, 18, 9, 9);
    g.fill();
    g.set_source_rgba(OFFLINE_TEXT[0], OFFLINE_TEXT[1], OFFLINE_TEXT[2], OFFLINE_TEXT[3]);
    g.ellipse(px + 6, py + 5.5, LED_R * 2, LED_R * 2);
    g.fill();
    g.move_to(px + 17, py + 13.5);
    g.show_text(OFFLINE_LABEL);
}
