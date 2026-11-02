// node tests/autoload_test.js — exercises autoload() with Max's File object shimmed by fs.
var fs = require("fs"), path = require("path");
var log = [];
global.outlet = function () { log.push(Array.prototype.slice.call(arguments)); };
global.inlet = 0; global.Task = undefined;
global.File = function (p, mode) {                       // minimal stand-in for Max's File
  this.isopen = false;
  try { this._buf = fs.readFileSync(p, "utf8"); this.isopen = true; } catch (e) { this.isopen = false; return; }
  this.position = 0; this.eof = this._buf.length;
  this.readstring = function (n) { var s = this._buf.substr(this.position, n); this.position += s.length; return s; };
  this.close = function () { this.isopen = false; };
};
var ot = require(path.join(__dirname, "..", "otbridge.js"));
var fails = 0;
function eq(a, b, m) { var ok = JSON.stringify(a) === JSON.stringify(b); if (!ok) fails++; console.log((ok ? "ok   " : "FAIL ") + m + (ok ? "" : "  got " + JSON.stringify(a) + " want " + JSON.stringify(b))); }

eq(ot.autoload(), true, "autoload() finds and parses the absolute snapshot path");
eq(ot.S.snap.project, "EZBT_2FF_116", "autoloaded snapshot is the loaded project");
eq(ot.snapLabel().indexOf("SNAPSHOT EZBT_2FF_116") === 0, true, "label names the autoloaded project");
eq(ot.refresh() > 0, true, "preview grid populated straight after autoload");
var sawRows = log.filter(function (m) { return m[0] === 2 && m[1] === "set"; }).length;
eq(sawRows > 40, true, "cellblock received header + row cells (" + sawRows + " set messages)");
var sentAny = log.filter(function (m) { return m[0] === 0; }).length;
eq(sentAny, 0, "autoload + refresh transmitted ZERO MIDI bytes");
ot.S.armed = false; log.length = 0; ot.init();
eq(log.filter(function (m) { return m[0] === 0; }).length, 0, "init() transmits nothing (preset restore safe)");
console.log(fails ? ("\n" + fails + " FAILED") : "\nall autoload tests passed"); process.exit(fails ? 1 : 0);
