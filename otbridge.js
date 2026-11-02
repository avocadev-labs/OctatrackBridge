// otbridge.js — OT Bridge v0.3 core (three-zone layout: MIDI I/O | PERFORMANCE | DISPLAY) for the Max for Live device (Max 9 "js" object: ES5 only).
// inlet 0: control messages from the UI; inlet 1: raw MIDI bytes from [midiin].
// outlet 0: MIDI bytes -> [midiout]   outlet 1: UI updates   outlet 2: jit.cellblock   outlet 3: status text
//
// NORMAL PLAYING MODE ONLY. This device never touches the CF card. Scene data comes from a local
// snapshot imported beforehand with ot_import.py (USB DISK MODE is required for that import and stops
// performance, so it is done ahead of time). A snapshot is the card's AUTOSAVED state at capture time,
// never the unit's live unsaved state, and the device labels it as such and reports its age.
//
// Facts (Octatrack MKII OS 1.40C, manual App. C + octabam docs/firmware/MIDI.md):
//   CC 48 crossfader 0..127 (0 = full scene A, 127 = full scene B); CC 55 / 56 scene A / B select, value 0..15 = scene 1..16
//   (the firmware clamps above 15). Morph = A*(127-xf)/127 + B*(xf/127) on page-1 slots only, linear, unlocked side uses the
//   Part value; XVOL is a separate equal-power path; LEVEL/XLV is not in the parsed scene block. The morph runs on a copy of
//   the parameter words inside the DSP frame builder, so NO MIDI message on any firmware reports the resulting values.
inlets = 2; outlets = 4;

var PAGE_OF = ["PB", "PB", "PB", "PB", "PB", "PB", "LFO", "LFO", "LFO", "LFO", "LFO", "LFO",
               "AMP", "AMP", "AMP", "AMP", "AMP", "AMP", "FX1", "FX1", "FX1", "FX1", "FX1", "FX1", "FX2", "FX2", "FX2", "FX2", "FX2", "FX2"];
var BANKS = "ABCDEFGHIJKLMNOP";
var SNAP_DIR = "/Users/avocadoshnitzel/Music/Music Production/Hardware/Octatrack Bridge/snapshots/";
var SNAP_CANDIDATES = [SNAP_DIR + "current.otbridge.json", "current.otbridge.json"];
var STALE_HOURS = 24;

var S = {
  armed: false, chan: 10, follow: true,   // 10 = this rig's AUTO CHANNEL (every audio trig channel is OFF in EZBT_2FF_116)
  local: { xf: 0, a: 0, b: 0 },
  lastSent: { 48: -1, 55: -1, 56: -1 }, echo: { 48: 0, 55: 0, 56: 0 },
  hw: { xf: null, a: null, b: null, pc: null, bankMsb: 0, when: null },
  sent: 0, recv: 0,
  proj: null, bank: 0, pattern: 0,
  src: { xf: "none", a: "none", b: "none" },
  snap: null,         // {project, captured, captured_epoch, path}
  routing: null,      // routing.live.json, exported by ot_routing.py
  view: "preview",    // "preview" | "monitor"
  mon: [],            // monitor ring, newest first
  clk: 0,             // aggregated clock count (Live normally filters realtime out of tracks)
  io: { inName: "?", outName: "?", inList: [], outList: [], ok: false, note: "" },
  tfilter: 0          // 0 = ALL, 1..8 = only that track in the preview
};
var MON_MAX = 40;
var ROUTING_CANDIDATES = [SNAP_DIR + "routing.live.json", "routing.live.json"];

// ---------------------------------------------------------------- MIDI out
function sendCC(cc, v) {
  v = Math.max(0, Math.min(127, Math.round(v)));
  if (typeof outlet === "function") { outlet(0, 0xB0 | (S.chan - 1)); outlet(0, cc); outlet(0, v); }
  S.lastSent[cc] = v; S.echo[cc] = 1; S.sent++;
  flash("dotout");
  logmon("CC " + cc + " = " + v, ccName(cc), S.chan, "out");
  return [0xB0 | (S.chan - 1), cc, v];
}
function maybeSend(cc, v) {
  if (!S.armed) return null;
  if (S.lastSent[cc] === v) return null;
  return sendCC(cc, v);
}

