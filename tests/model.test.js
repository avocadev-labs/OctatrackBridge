'use strict';
// model.js: the parameter layout, channel rules and Program Change maths every other part relies on.
const test = require('node:test');
const assert = require('node:assert/strict');
const m = require('../device/js/model.js');

test('317 parameters: 37 per track x 8, then 19 global CCs, then bank and pattern', () => {
    assert.equal(m.PER_TRACK, 37);
    assert.equal(m.PARAM_COUNT, 317);
    assert.deepEqual([m.IDX_XFADE, m.IDX_SCENE_A, m.IDX_SCENE_B, m.IDX_BANK, m.IDX_PATTERN], [296, 297, 298, 315, 316]);
    const names = Array.from({length: m.PARAM_COUNT}, (_, i) => m.paramName(i));
    assert.equal(new Set(names).size, names.length, 'every automation name is unique');
    assert.deepEqual([names[0], names[36], names[37 + 22 - 16], names[296], names[315]],
        ['T1 SRC A', 'T1 PU CD', 'T2 AMP A', 'XFADE', 'BANK']);
    assert.equal(names[299], 'MIDI 1 MUTE');
    assert.equal(names[314], 'MIDI 8 SOLO');
});

test('every CC parameter survives out and back in, per-track channels and auto channel', () => {
    const track = {mode: 'track', first: 1, auto: 10, pc: 9};
    const auto = {mode: 'auto', first: 1, auto: 10, pc: 9};
    for (let i = 0; i < m.IDX_BANK; i++) {
        const d = m.describeParam(i);
        assert.equal(m.paramForCC(m.paramChannel(i, track), d.cc, track, 0), i, `track mode ${m.paramName(i)}`);
        if (d.kind === 'global' || d.track === 3) {
            assert.equal(m.paramForCC(m.paramChannel(i, auto), d.cc, auto, 3), i, `auto mode ${m.paramName(i)}`);
        }
    }
    assert.equal(m.paramChannel(m.trackParam(4, 46), {mode: 'track', first: 3, auto: 10, pc: 9}), 7, 'T5 on first+4');
    assert.equal(m.paramForCC(5, 46, track, 0), m.trackParam(4, 46));
    assert.equal(m.paramForCC(12, 46, track, 0), -1, 'a channel outside T1-T8 and not AUTO is ignored');
});

test("the unit's crossfader / scene CCs are heard on any channel (it sends them on its lowest track channel)", () => {
    const track = {mode: 'track', first: 1, auto: 10, pc: 9};
    const auto = {mode: 'auto', first: 1, auto: 10, pc: 9};
    for (const chans of [track, auto]) {
        for (const ch of [1, 3, 10, 16]) {
            assert.equal(m.paramForCC(ch, 48, chans, 0), m.IDX_XFADE, `CC 48 on ch ${ch} (${chans.mode})`);
            assert.equal(m.paramForCC(ch, 55, chans, 0), m.IDX_SCENE_A);
            assert.equal(m.paramForCC(ch, 56, chans, 0), m.IDX_SCENE_B);
        }
    }
    assert.equal(m.paramForCC(1, 112, track, 0), -1, 'MIDI-track mute stays on AUTO only');
    assert.equal(m.paramForCC(10, 112, track, 0), m.GLOBAL_BASE + 3);
    assert.equal(m.paramChannel(m.IDX_XFADE, track), 10, 'still sent on AUTO');
});

test('values: toggles send 127/0, centred knobs read -64..+63, scenes/banks/patterns stop at 15', () => {
    const mute = m.trackParam(0, 49);
    assert.equal(m.isToggle(mute), true);
    assert.deepEqual([m.ccValue(mute, 1), m.ccValue(mute, 0)], [127, 0]);
    assert.equal(m.ccValue(m.trackParam(0, 16), 200), 127);
    assert.deepEqual([m.displayValue(16, 64), m.displayValue(16, 127), m.displayValue(17, 5)], ['0', '+63', '5']);
    assert.deepEqual([m.paramMax(m.IDX_SCENE_A), m.paramMax(m.IDX_BANK), m.paramMax(m.IDX_XFADE)], [15, 15, 127]);
});

test('Program Change: CC0 picks A-H / I-P, PC = bank-in-half * 16 + pattern, and back', () => {
    assert.deepEqual(m.programChange(0, 0), {msb: 0, program: 0});
    assert.deepEqual(m.programChange(9, 5), {msb: 1, program: 21});
    for (let b = 0; b < 16; b++) {
        for (let p = 0; p < 16; p++) {
            const pc = m.programChange(b, p);
            assert.deepEqual(m.fromProgramChange(pc.msb, pc.program), {bank: b, pattern: p});
        }
    }
    assert.equal(m.patternName(15, 15), 'P16');
});

