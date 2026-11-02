// offline.js — the "unit not connected" veil shared by both faces (jsui, mgraphics, ES5). The builders join it into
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