// ---------------------------------------------------------------- UI -> core
function xf(v) { v = Math.round(v); S.local.xf = v; S.src.xf = "ui"; maybeSend(48, v); refresh(); }
function sceneA(i) { i = Math.round(i); S.local.a = i; S.src.a = "ui"; maybeSend(55, i); refresh(); }
function sceneB(i) { i = Math.round(i); S.local.b = i; S.src.b = "ui"; maybeSend(56, i); refresh(); }
function chan(c) { S.chan = Math.max(1, Math.min(16, Math.round(c))); status(); }
function followpc(f) { S.follow = !!f; status(); }
function send() {
  S.armed = true;
  sendCC(48, S.local.xf); sendCC(55, S.local.a); sendCC(56, S.local.b);
  status("SENT xf=" + S.local.xf + " A=" + (S.local.a + 1) + " B=" + (S.local.b + 1) + " on ch " + S.chan);
}
var armTask = null;
function init() {                      // from live.thisdevice. Transmits NOTHING, including after a preset restore.
  S.armed = false;
  autoload(); loadRouting(); readio();
  if (typeof Task === "function") { armTask = new Task(arm, this); armTask.schedule(800); } else { arm(); }
}
function arm() { S.armed = true; if (typeof outlet === "function") outlet(1, "outstatus", "ARMED"); status("armed: UI moves now transmit. Nothing was sent on load."); }
function disarm() { S.armed = false; if (typeof outlet === "function") outlet(1, "outstatus", "NOT ARMED"); status("disarmed"); }
function bank(i) { S.bank = Math.max(0, Math.min(15, Math.round(i))); adoptPartScenes(); refresh(); }
function pattern(i) { S.pattern = Math.max(0, Math.min(15, Math.round(i))); adoptPartScenes(); refresh(); }

// ---------------------------------------------------------------- MIDI in (raw bytes, running status)
var rs = { status: 0, need: 0, buf: [], sysex: false };
function msg_int(v) { if (inlet === 1) midiByte(v); }
function midiByte(b) {
  if (b >= 0xF8) return;
  if (b === 0xF0) { rs.sysex = true; return; }
  if (b === 0xF7) { rs.sysex = false; return; }
  if (rs.sysex) return;
  if (b >= 0x80) {
    rs.status = b; rs.buf = [];
    var hi = b & 0xF0;
    rs.need = (hi === 0xC0 || hi === 0xD0) ? 1 : (b >= 0xF0 ? (b === 0xF2 ? 2 : (b === 0xF1 || b === 0xF3 ? 1 : 0)) : 2);
    return;
  }
  if (!rs.status) return;
  rs.buf.push(b);
  if (rs.buf.length >= rs.need) { onMessage(rs.status, rs.buf); monFromBytes(rs.status, rs.buf); flash("dotin"); rs.buf = []; }
}
function onMessage(st, d) {
  var hi = st & 0xF0, ch = (st & 0x0F) + 1;
  S.recv++;
  if (hi === 0xB0) {
    var cc = d[0], v = d[1];
    if (ch === S.chan && (cc === 48 || cc === 55 || cc === 56)) {
      if (S.echo[cc] && v === S.lastSent[cc]) { S.echo[cc] = 0; return; }   // our own CC echoed back: drop once
      S.hw.when = now();
      if (cc === 48) { S.hw.xf = v; S.local.xf = v; S.src.xf = "hw"; ui("xf", v); }
      if (cc === 55) { S.hw.a = v; S.local.a = Math.min(15, v); S.src.a = "hw"; ui("sceneA", S.local.a); }
      if (cc === 56) { S.hw.b = v; S.local.b = Math.min(15, v); S.src.b = "hw"; ui("sceneB", S.local.b); }
      S.lastSent[cc] = v;
      refresh(); return;
    }
    if (cc === 0) S.hw.bankMsb = v;
    return;
  }
  if (hi === 0xC0) {
    var pat = d[0] + 128 * (S.hw.bankMsb & 1);
    S.hw.pc = pat; S.hw.when = now();
    if (S.follow) { S.bank = Math.floor(pat / 16); S.pattern = pat % 16; ui("bank", S.bank); ui("pattern", S.pattern); adoptPartScenes(); }
    refresh(); return;
  }
}

