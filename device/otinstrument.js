var OT_AUDIO_SPEC = {"version": 1, "about": "The Octatrack MKII's 20 USB audio channels under OCTABAM1 (one CoreAudio input device, 44.1 kHz). Each pair is fixed: its left channel is odd and its right channel is left + 1. No pair ever crosses a boundary (2-3, 4-5 ...). T1-T8 are PRE taps: post AMP/FX/scene locks, pre LEVEL/mute/crossfader/MAIN. Every app (Octatrack.app, AVO ROUTE, the M4L devices) must use this file's numbering.", "device": {"name": "Elektron Octatrack DPS-1", "channels": 20, "sampleRate": 44100}, "modes": [{"key": "stereo", "label": "STEREO"}, {"key": "left", "label": "MONO L"}, {"key": "right", "label": "MONO R"}], "sources": [{"key": "t1", "label": "T1", "left": 1, "tap": "pre"}, {"key": "t2", "label": "T2", "left": 3, "tap": "pre"}, {"key": "t3", "label": "T3", "left": 5, "tap": "pre"}, {"key": "t4", "label": "T4", "left": 7, "tap": "pre"}, {"key": "t5", "label": "T5", "left": 9, "tap": "pre"}, {"key": "t6", "label": "T6", "left": 11, "tap": "pre"}, {"key": "t7", "label": "T7", "left": 13, "tap": "pre"}, {"key": "t8", "label": "T8", "left": 15, "tap": "pre"}, {"key": "main", "label": "MAIN", "left": 17, "tap": "main"}, {"key": "cue", "label": "CUE", "left": 19, "tap": "cue"}]};

// audiorouting.js \u2014 the shared 20-channel map and its mono/stereo rules (ES5, no Max or Live calls). The data is
// shared/ot_audio_routing.json: node requires it; build_instrument.py writes it into the joined script as OT_AUDIO_SPEC.
// A choice is {source, mode}; its channels are derived, so an invalid pair (2-3, 8-9 ...) cannot be expressed.

var OT_AUDIO = typeof OT_AUDIO_SPEC !== "undefined" ? OT_AUDIO_SPEC : require("../../shared/ot_audio_routing.json");

/** @param key  a source key ("t1" ... "main", "cue"). @return its source entry, or null. */
function audioSource(key) {
    for (var i = 0; i < OT_AUDIO.sources.length; i++) if (OT_AUDIO.sources[i].key === key) return OT_AUDIO.sources[i];
    return null;
}

/**
 * The OT channels (1-based) a choice plays.
 * @param key   source key
 * @param mode  "stereo", "left" or "right"
 * @return [left, right] for stereo, [n] for mono, [] for an unknown source or mode
 */
function audioChannels(key, mode) {
    var s = audioSource(key);
    if (!s) return [];
    if (mode === "stereo") return [s.left, s.left + 1];
    if (mode === "left") return [s.left];
    if (mode === "right") return [s.left + 1];
    return [];
}

/** @return true when a and b (1-based) form one of the ten fixed pairs (1-2, 3-4 ... 19-20). */
function isValidPair(a, b) {
    return a % 2 === 1 && b === a + 1 && a >= 1 && b <= OT_AUDIO.device.channels;
}

/** @return the three choices for a source, each {mode, channels, label} ("T1 \u00b7 1-2", "T1 L \u00b7 1", "T1 R \u00b7 2"). */
function audioOptions(key) {
    var s = audioSource(key);
    if (!s) return [];
    return OT_AUDIO.modes.map(function (m) {
        var ch = audioChannels(key, m.key);
        var side = m.key === "left" ? " L" : m.key === "right" ? " R" : "";
        return {mode: m.key, channels: ch, label: s.label + side + " \u00b7 " + ch.join("-")};
    });
}

/**
 * Live's name for an input channel choice. Live numbers the inputs of its audio device ("1/2" stereo, "1" mono);
 * when the OT sits in an aggregate after another interface, its channels start after that interface's inputs.
 * @param channels  from audioChannels
 * @param offset    how many inputs come before the OT's channel 1 in Live's input device (0 = Live uses the OT)
 * @return e.g. "21/22", or "" for no channels
 */
function liveInputName(channels, offset) {
    return channels.map(function (c) { return c + offset; }).join("/");
}

/**
 * Which other claims play any of the same OT channels (a stereo T1 and a mono T1 L both play channel 1).
 * @param mine    {id, channels}
 * @param others  [{id, channels, where}]
 * @return the clashing claims, never mine itself
 */
function audioClashes(mine, others) {
    return others.filter(function (o) {
        if (o.id === mine.id) return false;
        for (var i = 0; i < o.channels.length; i++) if (mine.channels.indexOf(o.channels[i]) >= 0) return true;
        return false;
    });
}

if (typeof module !== "undefined") {
    module.exports = {OT_AUDIO: OT_AUDIO, audioSource: audioSource, audioChannels: audioChannels,
        isValidPair: isValidPair, audioOptions: audioOptions, liveInputName: liveInputName, audioClashes: audioClashes};
}

