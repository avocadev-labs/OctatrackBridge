// xfpanel.js — the OT Crossfader device's face (jsui, mgraphics, ES5). build_crossfader.py joins model.js +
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
