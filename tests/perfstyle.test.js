'use strict';
// perfstyle.js: the shared readability floor, song position and unit-state word.
const test = require('node:test');
const assert = require('node:assert/strict');
const s = require('../device/js/perfstyle.js');

const measure = (str) => str.length * 5;

test('fitText cuts with an ellipsis instead of shrinking; text that fits is untouched', () => {
    assert.equal(s.fitText('SYNC RUN', 100, measure), 'SYNC RUN');
    assert.equal(s.fitText('SYNC RUN sends Start', 50, measure), 'SYNC RUN' + s.ELLIPSIS);
    assert.equal(s.fitText('ABC', 2, measure), s.ELLIPSIS);
    assert.equal(s.fitText('ABC', 0, measure), 'ABC', 'no limit');
});

test('barBeat counts bars and beats from 1, in any signature', () => {
    assert.equal(s.barBeat(0, 4, 4), '1.1');
    assert.equal(s.barBeat(5.5, 4, 4), '2.2');
    assert.equal(s.barBeat(3, 6, 8), '2.1', '6/8: a bar is three quarter notes');
    assert.equal(s.barBeat(-1, 4, 4), '1.1');
});

test('transportWord: no unit, pending resync, and assumed (hollow) running / stopped / free', () => {
    assert.deepEqual(s.transportWord({unit: 0, playing: 1, syncrun: 1}), {word: 'NO UNIT', colour: 'grey', hollow: false});
    assert.equal(s.transportWord({unit: 1, resync: 1, syncrun: 1}).colour, 'amber');
    assert.deepEqual(s.transportWord({unit: 1, playing: 1, syncrun: 1}), {word: 'RUNNING', colour: 'red', hollow: true});
    assert.equal(s.transportWord({unit: 1, playing: 0, syncrun: 1}).word, 'STOPPED');
    assert.equal(s.transportWord({unit: 1, playing: 1, syncrun: 0}).word, 'FREE');
});

test('the floor itself', () => {
    assert.ok(s.MIN_TEXT >= 8.5 && s.STATE_TEXT >= 12 && s.BPM_TEXT >= 18 && s.LED_R >= 3.5 && s.KEY_MIN_H >= 16);
    assert.equal(s.COMPACT_W < s.WIDE_W, true);
});
