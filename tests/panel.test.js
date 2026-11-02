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