// ---------------------------------------------------------------- snapshot (local files only)
function autoload() {
  for (var i = 0; i < SNAP_CANDIDATES.length; i++) {
    if (tryLoad(SNAP_CANDIDATES[i], true)) return true;
  }
  status("no snapshot found — crossfader and scenes work, parameter details unavailable. Run ot_import.py.");
  refresh(); return false;
}
function load(path) { if (!tryLoad(path, false)) status("could not read " + path); }
function tryLoad(path, quiet) {
  var txt = readFile(path);
  if (txt === null) return false;
  var doc;
  try { doc = JSON.parse(txt); } catch (e) { if (!quiet) status("bad JSON: " + e.message); return false; }
  S.proj = doc;
  S.snap = doc.snapshot ? { project: doc.snapshot.project, captured: doc.snapshot.captured,
                            captured_epoch: doc.snapshot.captured_epoch, path: path }
                        : { project: doc.project || "?", captured: doc.generated || "unknown", captured_epoch: 0, path: path };
  adoptPartScenes(); refresh();
  return true;
}
function setProject(obj) { S.proj = obj; S.snap = obj && obj.snapshot ? { project: obj.snapshot.project, captured: obj.snapshot.captured, captured_epoch: obj.snapshot.captured_epoch, path: "(memory)" } : null; adoptPartScenes(); refresh(); }
function readFile(path) {
  if (typeof File !== "function") return null;
  var f;
  try { f = new File(path, "read"); } catch (e) { return null; }
  if (!f || !f.isopen) return null;
  var s = "", chunk;
  while (f.position < f.eof) { chunk = f.readstring(32768); if (!chunk) break; s += chunk; }
  f.close(); return s;
}
function snapAgeHours() {
  if (!S.snap || !S.snap.captured_epoch) return null;
  return (Date.now() / 1000 - S.snap.captured_epoch) / 3600;
}
function snapLabel() {
  if (!S.snap) return "SNAPSHOT none — parameter details unavailable";
  var age = snapAgeHours();
  var agetxt = age === null ? "age unknown" : (age < 1 ? Math.round(age * 60) + " min old" : age.toFixed(1) + " h old");
  var warn = (age === null || age > STALE_HOURS) ? "  MAY BE STALE — re-import if you edited the unit" : "";
  return "SNAPSHOT " + S.snap.project + " captured " + S.snap.captured + " (" + agetxt + ")" + warn;
}
function currentPart() {
  if (!S.proj) return null;
  var bk = S.proj.banks[BANKS.charAt(S.bank)];
  if (!bk) return null;
  var pi = bk.pattern_part[S.pattern] - 1;
  var part = bk.parts[pi];
  return part ? { bank: BANKS.charAt(S.bank), pattern: S.pattern + 1, partIndex: pi + 1, part: part, mtime: bk.mtime } : null;
}
function adoptPartScenes() {            // mirror the Part's assigned scenes; never transmit
  var cp = currentPart(); if (!cp) return;
  if (S.src.a !== "hw") { S.local.a = cp.part.sceneA - 1; S.src.a = "snapshot"; ui("sceneA", S.local.a); S.lastSent[55] = S.local.a; }
  if (S.src.b !== "hw") { S.local.b = cp.part.sceneB - 1; S.src.b = "snapshot"; ui("sceneB", S.local.b); S.lastSent[56] = S.local.b; }
}