// connection.js \u2014 is the Octatrack there? Pure rules (ES5, no Max or Live calls); build_bridge.py joins it into
// otcore.js and node tests require it directly.
// The OCTABAM1 USB module gives the unit its own CoreMIDI port, "Elektron Octatrack DPS-1" (listed 2026-11-02), which
// exists only while the unit is powered and plugged in. A unit on DIN through another interface ("USB MIDI Device")
// has no port of its own, so a CC or Program Change heard from it in the last RX_ALIVE_MS also counts. The port lists
// come from Max's [midiinfo] and, should Max list nothing inside Live, from the track's Live routing choices.

var UNIT_PORT = /octatrack/i;
var RX_ALIVE_MS = 4000;

/** @param name  a MIDI port's name. @return true when it is the Octatrack's own USB port. */
function isUnitPort(name) {
    return UNIT_PORT.test(String(name));
}

/**
 * The display names in a Live API routing-types property (Track.available_input_routing_types and _output_).
 * @param raw  what LiveAPI.get returns: a JSON string, or an array holding one (Max's js wraps it)
 * @return the names, or [] when raw is missing or unreadable
 */
function routingNames(raw) {
    var textValue = raw instanceof Array ? raw.join(" ") : String(raw === undefined || raw === null ? "" : raw);
    var names = [];
    var re = /"display_name"\s*:\s*"((?:[^"\\]|\\.)*)"/g;
    var m;
    while ((m = re.exec(textValue)) !== null) names.push(m[1]);
    return names;
}

/**
 * Max's own port list (midiinfo) is the authority whenever it lists anything; Live's routing lists are the fallback
 * for a Max that sees no MIDI system inside Live (Live may also keep naming a port it lost).
 * @param maxPorts   port names from [midiinfo], inputs and outputs
 * @param livePorts  port names from this track's Live routing lists
 * @param rxAgeMs    milliseconds since the unit last sent a CC / Program Change
 * @return 1 when the Octatrack is connected, else 0
 */
function unitConnected(maxPorts, livePorts, rxAgeMs) {
    if (rxAgeMs < RX_ALIVE_MS) return 1;
    var ports = maxPorts.length ? maxPorts : livePorts;
    for (var i = 0; i < ports.length; i++) if (isUnitPort(ports[i])) return 1;
    return 0;
}

if (typeof module !== "undefined") {
    module.exports = {UNIT_PORT: UNIT_PORT, RX_ALIVE_MS: RX_ALIVE_MS, isUnitPort: isUnitPort,
        routingNames: routingNames, unitConnected: unitConnected};
}

// instrument.js \u2014 OT Instrument: one Octatrack output as a Live instrument (ES5; joined after audiorouting.js and
// connection.js into otinstrument.js). The device is a MIDI effect in front of Live's External Instrument, which owns
// MIDI out, audio return and latency compensation. This script:
//   - moves channel-voice MIDI onto the chosen MIDI CH (the unit's TRIG CH for that track, or AUTO)
//   - claims its OT channels on the set-wide bus otinst.claims so two instances never play the same channel twice;
//     the older claim keeps the channel, the newer one reports CLASH and leaves its External Instrument alone
//   - asks Live to set the next External Instrument's Audio From; when Live refuses, says what to pick by hand
// Inlet 0 messages: source <0-9> | mode <0-2> | channel <1-16> | offset <n> | init | portscan, port <name>, portsdone
//                   | claim <id> <since> <source> <mode> <where\u2026> | bye <id> | who
// Inlet 1: MIDI bytes from [midiin].  Outlets: 0 MIDI bytes, 1 status text, 2 the claims bus.

inlets = 2;
outlets = 3;

var EXTERNAL_INSTRUMENT = "ProxyInstrumentDevice";   // Live's class_name for External Instrument
var CLAIM_TTL_MS = 5000;                             // 2.5 heartbeats: a deleted instance stops clashing after this
var me = {id: String(Math.floor(Math.random() * 1e9)), since: 0, source: 0, mode: 0, channel: 1, offset: 0};
var claims = {};                                     // other instances' claims, by id
var scanned = [];
var connected = 0;
var applied = "";                                    // "live" when Live took the routing, else "" (by hand)
var started = false;

/**
 * Moves a channel-voice status byte (0x80-0xEF) onto channel; data, system and realtime bytes pass unchanged.
 * @param b        one MIDI byte
 * @param channel  1-16
 * @return the byte to send
 */
function rechannel(b, channel) {
    return b >= 0x80 && b < 0xF0 ? (b & 0xF0) | (channel - 1) : b;
}

/** @return the choice as {key, mode, channels} from the stored indices. */
function choice(c) {
    var key = OT_AUDIO.sources[c.source].key, mode = OT_AUDIO.modes[c.mode].key;
    return {key: key, mode: mode, channels: audioChannels(key, mode)};
}

