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

// xfpanel.js \u2014 the OT Crossfader device's face (jsui, mgraphics, ES5). build_crossfader.py joins model.js +
// perfstyle.js + draw.js + xfpanel.js + offline.js -> otxfpanel.js.
// One big crossfader between the SCENE A and SCENE B keys, and 16 scene keys per side. It drives the Octatrack
// Bridge on any track through [send otb.link.in]; the Bridge sends the CC and mirrors back through otb.link.out.
// It repaints only on a change (and once when the link times out); the shell is a cached 2x image.
// in:  val <i> <v> (one of IDX_XFADE / IDX_SCENE_A / IDX_SCENE_B) | link (the Bridge answered)
//      | unit <1|0> (the Bridge's port scan, every 2 s: a heartbeat too; 0 greys the face while the link is live)
// out: xf <v> | sceneA <v> | sceneB <v>   (to this device's own parameters, so Live can automate them here too)
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;
inlets = 1;
outlets = 1;

var VW = 540;
var VH = 169;
var LINK_MS = 5000;         // the LINK lamp stays lit this long after the Bridge last answered (it scans every 2 s)
var KEY = {w: 64, h: 70, y: 18};
var FADER = {x: 96, w: 348, y: 53};
var MINI = {w: 28, h: 18, pitch: 31, y: 120};
var OFFLINE_AT = {x: 330, y: 1};     // the NOT CONNECTED pill, top row beside the link lamp

var C = {
    shell: [0.06, 0.06, 0.065, 1], key: [0.16, 0.16, 0.17, 1], keyTop: [0.22, 0.22, 0.23, 1],
    keyEdge: [0.05, 0.05, 0.055, 1], legend: [0.80, 0.80, 0.82, 1], dim: [0.52, 0.52, 0.54, 1],
    faint: [0.34, 0.34, 0.36, 1], white: [0.96, 0.96, 0.96, 1], red: STYLE.red, green: STYLE.green
};

var state = {xf: 0, sceneA: 0, sceneB: 0, linkAt: -1e9, unit: 1, pressAt: {}};
var hits = [];
var drag = null;
var geom = {scale: 1, ox: 0, oy: 0};
var shell = {key: null, image: null};
var linkExpiry = null;       // one-shot repaint when the link times out: nothing else would redraw the lamp off

function now() { return new Date().getTime(); }
function clamp(v, lo, hi) { return v < lo ? lo : v > hi ? hi : v; }

function val(i, v) {
    if (i === IDX_XFADE) state.xf = v;
    else if (i === IDX_SCENE_A) state.sceneA = v;
    else if (i === IDX_SCENE_B) state.sceneB = v;
    mgraphics.redraw();
}

function link() {
    state.linkAt = now();
    if (!linkExpiry) linkExpiry = new Task(function () { mgraphics.redraw(); }, this);
    linkExpiry.cancel();
    linkExpiry.schedule(LINK_MS + 1);
    mgraphics.redraw();
}

/** The Bridge's verdict on the Octatrack; arriving at all proves the Bridge is there. */
function unit(v) {
    state.unit = v;
    link();
}

function hit(id, x, y, w, h, arg) { hits.push({id: id, x: x, y: y, w: w, h: h, arg: arg}); }

function key(id, x, y, w, h, label, lit, size, arg) {
    setc(C.keyEdge);
    roundRect(x, y + 1.5, w, h, 4);
    G.fill();
    setc(lit ? [0.24, 0.10, 0.09, 1] : C.keyTop);
    roundRect(x, y, w, h - 1, 4);
    G.fill();
    text(label, x + w / 2, y + h / 2 + fontSize(size) * 0.36, size, lit ? C.red : C.legend, "center", null, w - 2);
    hit(id, x, y, w, h, arg);
}

function drawStatic() {
    setc(C.shell);
    roundRect(0.5, 0.5, VW - 1, VH - 1, 6);
    G.fill();
    text("SCENE A", 14, MINI.y - 5, 6.5, C.dim, "left");
    text("SCENE B", VW - 14, MINI.y - 5, 6.5, C.dim, "right");
}

function paint() {
    var size = mgraphics.size;
    geom.scale = Math.min(size[0] / VW, size[1] / VH);
    geom.ox = (size[0] - VW * geom.scale) / 2;
    geom.oy = (size[1] - VH * geom.scale) / 2;
    hits = [];
    G = mgraphics;
    G.save();
    G.translate(geom.ox, geom.oy);
    G.scale(geom.scale, geom.scale);
    drawLayer(cachedLayer(shell, String(geom.scale), VW, VH, geom.scale, drawStatic), geom.scale);
    key("sceneA", 14, KEY.y, KEY.w, KEY.h, "A", 1, 22);
    key("sceneB", VW - 14 - KEY.w, KEY.y, KEY.w, KEY.h, "B", 1, 22);
    text("SCENE " + (state.sceneA + 1), 14 + KEY.w / 2, KEY.y + KEY.h + 13, 6.5, C.legend, "center");
    text("SCENE " + (state.sceneB + 1), VW - 14 - KEY.w / 2, KEY.y + KEY.h + 13, 6.5, C.legend, "center");
    drawFader();
    drawMinis();
    var linked = now() - state.linkAt < LINK_MS;
    led(FADER.x + 4, 9, LED_R, C.green, linked ? 1 : 0);
    text(linked ? "LINKED TO OCTATRACK BRIDGE" : "NEEDS AN OCTATRACK BRIDGE IN THE SET", FADER.x + 12, 13, 6.5,
        linked ? C.legend : C.dim, "left", null, 230);
    if (linked && !state.unit) drawOffline(VW, VH, OFFLINE_AT.x, OFFLINE_AT.y);
    G.restore();
}