// ---------------------------------------------------------------- preview maths (firmware rule, linear)
function morph(aLock, bLock, partVal, xfCC) {
  var wA = (127 - xfCC) / 127, wB = 1 - wA;
  var A = (aLock === null || aLock === undefined) ? partVal : aLock;
  var B = (bLock === null || bLock === undefined) ? partVal : bLock;
  return A * wA + B * wB;
}
function previewRows(cp, a, b, xfCC) {
  var rows = [];
  if (!cp) return rows;
  var part = cp.part, sa = part.scenes[a], sb = part.scenes[b];
  for (var t = 0; t < 8; t++) {
    if (S.tfilter && (t + 1) !== S.tfilter) continue;
    var tr = part.tracks[t];
    for (var k = 0; k < 30; k++) {
      var la = sa[t][k], lb = sb[t][k];
      if ((la === null || la === undefined) && (lb === null || lb === undefined)) continue;
      var name = PAGE_OF[k] + " " + (tr.names[k] || "?");
      var pv = tr.p1[k];
      var row = { track: "T" + (t + 1), param: name, part: pv, a: la, b: lb };
      if (k === 17) { row.preview = "see note"; row.note = "XVOL: equal-power path, not linear, not previewed"; }
      else if (tr.names[k] === "-" || tr.names[k] === "?") { row.preview = "—"; row.note = "empty slot"; }
      else {
        var m = morph(la, lb, pv, xfCC);
        row.preview = (Math.round(m * 10) / 10).toFixed(1);
        row.note = (k >= 1 && k <= 3 && (tr.machine === "FLEX" || tr.machine === "STATIC")) ? "linear, unit rounds STRT/LEN/RATE" : "linear";
      }
      rows.push(row);
    }
  }
  return rows;
}


// ---------------------------------------------------------------- Octatrack decoding
var OT_CC_NAMES = { 7: "track LEVEL (rx only)", 8: "AMP BAL", 46: "track LEVEL", 47: "CUE level", 48: "CROSSFADER",
  49: "track MUTE", 50: "track SOLO", 51: "track CUE", 52: "track ARM", 53: "recorder ARM", 54: "all ARM",
  55: "SCENE A select", 56: "SCENE B select", 57: "pickup SRC AB", 58: "pickup SRC CD",
  59: "note-on (value = note)", 60: "note-off (value = note)", 61: "SEND REQUEST (dump)" };
(function () {
  var pages = ["PLAYBACK", "AMP", "LFO", "FX1", "FX2"];
  for (var i = 0; i < 5; i++) for (var sl = 0; sl < 6; sl++) {
    var cc = 16 + i * 6 + sl;
    if (!OT_CC_NAMES[cc]) OT_CC_NAMES[cc] = pages[i] + " slot " + (sl + 1);
  }
  for (var t = 0; t < 8; t++) { OT_CC_NAMES[112 + t] = "MIDI trk " + (t + 1) + " mute"; OT_CC_NAMES[120 + t] = "MIDI trk " + (t + 1) + " solo"; }
})();
function ccName(cc) { return OT_CC_NAMES[cc] || "unmapped on the OT"; }
var NN = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
function noteName(n) { return NN[n % 12] + (Math.floor(n / 12) - 1); }
function noteMeaning(n) {                       // STANDARD map, Appendix C.1
  if (n >= 24 && n <= 31) return "audio T" + (n - 23) + " PLAY";
  if (n === 33) return "sequencer STOP";
  if (n === 34) return "sequencer START";
  if (n === 35) return "sequencer RESTART";
  if (n >= 36 && n <= 43) return "audio T" + (n - 35) + " sample TRIG";
  if (n >= 48 && n <= 55) return "MIDI T" + (n - 47) + " play";
  if (n === 60) return "combo rec"; if (n === 61) return "INAB rec"; if (n === 62) return "INCD rec"; if (n === 63) return "SRC3 rec";
  if (n === 64) return "pickup play/stop"; if (n === 65) return "multiply"; if (n === 66) return "mute active track"; if (n === 67) return "cue active track";
  if (n === 68) return "active track up"; if (n === 69) return "active track down";
  if (n === 70) return "toggle seq sync"; if (n === 71) return "toggle seq sync + start";
  if (n >= 72 && n <= 96) return "chromatic pitch " + ((n - 84) >= 0 ? "+" : "") + (n - 84);
  return "";
}