/** @return the other claims playing any of my channels that I must yield to (older, or same age and smaller id). */
function blockers() {
    var mine = {id: me.id, channels: choice(me).channels};
    var others = Object.keys(claims).map(function (id) { return claims[id]; });
    return audioClashes(mine, others).filter(function (o) {
        return o.since < me.since || (o.since === me.since && o.id < me.id);
    });
}

/** The one-line status: connection, the input to use, and whether Live took it. */
function statusText() {
    if (!connected) return "OCTATRACK NOT CONNECTED";
    var c = choice(me), input = "OT " + c.channels.join("-") + " = Live in " + liveInputName(c.channels, me.offset);
    var b = blockers();
    if (b.length) return "CLASH: " + input + " already on " + b[0].where;
    return input + (applied === "live" ? "  \u2713 SET" : "  \u2192 set Audio From by hand");
}

function report() { outlet(1, "set", statusText()); }

function announce() {
    var c = choice(me);
    outlet(2, "claim", me.id, me.since, c.key, c.mode, trackName());
}

function changed() {
    if (!started) return;
    applied = blockers().length ? "" : applyRouting();
    announce();
    report();
}

function source(i) { me.source = Math.max(0, Math.min(OT_AUDIO.sources.length - 1, i)); changed(); }
function mode(i) { me.mode = Math.max(0, Math.min(OT_AUDIO.modes.length - 1, i)); changed(); }
function channel(n) { me.channel = Math.max(1, Math.min(16, n)); }
function offset(n) { me.offset = Math.max(0, n); changed(); }

/** After load (live.thisdevice): the stored params have arrived, so claim and route now, and ask who else is here. */
function init() {
    started = true;
    me.since = new Date().getTime();
    outlet(2, "who");
    changed();
}

/** One MIDI byte from [midiin]. */
function msg_int(b) {
    if (inlet === 1) outlet(0, rechannel(b, me.channel));
}

function claim(id, since, key, modeKey) {
    if (String(id) === me.id) return;
    var where = arrayfromargs(arguments).slice(4).join(" ") || "another track";
    var c = {id: String(id), since: since, channels: audioChannels(key, modeKey), where: where, seenAt: new Date().getTime()};
    var old = claims[c.id];
    claims[c.id] = c;
    if (!old || old.since !== c.since || old.channels.join() !== c.channels.join() || old.where !== where) changed();
}

function bye(id) { delete claims[String(id)]; changed(); }
function who() { if (started) announce(); }
function notifydeleted() { outlet(2, "bye", me.id); }

function portscan() { scanned = []; }
function port() { scanned.push(arrayfromargs(arguments).join(" ")); }
/** End of a port scan (every POLL_MS): the heartbeat. Re-announce, forget claims not heard for CLAIM_TTL_MS. */
function portsdone() {
    var now = unitConnected(scanned, [], Infinity), t = new Date().getTime(), dropped = false;
    Object.keys(claims).forEach(function (id) {
        if (t - claims[id].seenAt > CLAIM_TTL_MS) { delete claims[id]; dropped = true; }
    });
    if (started) announce();
    if (dropped) changed();
    if (now !== connected) { connected = now; report(); }
}

// ------------------------------------------------------------------ Live: track name and the External Instrument

function trackName() {
    try {
        var t = new LiveAPI("this_device canonical_parent");
        return String(t.get("name"));
    } catch (e) {
        return "another track";
    }
}

/**
 * Finds the first External Instrument after this device in the same chain and sets its first audio input channel
 * to the one named liveInputName(...). Live's object model may not expose External Instrument routing (unverified on
 * Live 12): any refusal returns "" and the status asks for the choice by hand instead.
 * @return "live" when Live accepted the routing, else ""
 */
function applyRouting() {
    try {
        var parent = new LiveAPI("this_device canonical_parent");
        var mine = new LiveAPI("this_device").id;
        var ids = parent.get("devices").filter(function (x) { return x !== "id"; }).map(String);
        for (var i = ids.indexOf(String(mine)) + 1; i > 0 && i < ids.length; i++) {
            var dev = new LiveAPI("id " + ids[i]);
            if (String(dev.get("class_name")) !== EXTERNAL_INSTRUMENT) continue;
            var io = new LiveAPI(dev.unquotedpath + " audio_inputs 0");
            var want = liveInputName(choice(me).channels, me.offset);
            var picked = routingPick(io.get("available_routing_channels"), want);
            if (picked === null) return "";
            io.set("routing_channel", picked);
            return "live";
        }
    } catch (e) {
        post("OT Instrument: Live refused the routing: " + e + "\n");
    }
    return "";
}

/**
 * @param raw   a DeviceIO available_routing_channels value (JSON, maybe wrapped in an array)
 * @param want  the display name to find ("1/2", "21")
 * @return the matching routing dict as JSON text, or null
 */
function routingPick(raw, want) {
    var text = raw instanceof Array ? raw.join(" ") : String(raw);
    var list;
    try { list = JSON.parse(text).available_routing_channels || []; } catch (e) { return null; }
    for (var i = 0; i < list.length; i++) if (list[i].display_name === want) return JSON.stringify(list[i]);
    return null;
}
