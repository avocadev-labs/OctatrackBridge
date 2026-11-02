// perfstyle.js — the look every hardware face shares, as pure rules (ES5, no Max calls): the colour language, the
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
var ELLIPSIS = "…";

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
