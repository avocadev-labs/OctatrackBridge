// perf.js — the Octatrack Bridge's floating PERF window (jsui, mgraphics, ES5). build_bridge.py joins model.js +
// perfstyle.js + draw.js + perf.js + offline.js -> otperf.js, in a subpatcher the PERF key opens (pcontrol) as a
// floating window. Big readouts to play from across the room: the crossfader with scenes A/B, the pattern, BPM,
// bar.beat, the unit-state word, and the eight track mutes (click to toggle, drag the fader).
// It gets the same messages as the panel (the builder copies every line into the panel to here) and ignores the
// ones it does not show. It repaints on change only and draws nothing while its window is closed.
// in:  vals | val | heard | param | bpm | resync | unit | bang (live.thisdevice) | chans, syncstatus, rx, tx (ignored)
// out: ui <i> <v> (crossfader, mutes: routed like the panel's)
mgraphics.init();
mgraphics.relative_coords = 0;
mgraphics.autofill = 0;
inlets = 1;
outlets = 1;

var PW = 720, PH = 260;
var XF = {x: 96, w: 280, y: 112};

var C = {
    bg: [0.05, 0.05, 0.055, 1], panel: [0.03, 0.03, 0.035, 1], text: [0.94, 0.95, 0.96, 1],
    dim: [0.52, 0.52, 0.54, 1], faint: [0.30, 0.30, 0.32, 1], tile: [0.14, 0.14, 0.15, 1]
};

var state = {values: [], heard: {}, bpm: 120, syncrun: 0, resync: 0, unit: 1, playing: 0, barBeat: "1.1", sig: [4, 4]};
for (var v0 = 0; v0 < PARAM_COUNT; v0++) state.values.push(0);
var hits = [];
var geom = {scale: 1, ox: 0, oy: 0};
var drag = false;
var song = null;

function clamp(v, lo, hi) { return v < lo ? lo : v > hi ? hi : v; }

// ================================================================== inputs (the panel's, see panel.js)

function bang() {
    if (song) return;
    var props = ["is_playing", "current_song_time", "signature_numerator", "signature_denominator"];
    for (var k = 0; k < props.length; k++) {
        var api = new LiveAPI(onSong, "live_set");
        api.property = props[k];
        if (!song) song = api;
    }
}