// ---------------------------------------------------------------- routing model (mirrors ot_routing.py)
function loadRouting() {
  for (var i = 0; i < ROUTING_CANDIDATES.length; i++) {
    var txt = readFile(ROUTING_CANDIDATES[i]);
    if (txt === null) continue;
    try { S.routing = JSON.parse(txt); return true; } catch (e) { }
  }
  S.routing = null; return false;
}
var REALTIME = { clock: 1, start: 1, stop: 1, "continue": 1, songpos: 1 };
function resolveDest(kind, ch, fromUs) {
  if (fromUs) return { device: S.io.outName, basis: "observed", why: "this device transmitted it on ch " + S.chan };
  var R = S.routing;
  if (!R) return { device: "?", basis: "unknown", why: "no routing.live.json; run ot_routing.py --export" };
  if (!R.live_running) return { device: "(nothing)", basis: "configured", why: "Live was not running when the model was exported" };
  var src = null, keys = [];
  for (var k in R.inputs) { keys.push(k); if (k.toLowerCase().indexOf("octatrack") >= 0) src = k; }
  var fin = src ? R.inputs[src] : null;
  if (!fin) return { device: "?", basis: "unknown", why: "Live's matrix has no Octatrack input" };
  if (REALTIME[kind]) {
    if (fin.sync) return { device: "Ableton Live transport", basis: "configured", why: "that input has Sync=true" };
    return { device: "(dropped)", basis: "blocked", why: "Sync=false on that input: Live ignores its clock and transport and never passes realtime into tracks" };
  }
  if (!fin.track && !fin.remote) return { device: "(dropped)", basis: "blocked", why: "Track=false and Remote=false on that input" };
  if (fin.remote && !fin.track) return { device: "Ableton Live (remote)", basis: "configured", why: "Remote only: maps Live's parameters, reaches no device" };
  var cm = R.chanmap || {};
  if (ch !== null && ch !== undefined && cm[String(ch)]) return { device: cm[String(ch)].device || "?", basis: "assumed", why: "routing.json maps channel " + ch };
  if (R.overbridge && R.overbridge.length) return { device: R.overbridge[0] + " (hardware)", basis: "configured",
      why: "the " + R.overbridge[0] + " plug-in is loaded in Live; a track whose MIDI To is that plug-in reaches the hardware over Overbridge, bypassing CoreMIDI" };
  for (var o in R.outputs) if (R.outputs[o].track) return { device: o, basis: "configured", why: "output '" + o + "' has Track=true" };
  return { device: "?", basis: "unknown", why: "Live accepts the input but no enabled output or plug-in target exists" };
}

// ---------------------------------------------------------------- monitor
function flash(which) { if (typeof outlet === "function") { outlet(1, which, 1); if (typeof Task === "function") { var t = new Task(function () { outlet(1, which, 0); }, this); t.schedule(130); } else outlet(1, which, 0); } }
function logmon(text, detail, ch, dir) {
  var d = (dir === "out") ? { device: S.io.outName, basis: "observed", why: "sent by this device" } : resolveDest(lastKind, ch, false);
  S.mon.unshift({ t: now(), dir: dir, text: text, detail: detail || "", ch: ch, dest: d.device, basis: d.basis, why: d.why });
  if (S.mon.length > MON_MAX) S.mon.pop();
  if (typeof outlet === "function") {
    outlet(1, "latest", (dir === "out" ? "OUT  " : "IN   ") + text + (ch ? "   ch " + ch : "") + (detail ? "   " + detail : ""));
    var known = d.basis === "observed" || d.basis === "configured" || d.basis === "assumed";
    outlet(1, "dest", (known ? "-> " + d.device + "   [" + d.basis + "]" : "Unknown destination") );
  }
  if (S.view === "monitor") refresh();
}
var lastKind = "control_change";
function monFromBytes(st, d) {
  var hi = st & 0xF0, ch = (st & 0x0F) + 1, text = "", detail = "";
  if (hi === 0x90 && d[1] > 0) { lastKind = "note_on"; text = "Note " + noteName(d[0]) + " v" + d[1]; detail = "note " + d[0] + (noteMeaning(d[0]) ? " = " + noteMeaning(d[0]) : ""); }
  else if (hi === 0x80 || (hi === 0x90 && d[1] === 0)) { lastKind = "note_off"; text = "Note " + noteName(d[0]) + " off"; detail = "note " + d[0]; }
  else if (hi === 0xB0) { lastKind = "control_change"; text = "CC " + d[0] + " = " + d[1]; detail = ccName(d[0]); }
  else if (hi === 0xC0) { lastKind = "program_change"; text = "Program Change " + d[0]; detail = "pattern " + BANKS.charAt(Math.floor(d[0] / 16)) + (d[0] % 16 + 1); }
  else if (hi === 0xE0) { lastKind = "pitchwheel"; text = "Pitch bend"; }
  else if (hi === 0xD0) { lastKind = "aftertouch"; text = "Aftertouch " + d[0]; }
  else return;
  logmon(text, detail, ch, "in");
}

