'use strict';
// The two jsui faces (device/otpanel.js, device/otxfpanel.js) against the Max stubs: what each click asks for.
const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('path');
const { load } = require('./support/max_stubs');
const m = require('../device/js/model.js');

const PANEL = path.join(__dirname, '..', 'device', 'otpanel.js');
const XF_PANEL = path.join(__dirname, '..', 'device', 'otxfpanel.js');

function bridge() {
    const d = load(PANEL, {width: 1500, height: 169});
    d.ctx.bang();
    d.paint();
    d.out.length = 0;
    return d;
}
const sent = (d) => d.out.map((o) => o.slice(1));
const find = (d, id, arg) => d.ctx.hits.find((h) => h.id === id && (arg === undefined || h.arg === arg));
const at = (d, h) => [(h.x + h.w / 2) * d.ctx.geom.scale + d.ctx.geom.ox, (h.y + h.h / 2) * d.ctx.geom.scale + d.ctx.geom.oy];
const click = (d, id, arg, mods = {}) => {
    const [x, y] = at(d, find(d, id, arg));
    d.ctx.onclick(x, y, 1, mods.cmd ? 1 : 0, mods.shift ? 1 : 0, 0, mods.option ? 1 : 0, 0);
};

test('the face paints with every value, also at 1.5x', () => {
    const d = bridge();
    d.msg('vals', ...Array.from({length: m.PARAM_COUNT}, (_, i) => i % (m.paramMax(i) + 1)));
    assert.ok(d.paint().out.length > 200);
    const big = load(PANEL, {width: 2250, height: 254});
    big.ctx.bang();
    assert.ok(big.paint().out.length > 200);
});

test('track keys select (Option = mute, Cmd = cue); page keys pick the page the knobs edit', () => {
    const d = bridge();
    click(d, 'trk', 5);
    assert.deepEqual(sent(d).pop(), ['track', 5]);
    click(d, 'trk', 2, {option: true});
    assert.deepEqual(sent(d).pop(), ['ui', m.trackParam(2, 49), 1]);
    click(d, 'trk', 2, {cmd: true});
    assert.deepEqual(sent(d).pop(), ['ui', m.trackParam(2, 51), 1]);
    click(d, 'page', 3);
    assert.deepEqual(sent(d).pop(), ['page', 3]);
    d.paint();
    const knobs = d.ctx.hits.filter((h) => h.id === 'knob').map((h) => h.arg);
    assert.equal(knobs.filter((i) => i === m.knobParam(5, 3, 0)).length, 2,
        'knob A of T6 FX1 is both on the LCD and among the data-entry knobs');
    assert.ok(knobs.includes(m.trackParam(5, 46)), 'LEVEL follows the selected track');
});

test('knob drag and wheel go through the parameter (ui <index> <value>)', () => {
    const d = bridge();
    const h = find(d, 'knob', m.trackParam(0, 46));
    const [x, y] = at(d, h);
    d.ctx.onclick(x, y, 1, 0, 0, 0, 0, 0);
    d.ctx.ondrag(x, y - 20, 1);
    assert.deepEqual(sent(d).pop(), ['ui', m.trackParam(0, 46), 10]);
    d.ctx.onwheel(x, y, 0, 1, 0, 1, 0, 0, 0);
    assert.deepEqual(sent(d).pop(), ['ui', m.trackParam(0, 46), 20], 'Shift+wheel = 10');
});

