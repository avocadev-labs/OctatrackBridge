// otsync.js — Octatrack Bridge SYNC zone (Max 9 "js" object: ES5 only). One job: keep the Octatrack in step with Live.
// inlet 0: init | link <0|1> | run <0|1> | bpm <float> | realign
// outlet 0: MIDI bytes -> [midiout]   outlet 1: "set <bpm>" -> the BPM box   outlet 2: "send" -> otbridge.js
// outlet 3: "set <status text>" | "resync <1|0>" (RESYNC is waiting for the bar: the panel shows it pending, amber)
//
//   SYNC BPM  the BPM box shows Live's tempo and, when on, sets it.
//   SYNC RUN  when on, Live's play/stop sends MIDI Start/Continue/Stop to the Octatrack from this device. Off by default:
//             Live's own MIDI Sync on the Octatrack port sends them too, and both together would double them.
//   RESYNC    resends crossfader + scenes, then Stop+Start on Live's next bar line (Stop alone while Live is stopped).
// The Octatrack acts on Start/Stop only with TRANSPORT RECEIVE on (MIDI > SYNC), which is off in the projects found.
// Like otbridge.js, nothing is transmitted until 800 ms after load.
inlets = 1; outlets = 4;

var MIDI_START = 0xFA, MIDI_CONTINUE = 0xFB, MIDI_STOP = 0xFC;
var ARM_MS = 800;
var FRAME_MS = 20;          // bar-line check interval for RESYNC
var MIN_TEMPO = 20, MAX_TEMPO = 999;

var S = { armed: false, link: true, run: false, playing: false, realignAt: null };
var song = null, tempoApi = null, playApi = null, frameTask = null;

function init() {
  S.armed = false;
  if (typeof LiveAPI === "function") {
    song = new LiveAPI(null, "live_set");
    tempoApi = new LiveAPI(onTempo, "live_set"); tempoApi.property = "tempo";
    playApi = new LiveAPI(onPlaying, "live_set"); playApi.property = "is_playing";
  }
  if (typeof Task === "function") {
    new Task(arm, this).schedule(ARM_MS);
    frameTask = new Task(frame, this); frameTask.interval = FRAME_MS; frameTask.repeat();
  } else { arm(); }
}
function arm() { S.armed = true; }

function link(v) { S.link = !!v; status(S.link ? "SYNC BPM on: the BPM box sets Live's tempo" : "SYNC BPM off: BPM shown only"); }
function run(v) { S.run = !!v; status(S.run ? "SYNC RUN on: Live's transport goes to the OT" : "SYNC RUN off"); }

/** The BPM box was changed by hand. */
function bpm(v) {
  if (!S.armed || !S.link || !song) return;
  song.set("tempo", Math.max(MIN_TEMPO, Math.min(MAX_TEMPO, Number(v))));
}

function onTempo(args) {
  if (args[0] === "tempo") outlet(1, "set", Number(args[1]));
}

function onPlaying(args) {
  if (args[0] !== "is_playing") return;
  var playing = Number(args[1]) === 1;
  if (playing === S.playing) return;
  S.playing = playing;
  if (!playing) pending(null);
  if (!S.armed || !S.run) return;
  if (!playing) bytes([MIDI_STOP]);
  else bytes([songTime() < 1e-3 ? MIDI_START : MIDI_CONTINUE]);
}

/** RESYNC: values now; the restart waits for Live's next bar line. */
function realign() {
  if (!S.armed) return;
  outlet(2, "send");
  if (!S.playing) { bytes([MIDI_STOP]); status("RESYNC: values sent, OT stopped"); return; }
  var barBeats = Number(song.get("signature_numerator")[0]) * 4 / Number(song.get("signature_denominator")[0]);
  pending((Math.floor(songTime() / barBeats) + 1) * barBeats);
  status("RESYNC: values sent, restart on the next bar");
}

function frame() {
  if (S.realignAt === null || !song) return;
  if (songTime() >= S.realignAt) {
    bytes([MIDI_STOP, MIDI_START]);
    pending(null);
    status("RESYNC: OT restarted on the bar");
  }
}

/** Sets (beat) or clears (null) the bar-line restart, and tells the panel whether one is waiting. */
function pending(at) {
  if ((S.realignAt === null) !== (at === null)) outlet(3, "resync", at === null ? 0 : 1);
  S.realignAt = at;
}

function songTime() { return song ? Number(song.get("current_song_time")[0]) : 0; }
function bytes(list) { for (var i = 0; i < list.length; i++) outlet(0, list[i]); }
function status(text) { outlet(3, "set", text); }

if (typeof module !== "undefined") module.exports = { init: init, arm: arm, link: link, run: run, bpm: bpm,
  onTempo: onTempo, onPlaying: onPlaying, realign: realign, frame: frame, S: S,
  _setSong: function (s) { song = s; } };
