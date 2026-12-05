'use strict';
// audiorouting.js: the shared 20-channel map, its fixed pairs, and the clash rule between claims.
const test = require('node:test');
const assert = require('node:assert/strict');
const r = require('../device/js/audiorouting.js');

test('ten sources, each a fixed odd-even pair, covering channels 1-20 once', () => {
    const channels = r.OT_AUDIO.sources.flatMap((s) => r.audioChannels(s.key, 'stereo'));
    assert.deepEqual(channels, Array.from({length: 20}, (_, i) => i + 1));
    assert.deepEqual(r.OT_AUDIO.sources.map((s) => s.label), ['T1', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'T8', 'MAIN', 'CUE']);
    r.OT_AUDIO.sources.forEach((s) => assert.ok(r.isValidPair(...r.audioChannels(s.key, 'stereo')), s.key));
});

test('only the ten predefined pairs are valid; 2-3, 4-5, 8-9 and reversed pairs are not', () => {
    for (let a = 1; a <= 19; a += 2) assert.ok(r.isValidPair(a, a + 1));
    [[2, 3], [4, 5], [8, 9], [2, 1], [1, 3], [19, 21], [0, 1], [20, 21]].forEach(([a, b]) =>
        assert.equal(r.isValidPair(a, b), false, `${a}-${b}`));
});

test('mono L / mono R pick one channel of the pair; unknown keys give nothing', () => {
    assert.deepEqual(r.audioChannels('t1', 'left'), [1]);
    assert.deepEqual(r.audioChannels('t1', 'right'), [2]);
    assert.deepEqual(r.audioChannels('main', 'stereo'), [17, 18]);
    assert.deepEqual(r.audioChannels('cue', 'right'), [20]);
    assert.deepEqual(r.audioChannels('t9', 'stereo'), []);
    assert.deepEqual(r.audioChannels('t1', 'both'), []);
});

test('each source offers exactly stereo, mono L, mono R, labelled like Octatrack.app', () => {
    assert.deepEqual(r.audioOptions('t1').map((o) => o.label), ['T1 · 1-2', 'T1 L · 1', 'T1 R · 2']);
    assert.deepEqual(r.audioOptions('cue').map((o) => o.channels), [[19, 20], [19], [20]]);
});

test("Live's input names: the OT alone, or after a 20-input interface in an aggregate", () => {
    assert.equal(r.liveInputName([1, 2], 0), '1/2');
    assert.equal(r.liveInputName([17, 18], 20), '37/38');
    assert.equal(r.liveInputName([2], 20), '22');
    assert.equal(r.liveInputName([], 0), '');
});

test('a clash is any shared channel: stereo T1 vs mono T1 L clashes, T1 vs T2 does not', () => {
    const mine = {id: 'a', channels: [1, 2]};
    const others = [{id: 'b', channels: [1]}, {id: 'c', channels: [3, 4]}, {id: 'a', channels: [1, 2]}];
    assert.deepEqual(r.audioClashes(mine, others).map((o) => o.id), ['b']);
    assert.deepEqual(r.audioClashes({id: 'x', channels: [2]}, [{id: 'y', channels: [1]}]), []);
});