// ---------------------------------------------------------------- Live track I/O (read, then verify any write)
function readio() {
  if (typeof LiveAPI !== "function") { S.io.note = "Live API unavailable"; return; }
  try {
    var tr = new LiveAPI(null, "this_device canonical_parent");
    if (!tr || !tr.id || tr.id === 0) { S.io.note = "device is not on a track"; return; }
    S.io.inName = String(tr.get("input_routing_type")[1] || tr.get("input_routing_type") || "?");
    S.io.outName = String(tr.get("output_routing_type")[1] || tr.get("output_routing_type") || "?");
    S.io.inList = flatten(tr.get("available_input_routing_types"));
    S.io.outList = flatten(tr.get("available_output_routing_types"));
    S.io.ok = (S.io.inName.toLowerCase().indexOf("octatrack") >= 0);
    S.io.note = S.io.ok ? "Octatrack selected" : "MIDI From is not the Octatrack";
    pushLists();
  } catch (e) { S.io.note = "Live API error: " + e.message; pushIO(S.io.note); }
}
function pushLists() {
  if (typeof outlet !== "function") return;
  var i;
  outlet(1, "inclear"); for (i = 0; i < S.io.inList.length; i++) outlet(1, "initem", S.io.inList[i]);
  outlet(1, "outclear"); for (i = 0; i < S.io.outList.length; i++) outlet(1, "outitem", S.io.outList[i]);
  outlet(1, "inname", S.io.inName); outlet(1, "outname", S.io.outName);
  outlet(1, "instatus", S.io.ok ? "CONNECTED" : "NOT THE OCTATRACK");
  outlet(1, "indot", S.io.ok ? 1 : 0);
  outlet(1, "outstatus", S.armed ? "ARMED" : "NOT ARMED");
  outlet(1, "ionote", S.io.note || "");
}
function flatten(v) {
  var out = [];
  if (!v) return out;
  for (var i = 0; i < v.length; i++) { var x = v[i]; if (typeof x === "string" && x !== "display_name" && x !== "identifier") out.push(x); }
  return out;
}
function trackfilter(i) { S.tfilter = Math.max(0, Math.min(8, Math.round(i))); refresh(); }
function inport(i) { pickRouting("input", i); }
function outport(i) { pickRouting("output", i); }
function pickRouting(which, idx) {
  var list = which === "input" ? S.io.inList : S.io.outList;
  var want = list[Math.round(idx)];
  if (!want) return;
  if (typeof LiveAPI !== "function") { pushIO("Live API unavailable; set MIDI " + (which === "input" ? "From" : "To") + " in the track header"); return; }
  try {
    var tr = new LiveAPI(null, "this_device canonical_parent");
    tr.set(which + "_routing_type", want);
    readio();
    var now_ = which === "input" ? S.io.inName : S.io.outName;
    if (String(now_) !== String(want)) pushIO("Live refused the change; set MIDI " + (which === "input" ? "From" : "To") + " in the track header");
  } catch (e) { readio(); pushIO("could not set routing: " + e.message); }
}
function pushIO(note) { S.io.note = note; if (typeof outlet === "function") outlet(1, "ionote", note); }
function setview(v) { S.view = (String(v).indexOf("mon") >= 0 || v === 1) ? "monitor" : "preview"; refresh(); }
function clearmon() { S.mon = []; refresh(); }

