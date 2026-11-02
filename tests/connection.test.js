'use strict';
// connection.js: which port names mean the Octatrack is there, and which source of names wins.
const test = require('node:test');
const assert = require('node:assert/strict');
const c = require('../device/js/connection.js');

const PORT = 'Elektron Octatrack DPS-1';            // its CoreMIDI name under OCTABAM1, listed 2026-11-02
const OTHERS = ['USB MIDI Device', 'DOREMiDi', 'Midihub MH-04DM4S6 A', 'from Max 1', 'to Max 1', 'D-THING', 'DB-01'];
const LONG_AGO = 1e9;

test('the unit port is recognised by name, any case; the other ports on this Mac are not', () => {
    assert.ok(c.isUnitPort(PORT));
    assert.ok(c.isUnitPort('ELEKTRON OCTATRACK DPS-1 (Port 1)'));
    OTHERS.forEach((name) => assert.equal(c.isUnitPort(name), false, name));
});

test("Max's port list decides whenever it lists anything", () => {
    assert.equal(c.unitConnected(OTHERS.concat(PORT), [], LONG_AGO), 1);
    assert.equal(c.unitConnected(OTHERS, [PORT], LONG_AGO), 0, "Live's stale name does not override Max");
});

test("an empty Max list falls back to Live's routing names", () => {
    assert.equal(c.unitConnected([], [PORT], LONG_AGO), 1);
    assert.equal(c.unitConnected([], ['All Ins', 'USB MIDI Device'], LONG_AGO), 0);
    assert.equal(c.unitConnected([], [], LONG_AGO), 0);
});

test('a CC from the unit within RX_ALIVE_MS counts as connected (DIN through another interface)', () => {
    assert.equal(c.unitConnected(OTHERS, [], c.RX_ALIVE_MS - 1), 1);
    assert.equal(c.unitConnected(OTHERS, [], c.RX_ALIVE_MS), 0);
});

test("routingNames reads Live's routing-type JSON, bare or wrapped in an array", () => {
    const json = JSON.stringify({available_input_routing_types: [
        {display_name: 'All Ins', identifier: 1}, {display_name: PORT, identifier: 2},
        {display_name: 'Say "hi"', identifier: 3}]});
    assert.deepEqual(c.routingNames(json), ['All Ins', PORT, 'Say \\"hi\\"']);
    assert.deepEqual(c.routingNames([json]), ['All Ins', PORT, 'Say \\"hi\\"']);
    assert.deepEqual(c.routingNames(undefined), []);
    assert.deepEqual(c.routingNames(['0']), []);
});
