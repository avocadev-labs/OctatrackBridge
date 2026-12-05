'use strict';
// otinstrument.js (audiorouting + connection + instrument): MIDI CH move, status, set-wide claims, Live routing.
const test = require('node:test');
const assert = require('node:assert/strict');
const path = require('path');
const {load} = require('./support/max_stubs.js');

const SCRIPT = path.join(__dirname, '..', 'device', 'otinstrument.js');
const PORT = 'Elektron Octatrack DPS-1';

/** A fake Live: this device is id 1 on a track named name, followed by the devices given as [id, class_name, io]. */
function fakeLive(ctx, name, chain) {
    const sets = [];
    function LiveAPI(cb, p) { this.path = p === undefined ? cb : p; this.unquotedpath = this.path; }
    LiveAPI.prototype.get = function (prop) {
        if (this.path === 'this_device canonical_parent') {
            return prop === 'name' ? [name] : ['id', 1].concat(...chain.map((d) => ['id', d[0]]));
        }
        const dev = chain.find((d) => this.path === `id ${d[0]}`);
        if (dev && prop === 'class_name') return [dev[1]];
        const io = chain.find((d) => this.path === `id ${d[0]} audio_inputs 0`);
        if (io && io[2]) return [JSON.stringify({available_routing_channels: io[2]})];
        throw new Error('no such property');
    };
    LiveAPI.prototype.set = function (prop, value) { sets.push([this.path, prop, value]); };
    Object.defineProperty(LiveAPI.prototype, 'id', {get() { return this.path === 'this_device' ? 1 : 0; }});
    ctx.LiveAPI = LiveAPI;
    return sets;
}

function started(opts) {
    const d = load(SCRIPT);
    const sets = fakeLive(d.ctx, (opts && opts.track) || '1-OT T1', (opts && opts.chain) || []);
    d.msg('init');
    d.msg('portscan'); d.msg('port', PORT); d.msg('portsdone');
    return Object.assign(d, {sets, status: () => d.out.filter((o) => o[0] === 1).map((o) => o[2]).pop(),
        bus: () => d.out.filter((o) => o[0] === 2)});
}

test('channel-voice MIDI moves to MIDI CH; data, clock and SysEx bytes pass untouched', () => {
    const d = load(SCRIPT);
    d.msg('channel', 10);
    d.ctx.inlet = 1;
    [0x90, 60, 100, 0xB3, 49, 127, 0xF8, 0xF0, 0x7F, 0xF7].forEach((b) => d.ctx.msg_int(b));
    assert.deepEqual(d.out.map((o) => o[1]), [0x99, 60, 100, 0xB9, 49, 127, 0xF8, 0xF0, 0x7F, 0xF7]);
});

test('nothing is claimed or routed before Live has loaded the device (init)', () => {
    const d = load(SCRIPT);
    d.msg('source', 2); d.msg('mode', 1); d.msg('offset', 20);
    assert.equal(d.out.length, 0);
});

test('init asks who is there, then claims; status names the Live input to pick', () => {
    const d = started();
    assert.deepEqual(d.bus()[0], [2, 'who']);
    assert.deepEqual(d.bus()[1], [2, 'claim', d.ctx.me.id, d.ctx.me.since, 't1', 'stereo', '1-OT T1']);
    d.msg('offset', 20);
    assert.match(d.status(), /^OT 1-2 = Live in 21\/22 .*by hand$/);
    d.msg('source', 8); d.msg('mode', 2);
    assert.match(d.status(), /^OT 18 = Live in 38 /);
});

test('without the unit the status says so; the port appearing restores it', () => {
    const d = started();
    d.msg('portscan'); d.msg('port', 'USB MIDI Device'); d.msg('portsdone');
    assert.equal(d.status(), 'OCTATRACK NOT CONNECTED');
    d.msg('portscan'); d.msg('port', PORT); d.msg('portsdone');
    assert.match(d.status(), /^OT 1-2/);
});

test('an older claim on a shared channel wins: the newer instance reports CLASH and does not route', () => {
    const io = [{display_name: '1/2', identifier: 7}];
    const d = started({chain: [[2, 'ProxyInstrumentDevice', io]]});
    d.sets.length = 0;
    d.msg('claim', 'other', d.ctx.me.since - 1, 't1', 'left', '2-OT', 'Main');
    assert.equal(d.status(), 'CLASH: OT 1-2 = Live in 1/2 already on 2-OT Main');
    assert.equal(d.sets.length, 0);
    d.msg('claim', 'newer', d.ctx.me.since + 1, 't1', 'right', 'X');
    assert.equal(d.status(), 'CLASH: OT 1-2 = Live in 1/2 already on 2-OT Main', 'a newer claim never displaces me');
    d.msg('bye', 'other');
    assert.match(d.status(), /SET$/);
});

test('a claim not heard for CLAIM_TTL_MS expires (a deleted instance stops clashing)', () => {
    const d = started();
    d.msg('claim', 'gone', 0, 't1', 'stereo', 'Old');
    assert.match(d.status(), /^CLASH/);
    d.ctx.claims.gone.seenAt -= d.ctx.CLAIM_TTL_MS + 1;
    d.msg('portscan'); d.msg('port', PORT); d.msg('portsdone');
    assert.match(d.status(), /^OT 1-2/);
});

test('a repeated heartbeat claim does not re-route; my own echo is ignored', () => {
    const io = [{display_name: '1/2', identifier: 7}];
    const d = started({chain: [[2, 'ProxyInstrumentDevice', io]]});
    d.msg('claim', 'peer', 5, 't2', 'stereo', 'T2');
    const n = d.sets.length;
    d.msg('claim', 'peer', 5, 't2', 'stereo', 'T2');
    d.msg('claim', d.ctx.me.id, 0, 't1', 'stereo', 'me');
    assert.equal(d.sets.length, n);
    assert.match(d.status(), /SET$/);
});

test('Live routing: the next External Instrument gets the matching input; other devices are skipped', () => {
    const io = [{display_name: '1', identifier: 3}, {display_name: '1/2', identifier: 7}];
    const d = started({chain: [[5, 'MidiArpeggiator'], [2, 'ProxyInstrumentDevice', io]]});
    assert.deepEqual(d.sets.pop(), ['id 2 audio_inputs 0', 'routing_channel', JSON.stringify(io[1])]);
    assert.match(d.status(), /✓ SET$/);
});

test('Live routing refused (no DeviceIO, no External Instrument, no matching input): ask for it by hand', () => {
    [[[2, 'ProxyInstrumentDevice']], [], [[2, 'ProxyInstrumentDevice', [{display_name: '3/4', identifier: 1}]]]]
        .forEach((chain) => {
            const d = started({chain});
            assert.equal(d.sets.length, 0);
            assert.match(d.status(), /by hand$/);
        });
});