function onSong(args) {
    var v = Number(args[1]);
    if (args[0] === "is_playing") state.playing = v;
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

function heard(i, v) { state.heard[i] = v; }
function param(name, v) { if (name === "syncrun") { state.syncrun = v; mgraphics.redraw(); } }
function bpm(v) { state.bpm = v; mgraphics.redraw(); }
function resync(v) { state.resync = v; mgraphics.redraw(); }
function unit(v) { if (state.unit !== v) { state.unit = v; mgraphics.redraw(); } }
function chans() {}
function syncstatus() {}
function rx() {}
function tx() {}

// ================================================================== drawing

function hit(id, x, y, w, h, arg) { hits.push({id: id, x: x, y: y, w: w, h: h, arg: arg}); }

function box(x, y, w, h) {
    setc(C.panel);
    roundRect(x, y, w, h, 6);
    G.fill();
}

function caption(str, x, y) { text(str, x, y, 7, C.dim, "left"); }

function drawCrossfader() {
    box(10, 52, 456, 112);
    caption("SCENE A", 22, 70);
    text(String(state.values[IDX_SCENE_A] + 1), 50, 128, 34, STYLE.red, "center", "Menlo Bold");
    caption("SCENE B", 398, 70);
    text(String(state.values[IDX_SCENE_B] + 1), 426, 128, 34, STYLE.red, "center", "Menlo Bold");
    setc([0, 0, 0, 1]);
    roundRect(XF.x - 2, XF.y - 4, XF.w + 4, 8, 4);
    G.fill();
    var v = state.values[IDX_XFADE], hx = XF.x + XF.w * v / 127;
    setc([0.86, 0.86, 0.87, 1]);
    roundRect(hx - 10, XF.y - 26, 20, 52, 5);
    G.fill();
    text(String(Math.round(v)), XF.x + XF.w / 2, XF.y + 46, 16, C.text, "center", "Menlo Bold");
    caption("CROSSFADER", XF.x + XF.w / 2 - 34, 70);
    hit("xfader", XF.x - 12, XF.y - 30, XF.w + 24, 60);
}

function drawMutes() {
    caption("TRACK MUTES", 12, 184);
    for (var t = 0; t < TRACKS; t++) {
        var i = trackParam(t, 49), x = 10 + t * 57.5, y = 190, muted = !!state.values[i];
        var hollow = muted && state.heard[i] !== state.values[i];
        setc(muted && !hollow ? mix(C.tile, STYLE.red, 0.75) : C.tile);
        roundRect(x, y, 52, 60, 6);
        G.fill();
        if (hollow) {
            setc(STYLE.red);
            G.set_line_width(2);
            roundRect(x + 1, y + 1, 50, 58, 5);
            G.stroke();
        }
        text("T" + (t + 1), x + 26, y + 30, 16, muted ? (hollow ? STYLE.red : [0.06, 0.06, 0.06, 1]) : C.text, "center");
        text(muted ? "MUTE" : "", x + 26, y + 48, 7, hollow ? STYLE.red : [0.06, 0.06, 0.06, 1], "center");
        hit("mute", x, y, 52, 60, i);
    }
}

function drawReadouts() {
    box(480, 52, 230, 70);
    caption("PATTERN", 492, 70);
    text(patternName(state.values[IDX_BANK], state.values[IDX_PATTERN]), 698, 112, 34, C.text, "right", "Menlo Bold");
    box(480, 130, 230, 70);
    caption("BPM", 492, 148);
    text(state.bpm.toFixed(1), 698, 190, 34, C.text, "right", "Menlo Bold");
    box(480, 208, 230, 42);
    caption("BAR", 492, 234);
    text(state.barBeat, 698, 240, 18, state.playing ? C.text : C.dim, "right", "Menlo Bold");
}

function paint() {
    var size = mgraphics.size;
    geom.scale = Math.min(size[0] / PW, size[1] / PH);
    geom.ox = (size[0] - PW * geom.scale) / 2;
    geom.oy = (size[1] - PH * geom.scale) / 2;
    hits = [];
    G = mgraphics;
    G.save();
    G.translate(geom.ox, geom.oy);
    G.scale(geom.scale, geom.scale);
    setc(C.bg);
    G.rectangle(0, 0, PW, PH);
    G.fill();
    text("OCTATRACK", 12, 30, 14, C.text, "left", "Arial");
    text("PERF", 112, 30, 14, C.dim, "left", "Arial");
    led(466, 26, 6, STYLE.red, state.playing ? 1 : 0);
    statePill(480, 12, 230, 30, transportWord({unit: state.unit, playing: state.playing, syncrun: state.syncrun,
        resync: state.resync}));
    drawCrossfader();
    drawMutes();
    drawReadouts();
    if (!state.unit) drawOffline(PW, PH, 200, 14);
    G.restore();
}

// ================================================================== input

function findHit(x, y) {
    var vx = (x - geom.ox) / geom.scale, vy = (y - geom.oy) / geom.scale;
    for (var i = hits.length - 1; i >= 0; i--) {
        var h = hits[i];
        if (vx >= h.x && vx <= h.x + h.w && vy >= h.y && vy <= h.y + h.h) return {hit: h, x: vx};
    }
    return null;
}

function faderTo(vx) {
    var v = Math.round(clamp((vx - XF.x) / XF.w, 0, 1) * 127);
    if (v === state.values[IDX_XFADE]) return;
    state.values[IDX_XFADE] = v;
    outlet(0, "ui", IDX_XFADE, v);
}

function onclick(x, y) {
    var f = findHit(x, y);
    drag = false;
    if (!f) return;
    if (f.hit.id === "xfader") { drag = true; faderTo(f.x); }
    else if (f.hit.id === "mute") outlet(0, "ui", f.hit.arg, state.values[f.hit.arg] ? 0 : 1);
    mgraphics.redraw();
}
onclick.local = 1;

function ondrag(x, y, button) {
    if (!drag) return;
    if (!button) { drag = false; return; }
    faderTo((x - geom.ox) / geom.scale);
    mgraphics.redraw();
}
ondrag.local = 1;

function onresize() { mgraphics.redraw(); }
onresize.local = 1;
