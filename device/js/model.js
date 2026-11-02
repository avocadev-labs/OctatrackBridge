// model.js — the Octatrack MKII's MIDI surface as pure rules (ES5, no Max or Live calls), shared by the panel (jsui)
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
    {id: "amp", label: "AMP", first: 22, names: ["ATK", "HOLD", "REL", "VOL", "BAL", "—"]},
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
