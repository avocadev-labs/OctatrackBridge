// draw.js — drawing helpers every face shares (jsui, mgraphics, ES5). Joined after model.js + perfstyle.js.
// Everything draws into G: mgraphics normally, an offscreen MGraphics while a face caches its static shell.
// Sizes are design pixels; text() applies the readability floor (perfstyle.js MIN_TEXT) and cuts with "…".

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
