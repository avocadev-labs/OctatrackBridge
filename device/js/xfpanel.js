// xfpanel.js — the OT Crossfader device's face (jsui, mgraphics, ES5). build_crossfader.py joins model.js +
// xfpanel.js + offline.js -> otxfpanel.js.
// One big crossfader between the SCENE A and SCENE B keys, and 16 scene keys per side. It drives the Octatrack
// Bridge on any track through [send otb.link.in]; the Bridge sends the CC and mirrors back through otb.link.out.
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
var FONT_BUMP = 2;
var PRESS_MS = 140;
var LINK_MS = 5000;         // the LINK lamp stays lit this long after the Bridge last answered (it scans every 2 s)
var KEY = {w: 64, h: 70, y: 16};
var FADER = {x: 96, w: 348, y: 51};
var MINI = {w: 28, h: 15, pitch: 31, y: 116};
var OFFLINE_AT = {x: 250, y: 1};     // the NOT CONNECTED pill, top row beside the link lamp

var C = {
    shell: [0.06, 0.06, 0.065, 1], key: [0.16, 0.16, 0.17, 1], keyTop: [0.22, 0.22, 0.23, 1],
    keyEdge: [0.05, 0.05, 0.055, 1], legend: [0.80, 0.80, 0.82, 1], dim: [0.48, 0.48, 0.5, 1],
    faint: [0.28, 0.28, 0.3, 1], white: [0.96, 0.96, 0.96, 1], red: [1.0, 0.24, 0.20, 1],
    green: [0.36, 0.86, 0.42, 1]
};

var state = {xf: 0, sceneA: 0, sceneB: 0, linkAt: -1e9, unit: 1, pressAt: {}};
var hits = [];
var drag = null;
var geom = {scale: 1, ox: 0, oy: 0};

function now() { return new Date().getTime(); }
function clamp(v, lo, hi) { return v < lo ? lo : v > hi ? hi : v; }

function val(i, v) {
    if (i === IDX_XFADE) state.xf = v;
    else if (i === IDX_SCENE_A) state.sceneA = v;
    else if (i === IDX_SCENE_B) state.sceneB = v;
    mgraphics.redraw();
}

var linkExpiry = null;       // one-shot repaint when the link times out: nothing else would redraw the lamp off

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

function setc(c) { mgraphics.set_source_rgba(c[0], c[1], c[2], c[3] === undefined ? 1 : c[3]); }
function roundRect(x, y, w, h, r) { mgraphics.rectangle_rounded(x, y, w, h, r * 2, r * 2); }
function hit(id, x, y, w, h, arg) { hits.push({id: id, x: x, y: y, w: w, h: h, arg: arg}); }

function text(str, x, y, size, color, align, font) {
    var g = mgraphics;
    g.select_font_face(font || "Arial Bold");
    g.set_font_size(size + FONT_BUMP);
    var w = g.text_measure(str)[0];
    setc(color);
    g.move_to(align === "center" ? x - w / 2 : align === "right" ? x - w : x, y);
    g.show_text(str);
}

function key(id, x, y, w, h, label, lit, size, arg) {
    var g = mgraphics;
    setc(C.keyEdge);
    roundRect(x, y + 1.5, w, h, 4);
    g.fill();
    setc(lit ? [0.24, 0.10, 0.09, 1] : C.keyTop);
    roundRect(x, y, w, h - 1, 4);
    g.fill();
    text(label, x + w / 2, y + h / 2 + size * 0.45 + 1, size, lit ? C.red : C.legend, "center");
    hit(id, x, y, w, h, arg);
}

function paint() {
    var g = mgraphics;
    var size = g.size;
    geom.scale = Math.min(size[0] / VW, size[1] / VH);
    geom.ox = (size[0] - VW * geom.scale) / 2;
    geom.oy = (size[1] - VH * geom.scale) / 2;
    hits = [];
    g.save();
    g.translate(geom.ox, geom.oy);
    g.scale(geom.scale, geom.scale);
    setc(C.shell);
    roundRect(0.5, 0.5, VW - 1, VH - 1, 6);
    g.fill();
    key("sceneA", 14, KEY.y, KEY.w, KEY.h, "A", 1, 22);
    key("sceneB", VW - 14 - KEY.w, KEY.y, KEY.w, KEY.h, "B", 1, 22);
    text("SCENE " + (state.sceneA + 1), 14 + KEY.w / 2, KEY.y + KEY.h + 12, 6, C.legend, "center");
    text("SCENE " + (state.sceneB + 1), VW - 14 - KEY.w / 2, KEY.y + KEY.h + 12, 6, C.legend, "center");
    drawFader();
    drawMinis();
    var linked = now() - state.linkAt < LINK_MS;
    setc(linked ? C.green : C.faint);
    g.ellipse(FADER.x, 6, 6, 6);
    g.fill();
    text(linked ? "LINKED TO OCTATRACK BRIDGE" : "NEEDS AN OCTATRACK BRIDGE IN THE SET", FADER.x + 10, 12, 4.6,
        linked ? C.legend : C.dim, "left");
    if (linked && !state.unit) drawOffline(VW, VH, OFFLINE_AT.x, OFFLINE_AT.y);
    g.restore();
}

function drawFader() {
    var g = mgraphics;
    var sx = FADER.x, sw = FADER.w, sy = FADER.y;
    for (var k = 0; k <= 16; k++) {
        setc(k % 4 === 0 ? C.dim : C.faint);
        g.set_line_width(k % 4 === 0 ? 1.5 : 1);
        g.move_to(sx + sw * k / 16, sy + 12);
        g.line_to(sx + sw * k / 16, sy + (k % 4 === 0 ? 26 : 21));
        g.stroke();
    }
    setc([0, 0, 0, 1]);
    roundRect(sx - 2, sy - 4, sw + 4, 8, 4);
    g.fill();
    var hx = sx + sw * state.xf / 127;
    setc([0.86, 0.86, 0.87, 1]);
    roundRect(hx - 11, sy - 28, 22, 56, 5);
    g.fill();
    setc([0.1, 0.1, 0.1, 1]);
    g.set_line_width(2.5);
    g.move_to(hx, sy - 21);
    g.line_to(hx, sy + 21);
    g.stroke();
    text(String(Math.round(state.xf)), sx + sw / 2, sy + 44, 10, C.white, "center", "Menlo Bold");
    hit("fader", sx - 12, sy - 30, sw + 24, 60, null);
}

function drawMinis() {
    text("SCENE A", 14, MINI.y - 4, 5, C.dim, "left");
    text("SCENE B", VW - 14, MINI.y - 4, 5, C.dim, "right");
    for (var s = 0; s < SCENES; s++) {
        var col = s % 8, row = Math.floor(s / 8);
        key("pickA", 14 + col * MINI.pitch, MINI.y + row * (MINI.h + 4), MINI.w, MINI.h, String(s + 1),
            s === state.sceneA, 6, s);
        key("pickB", VW - 14 - 8 * MINI.pitch + 3 + col * MINI.pitch, MINI.y + row * (MINI.h + 4), MINI.w, MINI.h,
            String(s + 1), s === state.sceneB, 6, s);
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