test('crossfader: drag sets CC 48 by position; A / B then a trig key picks the scene', () => {
    const d = bridge();
    const fader = find(d, 'xfader');
    const a = fader.arg;
    const toX = (frac) => (a.x + a.w * frac) * d.ctx.geom.scale + d.ctx.geom.ox;
    const y = at(d, fader)[1];
    d.ctx.onclick(toX(1), y, 1, 0, 0, 0, 0, 0);
    assert.deepEqual(sent(d).pop(), ['ui', m.IDX_XFADE, 127]);
    d.ctx.ondrag(toX(0.5), y, 1);
    assert.deepEqual(sent(d).pop(), ['ui', m.IDX_XFADE, 64]);
    click(d, 'sceneB');
    assert.equal(d.ctx.state.mode, 'sceneB');
    d.paint();
    click(d, 'trig', 6);
    assert.deepEqual(sent(d).pop(), ['ui', m.IDX_SCENE_B, 6]);
    assert.equal(d.ctx.state.mode, '');
});

test('trig keys toggle mute / cue; BANK and PTN pick by key; YES/NO/DUMP; SYNC keys; settings', () => {
    const d = bridge();
    click(d, 'trig', 1);
    assert.deepEqual(sent(d).pop(), ['ui', m.trackParam(1, 49), 1]);
    click(d, 'trig', 9);
    assert.deepEqual(sent(d).pop(), ['ui', m.trackParam(1, 51), 1]);
    click(d, 'bank');
    d.paint();
    click(d, 'trig', 15);
    assert.deepEqual(sent(d).pop(), ['ui', m.IDX_BANK, 15]);
    click(d, 'yes', undefined, {shift: true});
    assert.deepEqual(sent(d).pop(), ['act', 'armall']);
    click(d, 'no', undefined, {option: true});
    assert.deepEqual(sent(d).pop(), ['act', 'disarmrec']);
    click(d, 'dump');
    assert.deepEqual(sent(d).pop(), ['act', 'dump']);
    click(d, 'syncrun');
    assert.deepEqual(sent(d).pop(), ['syncrun', 1]);
    click(d, 'realign');
    assert.deepEqual(sent(d).pop(), ['realign']);
    click(d, 'chmode');
    assert.deepEqual(sent(d).pop(), ['chmode', 1]);
    const [x, y] = at(d, find(d, 'auto'));
    d.ctx.onwheel(x, y, 0, 1, 0, 0, 0, 0, 0);
    assert.deepEqual(sent(d).pop(), ['auto', 11]);
    const [bx, by] = at(d, find(d, 'bpm'));
    d.ctx.onwheel(bx, by, 0, -1, 0, 0, 0, 0, 0);
    assert.deepEqual(sent(d).pop(), ['bpm', 119]);
});

test('transport keys drive Live; REC toggles arrangement record', () => {
    const d = bridge();
    click(d, 'play');
    click(d, 'rec');
    assert.deepEqual(d.live.calls, ['start_playing', 'set record_mode 1']);
});

test('OT Crossfader: fader, A/B snap, scene keys; shows what the Bridge sends back', () => {
    const d = load(XF_PANEL, {width: 540, height: 169});
    d.paint();
    const fader = find(d, 'fader');
    const y = at(d, fader)[1];
    d.ctx.onclick((96 + 348 * 0.25) * d.ctx.geom.scale + d.ctx.geom.ox, y, 1);
    assert.deepEqual(sent(d).pop(), ['xf', 32]);
    click(d, 'sceneB');
    assert.deepEqual(sent(d).pop(), ['xf', 127]);
    click(d, 'pickA', 11);
    assert.deepEqual(sent(d).pop(), ['sceneA', 11]);
    d.msg('val', m.IDX_SCENE_B, 4);
    d.msg('link');
    assert.equal(d.ctx.state.sceneB, 4);
    assert.ok(d.paint().out.length > 50);
});

test('unit 0 greys the Bridge face with NOT CONNECTED; every control still answers; unit 1 clears it', () => {
    const d = bridge();
    const hitsBefore = d.ctx.hits.length;
    assert.ok(!d.paint().texts.includes('NOT CONNECTED'), 'connected until told otherwise');
    d.msg('unit', 0);
    assert.ok(d.paint().texts.includes('NOT CONNECTED'));
    assert.equal(d.ctx.hits.length, hitsBefore, 'the veil adds no hit areas');
    click(d, 'trk', 5);
    assert.deepEqual(sent(d).pop(), ['track', 5]);
    d.msg('unit', 1);
    assert.ok(!d.paint().texts.includes('NOT CONNECTED'));
});