test('trig keys: 1-8 mute, 9-16 cue; scene / pattern / bank modes pick by key', () => {
    assert.deepEqual(m.trigAction('', 2), {toggle: m.trackParam(2, 49)});
    assert.deepEqual(m.trigAction('', 10), {toggle: m.trackParam(2, 51)});
    assert.deepEqual(m.trigAction('sceneB', 4), {param: m.IDX_SCENE_B, value: 4});
    const values = new Array(m.PARAM_COUNT).fill(0);
    values[m.IDX_BANK] = 3;
    assert.equal(m.trigLit('bank', 3, values), true);
    values[m.trackParam(5, 49)] = 1;
    assert.equal(m.trigLit('', 5, values), true);
});

test('panel pages: the five unit pages, then PU (pickup levels CC 57/58) with four empty knobs', () => {
    assert.deepEqual(m.PANEL_PAGES.map((p) => p.label), ['SRC', 'AMP', 'LFO', 'FX1', 'FX2', 'PU']);
    assert.equal(m.pageKnobParam(2, 1, 3), m.knobParam(2, 1, 3));
    assert.deepEqual([0, 1, 2].map((k) => m.pageKnobParam(4, 5, k)), [m.trackParam(4, 57), m.trackParam(4, 58), -1]);
});

test('Push banks: bank 0 = selected track LEVEL + page A-F + CUE LVL; fixed XF/scene and mixer banks', () => {
    const b0 = m.selectedBank(2, 0);
    assert.equal(b0.name, 'T3 SRC');
    assert.deepEqual(b0.params.map(m.paramName), ['T3 LEVEL', 'T3 SRC A', 'T3 SRC B', 'T3 SRC C', 'T3 SRC D',
        'T3 SRC E', 'T3 SRC F', 'T3 CUE LVL']);
    const banks = m.allBanks(0, 5);
    assert.deepEqual(banks.map((b) => b.name), ['T1 PU', 'XF SCENES', 'LEVELS', 'CUE LVL', 'MUTES', 'SOLOS', 'CUES',
        'MIDI MUTE', 'MIDI SOLO']);
    assert.deepEqual(banks[1].params.slice(0, 5), [m.IDX_XFADE, m.IDX_SCENE_A, m.IDX_SCENE_B, m.IDX_BANK, m.IDX_PATTERN]);
    assert.equal(m.paramName(banks[8].params[7]), 'MIDI 8 SOLO');
    banks.forEach((b) => assert.ok(b.params.length <= 8 && b.name.length <= 12, b.name));
});

test('live.banks messages use the Live parameter names; edit names every slot; empty slots are "-"', () => {
    const bank = {name: 'T1 PU', params: [m.trackParam(0, 46), m.trackParam(0, 57), -1]};
    assert.deepEqual(m.bankMessage('new', 0, bank),
        ['new', 0, 'T1 PU', 'OT T1 LEVEL', 'OT T1 PU AB', '-', '-', '-', '-', '-', '-']);
    const edit = m.bankMessage('edit', 0, bank);
    assert.deepEqual(edit.slice(0, 7), ['edit', 0, 'T1 PU', 0, 'OT T1 LEVEL', 1, 'OT T1 PU AB']);
    assert.equal(edit.length, 3 + 16);
});

test('trig layers: SOLO, MIDI mute/solo toggles; PLAY and REC send STANDARD-map notes', () => {
    assert.deepEqual(m.trigAction('', 3, 'solo'), {toggle: m.trackParam(3, 50)});
    assert.equal(m.trigAction('', 12, 'solo'), null);
    assert.equal(m.paramName(m.trigAction('', 1, 'midi').toggle), 'MIDI 2 MUTE');
    assert.equal(m.paramName(m.trigAction('', 9, 'midi').toggle), 'MIDI 2 SOLO');
    assert.deepEqual([m.trigAction('', 0, 'play'), m.trigAction('', 15, 'play')], [{note: 24}, {note: 43}]);
    assert.deepEqual([0, 11, 12, 13, 14].map((k) => m.trigAction('', k, 'rec').note), [60, 71, 33, 34, 35]);
    assert.equal(m.trigAction('', 15, 'rec'), null);
    assert.deepEqual(m.trigAction('sceneA', 5, 'rec'), {param: m.IDX_SCENE_A, value: 5}, 'a pick mode wins');
    const values = new Array(m.PARAM_COUNT).fill(0);
    values[m.trackParam(3, 50)] = 1;
    assert.ok(m.trigLit('', 3, values, 'solo'));
    assert.ok(!m.trigLit('', 0, values, 'play'));
    assert.deepEqual(m.trigLabel('', 9, 'midi'), {main: 'M2', sub: 'SOLO', colour: 'blue'});
    assert.equal(m.trigLabel('', 12, 'rec').sub, 'N33');
});

test('note channels: the selected track TRIG CH (or AUTO in auto mode); track up/down always on AUTO', () => {
    const track = {mode: 'track', first: 3, auto: 10, pc: 9};
    assert.equal(m.noteChannel(24, track, 2), 5);
    assert.equal(m.noteChannel(68, track, 2), 10);
    assert.equal(m.noteChannel(60, {mode: 'auto', first: 1, auto: 12, pc: 9}, 5), 12);
});
