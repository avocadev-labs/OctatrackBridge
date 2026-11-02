// panel.js — the Octatrack MKII face (jsui, mgraphics, ES5). build_bridge.py joins model.js + perfstyle.js + draw.js
// + panel.js + offline.js -> otpanel.js.
// Laid out after the unit (elektron.se top view): track keys T1-T4 | LCD | T5-T8, page keys under the LCD, LEVEL and
// data-entry knobs A-F, the crossfader between the SCENE A and SCENE B keys, 16 trig keys, and the SYNC strip at the
// right edge (BPM, bar.beat, unit state, SYNC keys, transport, trig-key layers). COMPACT (900 px) keeps the LCD, the
// knobs, the trig keys and the SYNC strip.
// The panel holds no state of its own: it draws the parameter values core.js mirrors to it and asks for changes.
// It repaints only when something it shows changes (no frame timer); the shell and fixed captions are a cached 2x
// image, and the hit areas are rebuilt only on resize, layout or selection changes.
// in:  vals <317 values> | val <i> <v> | heard <i> <v> | param <name> <v> | chans <auto?> <first> <auto> <pc>
//      | bpm <v> | syncstatus <text…> | resync <1|0> | rx | tx | unit <1|0> (0 greys the face)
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

/** A data-entry knob; value 0..127 sweeps 300°. param < 0 = no knob on this page: an unlit cap, no hit area. */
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
    text(sub || "—", cx, cy + r + 19, 6.5, C.dim, "center", null, L.knobs.pitch - 4);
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
        text("A ◄", sx, xf.y + xf.keyH + 13, 6.5, C.dim, "left");
        text("► B", sx + sw, xf.y + xf.keyH + 13, 6.5, C.dim, "right");
        text("click A / B, then a trig key picks the scene  ·  CC 48 / 55 / 56", xf.x + xf.w / 2, xf.y + xf.keyH + 28,
            6.5, C.faint, "center", null, xf.w);
    }
}

// ================================================================== the face

function drawLeft(t) {
    var x = 12, ch = state.chans;
    if (state.unit) text("BRIDGE · OCTABAM1 / OS 1.40C", x, 38, 6.5, C.dim, "left", null, 164);  // else: NOT CONNECTED
    squareKey("chmode", x, 57, 58, 18, ch.auto ? "AUTO ONLY" : "T1-8 = CH", ch.auto ? 1 : 0.4, C.amber, t, undefined,
        6.5);
    numberBox("first", x + 62, 57, 32, ch.auto ? "—" : ch.first + "-" + (ch.first + 7));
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
    text(state.syncText || "SYNC RUN sends Start/Stop · RESYNC restarts on the bar", x, 86, 6.5, C.dim, "left", null,
        L.side.w);
    // transport: the unit's REC / PLAY / STOP keys driving Live (REC = arrangement record, records automation)
    squareKey("rec", x, 93, 36, 26, "●", state.recording ? 1 : 0, C.red, t, undefined, 10);
    squareKey("play", x + 40, 93, 36, 26, "▶", state.playing ? 1 : 0, C.green, t, undefined, 10);
    squareKey("stop", x + 80, 93, 36, 26, "■", 0, C.legend, t, undefined, 9);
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