test('OT Crossfader greys only while the Bridge reports the unit missing', () => {
    const d = load(XF_PANEL, {width: 540, height: 169});
    assert.ok(!d.paint().texts.includes('NOT CONNECTED'), 'no Bridge: nothing to say about the unit');
    d.msg('unit', 0);
    assert.ok(d.paint().texts.includes('NOT CONNECTED'));
    assert.ok(d.g.texts.includes('LINKED TO OCTATRACK BRIDGE'), 'the report is also a heartbeat from the Bridge');
    click(d, 'pickB', 3);
    assert.deepEqual(sent(d).pop(), ['sceneB', 3]);
    d.msg('unit', 1);
    assert.ok(!d.paint().texts.includes('NOT CONNECTED'));
});

test('OT Crossfader LINK lamp goes dark when the Bridge stops answering (a repaint is scheduled for the timeout)', () => {
    const d = load(XF_PANEL, {width: 540, height: 169});
    d.msg('link');
    assert.ok(d.paint().texts.includes('LINKED TO OCTATRACK BRIDGE'));
    const expiry = d.tasks.find((t) => t.scheduled);
    assert.ok(expiry, 'a one-shot repaint is scheduled');
    d.ctx.state.linkAt -= 60000;                        // time passes with no answer
    const before = d.g.redraws || 0;
    expiry.fn.call(expiry.self);
    assert.equal(d.g.redraws, before + 1);
    assert.ok(d.paint().texts.includes('NEEDS AN OCTATRACK BRIDGE IN THE SET'));
});

test('no text under the 8.5 px floor, in WIDE, COMPACT and every trig layer', () => {
    const d = bridge();
    for (const compact of [0, 1]) {
        d.msg('param', 'compact', compact);
        for (let layer = 0; layer < m.TRIG_LAYERS.length; layer++) {
            d.msg('param', 'layer', layer);
            const g = d.paint();
            assert.ok(Math.min(...g.sizes) >= 8.5, `compact ${compact} layer ${layer}: ${Math.min(...g.sizes)}`);
        }
    }
    d.msg('unit', 0);
    assert.ok(Math.min(...d.paint().sizes) >= 8.5);
    const xf = load(XF_PANEL, {width: 540, height: 169});
    xf.msg('unit', 0);
    assert.ok(Math.min(...xf.paint().sizes) >= 8.5);
});

test('repaints on change only: no frame timer, the shell is cached, hit areas kept until the layout changes', () => {
    const d = bridge();
    assert.ok(!d.tasks.some((t) => t.repeating), 'no repeating Task');
    assert.equal(d.offscreen.length, 1, 'shell drawn once offscreen');
    d.paint();
    assert.equal(d.offscreen.length, 1, 'and reused');
    const hits = d.ctx.hits;
    d.msg('val', m.IDX_XFADE, 99);
    d.paint();
    assert.equal(d.ctx.hits, hits, 'a value change keeps the hit areas');
    const before = d.g.redraws || 0;
    d.msg('val', m.IDX_XFADE, 99);
    assert.equal(d.g.redraws || 0, before, 'an unchanged value does not repaint');
    d.msg('rx');
    assert.ok(d.tasks.some((t) => t.scheduled), 'a MIDI flash schedules one repaint for when it is over');
    d.msg('param', 'track', 4);
    d.paint();
    assert.notEqual(d.ctx.hits, hits, 'a track change rebuilds them (the knobs now edit T5)');
});

test('bar.beat repaints only when the beat changes', () => {
    const d = bridge();
    const before = d.g.redraws || 0;
    d.live.notify('current_song_time', 4.1);
    d.live.notify('current_song_time', 4.2);
    assert.equal(d.g.redraws, before + 1);
    assert.ok(d.paint().texts.includes('2.1'));
});

