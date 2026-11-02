'use strict';
// core.js (as built: device/otcore.js) against the Max stubs: what reaches the unit, and what the unit changes.
const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('path');
const { load } = require('./support/max_stubs');
const m = require('../device/js/model.js');

const CORE = path.join(__dirname, '..', 'device', 'otcore.js');

function core() {
    const d = load(CORE);
    d.ctx.init();
    d.out.length = 0;
    return d;
}
const arm = (d) => d.tasks.filter((t) => t.scheduled).forEach((t) => t.fn.call(t.self));
const midi = (d) => d.out.filter((o) => o[0] === 0).map((o) => o[1]);
const toPanel = (d) => d.out.filter((o) => o[0] === 1).map((o) => o.slice(1));
const toLink = (d) => d.out.filter((o) => o[0] === 2).map((o) => o.slice(1));
const feed = (d, bytes) => bytes.forEach((b) => d.ctx.midiByte(b));

test('nothing is sent before arming (set recall), only mirrored to the panel', () => {
    const d = core();
    d.ctx.p(m.trackParam(0, 46), 100);
    d.ctx.p(m.IDX_XFADE, 64);
    assert.deepEqual(midi(d), []);
    assert.deepEqual(toPanel(d).filter((x) => x[0] === 'val'), [['val', 30, 100], ['val', 296, 64]]);
});

test('parameters -> CC on the track channel; toggles 127/0; globals on AUTO; bank/pattern as CC0 + PC', () => {
    const d = core();
    arm(d);
    d.ctx.p(m.trackParam(2, 22), 90);                   // T3 AMP A
    assert.deepEqual(midi(d), [0xB2, 22, 90]);
    d.out.length = 0;
    d.ctx.p(m.trackParam(7, 49), 1);                    // T8 mute
    assert.deepEqual(midi(d), [0xB7, 49, 127]);
    d.out.length = 0;
    d.ctx.p(m.IDX_XFADE, 127);
    assert.deepEqual(midi(d), [0xB9, 48, 127], 'crossfader on AUTO channel 10');
    assert.deepEqual(toLink(d), [['link', 296, 127]], 'and mirrored to the OT Crossfader device');
    d.out.length = 0;
    d.ctx.p(m.IDX_BANK, 9);
    d.ctx.p(m.IDX_PATTERN, 4);
    assert.deepEqual(midi(d).slice(-5), [0xB8, 0, 1, 0xC8, 20], 'bank J pattern 5 on PC channel 9');
    d.out.length = 0;
    d.ctx.chmode(1);
    d.ctx.p(m.trackParam(2, 22), 91);
    assert.deepEqual(midi(d), [0xB9, 22, 91], 'auto mode: track CCs go to the AUTO channel');
});

test("the unit's own knob moves set the parameter without echoing back; running status; PC follows", () => {
    const d = core();
    arm(d);
    feed(d, [0xB4, 46, 77]);                            // T5 LEVEL from the unit
    assert.equal(d.ctx.values[m.trackParam(4, 46)], 77);
    assert.deepEqual(midi(d), [], 'not sent back');
    feed(d, [47, 12]);                                  // running status: T5 CUE LVL
    assert.equal(d.ctx.values[m.trackParam(4, 47)], 12);
    feed(d, [0xB9, 55, 3]);
    assert.equal(d.ctx.values[m.IDX_SCENE_A], 3);
    feed(d, [0xB8, 0, 1, 0xC8, 17]);
    assert.deepEqual([d.ctx.values[m.IDX_BANK], d.ctx.values[m.IDX_PATTERN]], [9, 1], 'CC0=1 + PC 17 = bank J pattern 2');
    feed(d, [0xF8, 0xB0, 49, 64]);
    assert.equal(d.ctx.values[m.trackParam(0, 49)], 1, 'clock ignored; mute value 64 = muted');
    d.ctx.p(m.trackParam(4, 46), 80);
    assert.deepEqual(midi(d), [0xB4, 46, 80], 'a later Live change is sent as usual');
});

