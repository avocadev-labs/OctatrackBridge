// node tests/otsync_test.js — exercises otsync.js (SYNC zone) with Max globals shimmed.
var path = require("path");
var log = [];
global.outlet = function () { log.push(Array.prototype.slice.call(arguments)); };
global.Task = undefined; global.LiveAPI = undefined;
var sy = require(path.join(__dirname, "..", "device", "otsync.js"));
var fails = 0;
function eq(a, b, msg) { var ok = JSON.stringify(a) === JSON.stringify(b); if (!ok) fails++; console.log((ok ? "ok   " : "FAIL ") + msg + (ok ? "" : "  got " + JSON.stringify(a) + " want " + JSON.stringify(b))); }
function midiOut() { return log.filter(function (m) { return m[0] === 0; }).map(function (m) { return m[1]; }); }
var live = { tempo: 120, current_song_time: 0, signature_numerator: 4, signature_denominator: 4, sets: [] };
var song = { get: function (p) { return [live[p]]; }, set: function (p, v) { live.sets.push([p, v]); live[p] = v; } };

// 1. before arming nothing is sent or set
sy._setSong(song);
sy.onPlaying(["is_playing", 1]); sy.bpm(130); sy.realign();
eq([midiOut(), live.sets], [[], []], "not armed: transport, BPM and RESYNC do nothing");
sy.onPlaying(["is_playing", 0]);
sy.arm();

// 2. tempo: Live -> box always; box -> Live only with SYNC BPM on
log.length = 0; sy.onTempo(["tempo", 128.5]);
eq(log, [[1, "set", 128.5]], "Live's tempo is shown in the BPM box");
sy.bpm(140); eq(live.sets.pop(), ["tempo", 140], "SYNC BPM on: the box sets Live's tempo");
sy.bpm(5000); eq(live.sets.pop(), ["tempo", 999], "clamped to Live's 999");
sy.link(0); sy.bpm(90); eq(live.sets.length, 0, "SYNC BPM off: the box no longer sets Live");

// 3. transport: only with SYNC RUN on (off by default, so Live's own MIDI Sync is not doubled)
log.length = 0; sy.onPlaying(["is_playing", 1]); sy.onPlaying(["is_playing", 0]);
eq(midiOut(), [], "SYNC RUN off: nothing sent on play/stop");
sy.run(1);
log.length = 0; live.current_song_time = 0; sy.onPlaying(["is_playing", 1]);
eq(midiOut(), [0xFA], "play from the top -> Start");
log.length = 0; sy.onPlaying(["is_playing", 0]); eq(midiOut(), [0xFC], "stop -> Stop");
log.length = 0; live.current_song_time = 6; sy.onPlaying(["is_playing", 1]);
eq(midiOut(), [0xFB], "play mid-song -> Continue");

// 4. RESYNC: values at once; Stop+Start on the next bar line while playing, Stop alone while stopped
log.length = 0; live.current_song_time = 6.5; sy.realign();
eq(log.filter(function (m) { return m[0] === 2; }), [[2, "send"]], "RESYNC asks otbridge.js to resend crossfader + scenes");
eq(sy.S.realignAt, 8, "restart waits for the next 4/4 bar line (beat 8)");
var resync = function () { return log.filter(function (m) { return m[0] === 3 && m[1] === "resync"; }); };
eq(resync(), [[3, "resync", 1]], "the panel is told a restart is pending");
log.length = 0; live.current_song_time = 7.9; sy.frame(); eq(midiOut(), [], "not yet at the bar line");
live.current_song_time = 8.01; sy.frame(); eq(midiOut(), [0xFC, 0xFA], "on the bar: Stop + Start");
eq(resync(), [[3, "resync", 0]], "and that it is no longer pending");
sy.onPlaying(["is_playing", 0]);
log.length = 0; sy.realign(); eq(midiOut().slice(-1), [0xFC], "stopped: RESYNC stops the OT at once");

console.log(fails ? fails + " FAILED" : "all otsync tests passed");
process.exitCode = fails ? 1 : 0;