test('SOLO (Shift-click a track key), trig layers, PLAY/REC notes, COMPACT and PERF settings', () => {
    const d = bridge();
    click(d, 'trk', 3, {shift: true});
    assert.deepEqual(sent(d).pop(), ['ui', m.trackParam(3, 50), 1]);
    click(d, 'layer', 2);
    assert.deepEqual(sent(d).pop(), ['layer', 2]);
    click(d, 'trig', 9);
    assert.deepEqual(sent(d).pop(), ['ui', m.midiTrackParam(1, true), 1]);
    click(d, 'layer', 3);
    click(d, 'trig', 0);
    assert.deepEqual(sent(d).pop(), ['note', 24]);
    click(d, 'layer', 4);
    click(d, 'trig', 13);
    assert.deepEqual(sent(d).pop(), ['note', 34]);
    click(d, 'page', 5);
    d.paint();
    const knobs = d.ctx.hits.filter((h) => h.id === 'knob').map((h) => h.arg);
    assert.ok(knobs.includes(m.trackParam(0, 57)) && knobs.includes(m.trackParam(0, 58)), 'PU page: pickup levels');
    click(d, 'perfwin');
    assert.deepEqual(sent(d).pop(), ['perfwin', 1]);
    click(d, 'compact');
    assert.deepEqual(sent(d).pop(), ['compact', 1]);
    d.paint();
    assert.ok(d.ctx.hits.every((h) => h.x + h.w <= 900), 'COMPACT: everything within 900 px');
    assert.ok(!find(d, 'xfader') && !find(d, 'ptn'), 'no big crossfader or left block');
});

test('assumed vs confirmed: a mute the unit has not sent back is drawn hollow', () => {
    const d = bridge();
    d.msg('val', m.trackParam(0, 49), 1);
    const hollow = d.paint().out.filter((o) => /stroke="rgba\(255,61,51/.test(o)).length;
    d.msg('heard', m.trackParam(0, 49), 1);
    const solid = d.paint().out.filter((o) => /stroke="rgba\(255,61,51/.test(o)).length;
    assert.ok(hollow > solid, `${hollow} red outlines while assumed, ${solid} once heard`);
});

const PERF = path.join(__dirname, '..', 'device', 'otperf.js');

test('PERF window: big readouts at no less than the floor; fader drag and mute tiles go through the parameters', () => {
    const d = load(PERF, {width: 720, height: 260});
    d.ctx.bang();
    const v = new Array(m.PARAM_COUNT).fill(0);
    v[m.IDX_BANK] = 1; v[m.IDX_PATTERN] = 2; v[m.IDX_SCENE_B] = 9;
    d.msg('vals', ...v);
    d.msg('bpm', 128);
    ['chans', 'syncstatus', 'rx', 'tx'].forEach((n) => d.msg(n, 1));    // the panel's other messages are ignored
    d.msg('param', 'syncrun', 1);
    d.live.notify('is_playing', 1);
    let g = d.paint();
    for (const s of ['B03', '128.0', '10', 'RUNNING']) assert.ok(g.texts.includes(s), s);
    assert.ok(Math.min(...g.sizes) >= 8.5);
    click(d, 'mute', m.trackParam(2, 49));
    assert.deepEqual(sent(d).pop(), ['ui', m.trackParam(2, 49), 1]);
    const f = find(d, 'xfader');
    d.ctx.onclick((f.x + f.w - 12) * d.ctx.geom.scale + d.ctx.geom.ox, at(d, f)[1], 1);
    assert.deepEqual(sent(d).pop(), ['ui', m.IDX_XFADE, 127]);
    d.msg('unit', 0);
    g = d.paint();
    assert.ok(g.texts.includes('NOT CONNECTED') && g.texts.includes('NO UNIT'));
});
