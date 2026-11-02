// render_preview.js — draws both device faces to build/preview-*.png (SVG -> Quick Look -> sips) so the layout can be
// checked without Max. Usage: node scripts/render_preview.js
"use strict";
const fs = require("fs");
const path = require("path");
const {execFileSync} = require("child_process");
const {load} = require("../tests/support/max_stubs");
const m = require("../device/js/model.js");

const ROOT = path.dirname(__dirname);
const OUT = path.join(ROOT, "build");
const ZOOM = 1.5;
fs.mkdirSync(OUT, {recursive: true});

function shot(name, file, w, h, setup) {
    const dev = load(path.join(ROOT, "device", file), {width: w, height: h});
    dev.g.canvas = [w, w];
    if (dev.ctx.bang) dev.ctx.bang();
    setup(dev);
    const svg = path.join(OUT, `preview-${name}.svg`);
    fs.writeFileSync(svg, dev.paint().svg());
    try {
        execFileSync("qlmanage", ["-t", "-s", String(Math.round(w * ZOOM)), "-o", OUT, svg], {stdio: "ignore"});
        execFileSync("sips", ["-c", String(Math.round((h + 3) * ZOOM)), String(Math.round(w * ZOOM)), `${svg}.png`,
            "--out", path.join(OUT, `preview-${name}.png`)], {stdio: "ignore"});
        fs.unlinkSync(`${svg}.png`);
    } catch (e) {
        // Quick Look unavailable: the SVG is still written
    }
    console.log(path.join(OUT, `preview-${name}.png`));
}

function demoValues() {
    const v = new Array(m.PARAM_COUNT).fill(0);
    for (let t = 0; t < 8; t++) {
        v[m.trackParam(t, 46)] = 108 - t * 9;
        for (let k = 0; k < 30; k++) v[t * m.PER_TRACK + k] = (k * 23 + t * 11) % 128;
    }
    v[m.trackParam(2, 49)] = 1;
    v[m.trackParam(5, 51)] = 1;
    v[m.IDX_XFADE] = 42;
    v[m.IDX_SCENE_A] = 2;
    v[m.IDX_SCENE_B] = 9;
    v[m.IDX_BANK] = 0;
    v[m.IDX_PATTERN] = 4;
    return v;
}

shot("bridge", "otpanel.js", 1500, 169, (d) => {
    d.msg("vals", ...demoValues());
    d.msg("param", "track", 2);
    d.msg("syncstatus", "SYNC BPM on: the BPM box sets Live's tempo");
    d.live.notify("is_playing", 1);
});
shot("bridge-scene-pick", "otpanel.js", 1500, 169, (d) => {
    d.msg("vals", ...demoValues());
    d.msg("param", "page", 1);
    d.ctx.state.mode = "sceneB";
    d.msg("chans", 1, 1, 10, 9);
});
shot("crossfader", "otxfpanel.js", 540, 169, (d) => {
    d.msg("val", m.IDX_XFADE, 90);
    d.msg("val", m.IDX_SCENE_A, 2);
    d.msg("val", m.IDX_SCENE_B, 9);
    d.msg("link");
});
shot("bridge-offline", "otpanel.js", 1500, 169, (d) => {
    d.msg("vals", ...demoValues());
    d.msg("param", "track", 2);
    d.msg("unit", 0);
});
shot("crossfader-offline", "otxfpanel.js", 540, 169, (d) => {
    d.msg("val", m.IDX_XFADE, 90);
    d.msg("val", m.IDX_SCENE_A, 2);
    d.msg("val", m.IDX_SCENE_B, 9);
    d.msg("unit", 0);
});
shot("bridge-compact", "otpanel.js", 1500, 169, (d) => {
    d.msg("vals", ...demoValues());
    d.msg("param", "compact", 1);
    d.msg("param", "page", 5);
    d.msg("param", "layer", 4);
    d.msg("param", "syncrun", 1);
    d.live.notify("is_playing", 1);
});
shot("bridge-midi-layer", "otpanel.js", 1500, 169, (d) => {
    const v = demoValues();
    v[m.midiTrackParam(1, false)] = 1;
    v[m.midiTrackParam(4, true)] = 1;
    d.msg("vals", ...v);
    d.msg("param", "layer", 2);
    d.msg("resync", 1);
});
shot("perf-window", "otperf.js", 720, 260, (d) => {
    const v = demoValues();
    v[m.trackParam(0, 49)] = 1;
    d.msg("vals", ...v);
    d.msg("heard", m.trackParam(0, 49), 1);
    d.msg("bpm", 128);
    d.msg("param", "syncrun", 1);
    d.live.notify("is_playing", 1);
    d.live.notify("current_song_time", 37.2);
});