test('link from the OT Crossfader sets the parameter; RESYNC resends scenes + crossfader; actions', () => {
    const d = core();
    arm(d);
    d.ctx.link(m.IDX_XFADE, 40);
    assert.equal(d.ctx.values[m.IDX_XFADE], 40);
    assert.deepEqual(midi(d), [0xB9, 48, 40]);
    d.out.length = 0;
    d.ctx.send();
    assert.deepEqual(midi(d), [0xB9, 55, 0, 0xB9, 56, 0, 0xB9, 48, 40]);
    d.out.length = 0;
    d.ctx.sel(3);
    d.ctx.act('arm');
    d.ctx.act('disarmall');
    d.ctx.act('dump');
    assert.deepEqual(midi(d), [0xB3, 52, 127, 0xB3, 54, 0, 0xB3, 61, 0]);
});

test('port scan: the panel and the link hear "unit 1" while the Octatrack port is listed, "unit 0" when gone', () => {
    const d = core();
    const scan = (names) => {
        d.out.length = 0;
        d.ctx.portscan();
        names.forEach((n) => d.ctx.port(...n.split(' ')));
        d.ctx.portsdone();
    };
    scan(['USB MIDI Device', 'Elektron Octatrack DPS-1']);
    assert.deepEqual(toPanel(d), [['unit', 1]]);
    assert.deepEqual(toLink(d), [['unit', 1]]);
    scan(['USB MIDI Device', 'DOREMiDi']);
    assert.deepEqual([toPanel(d), toLink(d)], [[['unit', 0]], [['unit', 0]]]);
    feed(d, [0xB0, 46, 90]);                            // the unit turned a knob (DIN path)
    scan(['USB MIDI Device']);
    assert.deepEqual(toPanel(d).pop(), ['unit', 1], 'heard from the unit just now');
});

test("port scan: an empty Max list falls back to the track's Live routing names", () => {
    const d = core();
    d.ctx.LiveAPI.prototype.type = 'Track';
    d.live.available_input_routing_types = JSON.stringify({available_input_routing_types: [
        {display_name: 'All Ins'}, {display_name: 'Elektron Octatrack DPS-1'}]});
    d.ctx.portscan();
    d.ctx.portsdone();
    assert.deepEqual(toPanel(d), [['unit', 1]]);
    d.out.length = 0;
    d.live.available_input_routing_types = JSON.stringify({available_input_routing_types: [{display_name: 'All Ins'}]});
    d.ctx.portscan();
    d.ctx.portsdone();
    assert.deepEqual(toPanel(d), [['unit', 0]]);
});

test('Push banks: getcount on init; existing banks edited, missing created, extras deleted; bank 0 follows', () => {
    const d = load(CORE);
    d.ctx.init();
    const banks = () => d.out.filter((o) => o[0] === 3).map((o) => o.slice(1));
    assert.deepEqual(banks(), [['getcount']]);
    d.out.length = 0;
    d.ctx.sel(4);
    assert.deepEqual(banks(), [], 'nothing edited before live.banks answered');
    d.ctx.bankcount(11);
    const msgs = banks();
    assert.deepEqual(msgs.map((x) => x[0] + ' ' + x[1]),
        ['edit 0', 'edit 1', 'edit 2', 'edit 3', 'edit 4', 'edit 5', 'edit 6', 'edit 7', 'edit 8', 'delete 10', 'delete 9']);
    assert.equal(msgs[0][2], 'T5 SRC');
    d.out.length = 0;
    d.ctx.setpage(3);
    assert.deepEqual(banks(), [m.bankMessage('edit', 0, m.selectedBank(4, 3))]);
    const fresh = load(CORE);
    fresh.ctx.init();
    fresh.out.length = 0;
    fresh.ctx.bankcount(0);
    assert.ok(fresh.out.every((o) => o[1] === 'new'), 'a new device creates every bank');
});

test('PLAY / REC notes: note on + off on the right channel, only once armed; unit values are reported as heard', () => {
    const d = core();
    d.ctx.note(36);
    assert.deepEqual(midi(d), [], 'not armed yet');
    arm(d);
    d.ctx.sel(2);
    d.ctx.note(36);
    assert.deepEqual(midi(d), [0x92, 36, 127, 0x82, 36, 0], 'T3 channel in per-track mode');
    d.out.length = 0;
    d.ctx.note(69);
    assert.deepEqual(midi(d), [0x99, 69, 127, 0x89, 69, 0], 'track down: AUTO only');
    d.out.length = 0;
    feed(d, [0xB0, 48, 90]);
    assert.deepEqual(toPanel(d).find((x) => x[0] === 'heard'), ['heard', m.IDX_XFADE, 90]);
});