function drawFader() {
    var sx = FADER.x, sw = FADER.w, sy = FADER.y;
    for (var k = 0; k <= 16; k++) {
        setc(k % 4 === 0 ? C.dim : C.faint);
        G.set_line_width(k % 4 === 0 ? 1.5 : 1);
        G.move_to(sx + sw * k / 16, sy + 12);
        G.line_to(sx + sw * k / 16, sy + (k % 4 === 0 ? 26 : 21));
        G.stroke();
    }
    setc([0, 0, 0, 1]);
    roundRect(sx - 2, sy - 4, sw + 4, 8, 4);
    G.fill();
    var hx = sx + sw * state.xf / 127;
    setc([0.86, 0.86, 0.87, 1]);
    roundRect(hx - 11, sy - 28, 22, 56, 5);
    G.fill();
    setc([0.1, 0.1, 0.1, 1]);
    G.set_line_width(2.5);
    G.move_to(hx, sy - 21);
    G.line_to(hx, sy + 21);
    G.stroke();
    text(String(Math.round(state.xf)), sx + sw / 2, sy + 46, 10, C.white, "center", "Menlo Bold");
    hit("fader", sx - 12, sy - 30, sw + 24, 60, null);
}

function drawMinis() {
    for (var s = 0; s < SCENES; s++) {
        var col = s % 8, row = Math.floor(s / 8);
        key("pickA", 14 + col * MINI.pitch, MINI.y + row * (MINI.h + 3), MINI.w, MINI.h, String(s + 1),
            s === state.sceneA, 6.5, s);
        key("pickB", VW - 14 - 8 * MINI.pitch + 3 + col * MINI.pitch, MINI.y + row * (MINI.h + 3), MINI.w, MINI.h,
            String(s + 1), s === state.sceneB, 6.5, s);
    }
}

function findHit(x, y) {
    var vx = (x - geom.ox) / geom.scale, vy = (y - geom.oy) / geom.scale;
    for (var i = hits.length - 1; i >= 0; i--) {
        var h = hits[i];
        if (vx >= h.x && vx <= h.x + h.w && vy >= h.y && vy <= h.y + h.h) return {hit: h, x: vx};
    }
    return null;
}

function faderTo(vx) {
    var v = Math.round(clamp((vx - FADER.x) / FADER.w, 0, 1) * 127);
    if (v !== state.xf) { state.xf = v; outlet(0, "xf", v); }
}

function onclick(x, y) {
    var f = findHit(x, y);
    drag = null;
    if (!f) return;
    var h = f.hit;
    if (h.id === "fader") { drag = true; faderTo(f.x); }
    else if (h.id === "pickA") outlet(0, "sceneA", h.arg);
    else if (h.id === "pickB") outlet(0, "sceneB", h.arg);
    else if (h.id === "sceneA") { state.xf = 0; outlet(0, "xf", 0); }      // the A key snaps the fader to A
    else if (h.id === "sceneB") { state.xf = 127; outlet(0, "xf", 127); }
    mgraphics.redraw();
}
onclick.local = 1;

function ondrag(x, y, button) {
    if (!drag) return;
    if (!button) { drag = null; return; }
    faderTo((x - geom.ox) / geom.scale);
    mgraphics.redraw();
}
ondrag.local = 1;

function onwheel(x, y, wheelX, wheelY, cmd, shift) {
    var f = findHit(x, y);
    if (!f || wheelY === 0) return;
    var dir = wheelY > 0 ? 1 : -1;
    if (f.hit.id === "fader") {
        var v = clamp(state.xf + dir * (shift ? 10 : 1), 0, 127);
        if (v !== state.xf) { state.xf = v; outlet(0, "xf", v); }
    } else if (f.hit.id === "sceneA" || f.hit.id === "pickA") outlet(0, "sceneA", clamp(state.sceneA + dir, 0, 15));
    else if (f.hit.id === "sceneB" || f.hit.id === "pickB") outlet(0, "sceneB", clamp(state.sceneB + dir, 0, 15));
    mgraphics.redraw();
}
onwheel.local = 1;

function onresize() { mgraphics.redraw(); }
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