// ---------------------------------------------------------------- output
function ui(name, v) { if (typeof outlet === "function") outlet(1, name, v); }
function cb() { if (typeof outlet === "function") outlet.apply(null, [2].concat(Array.prototype.slice.call(arguments))); }
function status(extra) {
  var hw = "HW " + (S.hw.xf === null ? "xf —" : "xf " + S.hw.xf) + "  A " + (S.hw.a === null ? "—" : S.hw.a + 1) + "  B " + (S.hw.b === null ? "—" : S.hw.b + 1)
         + (S.hw.pc === null ? "" : "  PC " + BANKS.charAt(Math.floor(S.hw.pc / 16)) + (S.hw.pc % 16 + 1)) + (S.hw.when ? "  @" + S.hw.when : "  (nothing received)");
  var lc = "LOCAL xf " + S.local.xf + "(" + S.src.xf + ")  A " + (S.local.a + 1) + "(" + S.src.a + ")  B " + (S.local.b + 1) + "(" + S.src.b + ")"
         + "  | ch " + S.chan + " | " + (S.armed ? "armed" : "NOT armed") + " | out " + S.sent + " in " + S.recv;
  if (typeof outlet === "function") { outlet(3, "set", hw); outlet(3, "set2", lc); outlet(3, "set3", extra ? extra : snapLabel()); outlet(1, "snaplabel", snapLabel()); }
  return [hw, lc, extra || snapLabel()];
}
var HEAD = ["Track", "Parameter", "Part (snap)", "Scene A", "Scene B", "Preview @xf", "Basis"];
var MHEAD = ["Time", "Dir", "Message", "Ch", "Meaning", "Goes to", "Basis"];
function refreshMonitor() {
  cb("clear"); cb("cols", MHEAD.length); cb("rows", Math.max(2, S.mon.length + 1));
  for (var c = 0; c < MHEAD.length; c++) cb("set", c, 0, MHEAD[c]);
  if (!S.mon.length) {
    cb("set", 0, 1, "waiting for MIDI");
    cb("set", 4, 1, "Live filters Clock and Play/Stop out of tracks: use ot_monitor.py in a terminal for those");
    status(); return 0;
  }
  for (var i = 0; i < S.mon.length; i++) {
    var m = S.mon[i], y = i + 1;
    cb("set", 0, y, m.t); cb("set", 1, y, m.dir === "out" ? "OUT >" : "< IN");
    cb("set", 2, y, m.text); cb("set", 3, y, m.ch === null || m.ch === undefined ? "-" : m.ch);
    cb("set", 4, y, m.detail); cb("set", 5, y, m.dest); cb("set", 6, y, m.basis);
  }
  status(); return S.mon.length;
}
function refresh() {
  if (S.view === "monitor") return refreshMonitor();
  var cp = currentPart();
  var rows = previewRows(cp, S.local.a, S.local.b, S.local.xf);
  cb("clear");
  cb("cols", HEAD.length); cb("rows", Math.max(2, rows.length + 1));
  for (var c = 0; c < HEAD.length; c++) cb("set", c, 0, HEAD[c]);
  if (!cp) {
    cb("set", 0, 1, S.proj ? "bank/pattern not in snapshot — details unavailable" : "no snapshot loaded — parameter details unavailable");
    status(); return 0;
  }
  if (!rows.length) cb("set", 0, 1, cp.bank + cp.pattern + " part " + cp.partIndex + ": scenes " + (S.local.a + 1) + "/" + (S.local.b + 1) + " lock nothing");
  for (var i = 0; i < rows.length; i++) {
    var r = rows[i], y = i + 1;
    cb("set", 0, y, r.track); cb("set", 1, y, r.param); cb("set", 2, y, r.part);
    cb("set", 3, y, r.a === null || r.a === undefined ? "—" : r.a); cb("set", 4, y, r.b === null || r.b === undefined ? "—" : r.b);
    cb("set", 5, y, r.preview); cb("set", 6, y, r.note);
  }
  status();
  return rows.length;
}
function now() { var d = new Date(); return ("0" + d.getHours()).slice(-2) + ":" + ("0" + d.getMinutes()).slice(-2) + ":" + ("0" + d.getSeconds()).slice(-2); }

if (typeof module !== "undefined") module.exports = { S: S, xf: xf, sceneA: sceneA, sceneB: sceneB, chan: chan, send: send, arm: arm, disarm: disarm,
  midiByte: midiByte, morph: morph, previewRows: previewRows, setProject: setProject, currentPart: currentPart, bank: bank, pattern: pattern,
  status: status, sendCC: sendCC, snapLabel: snapLabel, snapAgeHours: snapAgeHours, autoload: autoload, init: init, refresh: refresh,
  loadRouting: loadRouting, resolveDest: resolveDest, monFromBytes: monFromBytes, setview: setview, clearmon: clearmon,
  ccName: ccName, noteName: noteName, noteMeaning: noteMeaning, readio: readio, trackfilter: trackfilter,
  inport: inport, outport: outport, pushLists: pushLists };
