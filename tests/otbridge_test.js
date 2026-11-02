// node tests/otbridge_test.js — exercises otbridge.js with Max globals shimmed (ES5 core).
var fs = require("fs"), path = require("path");
var log = [];
global.outlet = function () { log.push(Array.prototype.slice.call(arguments)); };
global.inlet = 0;
global.Task = undefined; global.File = undefined;
var ot = require(path.join(__dirname, "..", "otbridge.js"));
var fails = 0;
function eq(a, b, msg) { var ok = JSON.stringify(a) === JSON.stringify(b); if (!ok) fails++; console.log((ok ? "ok   " : "FAIL ") + msg + (ok ? "" : "  got " + JSON.stringify(a) + " want " + JSON.stringify(b))); }
function midi(bytes) { var out = []; log.length = 0; global.inlet = 1; bytes.forEach(function (b) { ot.midiByte(b); }); global.inlet = 0; return log.slice(); }
function midiOut() { return log.filter(function (m) { return m[0] === 0; }).map(function (m) { return m[1]; }); }

// 1. nothing transmitted before arming; arming transmits only on change
log.length = 0; ot.chan(3); ot.xf(10); eq(midiOut(), [], "not armed: xf(10) sends nothing");
ot.arm(); log.length = 0; ot.xf(20); eq(midiOut(), [0xB2, 48, 20], "armed: xf(20) -> B2 30 14 on ch 3");
log.length = 0; ot.xf(20); eq(midiOut(), [], "same value again -> nothing");
log.length = 0; ot.sceneA(4); ot.sceneB(11); eq(midiOut(), [0xB2, 55, 4, 0xB2, 56, 11], "scene A5 / B12 -> CC55=4, CC56=11");
// 2. explicit send pushes all three
log.length = 0; ot.send(); eq(midiOut(), [0xB2, 48, 20, 0xB2, 55, 4, 0xB2, 56, 11], "send(): all three, unconditionally");
// 3. echo suppression: the unit echoes our CC back once -> ignored, no UI update
var r = midi([0xB2, 48, 20]); eq(ot.S.hw.xf, null, "echo of our CC 48 ignored (hw.xf stays unknown)");
r = midi([0xB2, 48, 21]); eq([ot.S.hw.xf, ot.S.local.xf, ot.S.src.xf], [21, 21, "hw"], "genuine CC 48 = 21 -> hw + local + source hw");
eq(r.filter(function (m) { return m[0] === 1; })[0], [1, "xf", 21], "UI set message for xf");
log.length = 0; ot.xf(21); eq(midiOut(), [], "re-sending the value the unit already holds is suppressed");
// 4. running status + other channel ignored
r = midi([0xB2, 55, 5, 56, 7]); eq([ot.S.hw.a, ot.S.hw.b], [5, 7], "running status: CC55=5 then CC56=7");
r = midi([0xB0, 48, 99]); eq(ot.S.hw.xf, 21, "CC 48 on another channel ignored");
// 5. program change with bank MSB -> bank/pattern follow
r = midi([0xB0, 0, 1, 0xC0, 5]); eq([ot.S.bank, ot.S.pattern, ot.S.hw.pc], [8, 5, 133], "CC0=1 + PC 5 -> bank I pattern 6");
r = midi([0xB0, 0, 0, 0xC0, 17]); eq([ot.S.bank, ot.S.pattern], [1, 1], "CC0=0 + PC 17 -> bank B pattern 2");
// 6. realtime bytes interleaved do not break parsing
r = midi([0xB2, 0xF8, 48, 0xF8, 30]); eq(ot.S.hw.xf, 30, "clock bytes inside a CC are skipped");
// 7. morph maths (firmware rule)
eq(ot.morph(null, null, 50, 64), 50, "no locks -> part value");
eq(ot.morph(0, 127, 50, 0), 0, "xf=0 -> full scene A");
eq(ot.morph(0, 127, 50, 127), 127, "xf=127 -> full scene B");
eq(Math.round(ot.morph(100, null, 40, 64) * 1000) / 1000, Math.round((100 * 63 / 127 + 40 * 64 / 127) * 1000) / 1000, "A locked, B unlocked -> B side uses part value");
// 8. preview rows from a real project file
var SNAP = process.env.HOME + "/Music/Music Production/Hardware/Octatrack Bridge/snapshots/";
var proj = JSON.parse(fs.readFileSync(path.join(__dirname, "..", "PROJECT_260807.otbridge.json")));
ot.S.src.a = "none"; ot.S.src.b = "none"; ot.setProject(proj); ot.bank(0); ot.pattern(0);
eq([ot.S.local.a + 1, ot.S.local.b + 1, ot.S.src.a], [1, 1, "snapshot"], "part scenes adopted from the snapshot (part 1 = A1/B1), not transmitted");
eq(ot.previewRows(ot.currentPart(), ot.S.local.a, ot.S.local.b, 0).length, 0, "scenes 1/1 lock nothing -> no rows");
log.length = 0; ot.sceneB(8); eq(midiOut(), [0xB2, 56, 8], "user picks scene B = 9 -> CC56 = 8");
var cp = ot.currentPart(); var rows = ot.previewRows(cp, ot.S.local.a, ot.S.local.b, 0);
eq(rows.length, 15, "15 locked slots in A01 part 1 scenes 1/9");
var t2 = rows.filter(function (x) { return x.track === "T2" && x.param === "FX2 MIX"; })[0]; var pv = cp.part.tracks[1].p1[29];
eq([t2.param, t2.a, t2.b, t2.preview], ["FX2 MIX", null, 89, pv.toFixed(1)], "T2 FX2 MIX (PLATE REV): A unlocked, B=89, xf=0 -> part value");
var t7 = rows.filter(function (x) { return x.track === "T7"; })[0]; eq([t7.param, t7.preview, t7.note], ["FX2 -", "\u2014", "empty slot"], "lock on an unassigned effect slot is shown as empty, not previewed");
rows = ot.previewRows(cp, ot.S.local.a, ot.S.local.b, 127); t2 = rows.filter(function (x) { return x.track === "T2" && x.param === "FX2 MIX"; })[0];
eq(t2.preview, "89.0", "xf=127 -> scene B lock 89");
rows = ot.previewRows(cp, ot.S.local.a, ot.S.local.b, 64); t2 = rows.filter(function (x) { return x.track === "T2" && x.param === "FX2 MIX"; })[0];
eq(t2.preview, (pv * 63 / 127 + 89 * 64 / 127).toFixed(1), "xf=64 -> linear midpoint");
var ez = JSON.parse(fs.readFileSync(path.join(__dirname, "..", "EZBT_FX_153.otbridge.json")));
ot.S.src.a = "none"; ot.S.src.b = "none"; ot.setProject(ez); ot.bank(0); ot.pattern(0);
rows = ot.previewRows(ot.currentPart(), ot.S.local.a, ot.S.local.b, 64);
eq(rows.map(function (x) { return x.track + ":" + x.param + "=" + x.preview; }), ["T1:AMP VOL=0.0", "T4:AMP VOL=64.0", "T5:AMP VOL=0.0", "T8:AMP VOL=64.0"], "EZBOT scene 16/16: AMP VOL locks, identical endpoints -> constant");
// 9. status strings mention provenance
var st = ot.status(); eq(st[1].indexOf("(hw)") > 0 || st[1].indexOf("(file)") > 0, true, "status shows value provenance");
// 10. snapshot provenance, staleness and the no-snapshot fallback
var live = JSON.parse(fs.readFileSync(SNAP + "current.otbridge.json"));
eq(!!live.snapshot, true, "current.otbridge.json carries a snapshot block");
eq([live.snapshot.project, live.snapshot.files["bank01.work"].size], ["EZBT_2FF_116", 636113], "snapshot names the project and hashes bank01");
ot.S.src.a = "none"; ot.S.src.b = "none"; ot.setProject(live); ot.bank(0); ot.pattern(0);
eq(ot.snapLabel().indexOf("SNAPSHOT EZBT_2FF_116 captured") === 0, true, "status labels the snapshot and its capture time");
eq(typeof ot.snapAgeHours() === "number" && ot.snapAgeHours() >= 0, true, "snapshot age is computed in hours");
eq(ot.S.src.a, "snapshot", "scene provenance from a snapshot is labelled 'snapshot', not 'hw'");
var cpl = ot.currentPart(); eq([cpl.partIndex, cpl.part.sceneA, cpl.part.sceneB], [1, 1, 4], "live snapshot A01 -> part 1, scenes 1/4");
eq(ot.previewRows(cpl, 0, 3, 64).length, 40, "40 locked slots previewed from the snapshot");
var xv = ot.previewRows(cpl, 0, 3, 64).filter(function (r) { return r.param.indexOf("XVOL") > 0; });
eq(xv.every(function (r) { return r.preview === "see note"; }), true, "XVOL locks are never given a linear number");
// stale flag
var old = JSON.parse(JSON.stringify(live)); old.snapshot.captured_epoch = Math.floor(Date.now() / 1000) - 3600 * 100;
ot.setProject(old); eq(ot.snapLabel().indexOf("MAY BE STALE") > 0, true, "a 100-hour-old snapshot is flagged stale");
// no snapshot at all: crossfader still works, details unavailable
ot.setProject(null); eq(ot.currentPart(), null, "no snapshot -> no part");
eq(ot.refresh(), 0, "no snapshot -> zero preview rows, grid says unavailable");
log.length = 0; ot.arm(); ot.xf(99); eq(midiOut(), [0xB2, 48, 99], "crossfader still transmits with no snapshot loaded");
eq(ot.snapLabel(), "SNAPSHOT none — parameter details unavailable", "no-snapshot label is explicit");
console.log(fails ? ("\n" + fails + " FAILED") : "\nall tests passed"); process.exit(fails ? 1 : 0);
