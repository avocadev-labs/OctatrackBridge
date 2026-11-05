// instrument.js — OT Instrument: one Octatrack output as a Live instrument (ES5; joined after audiorouting.js and
// connection.js into otinstrument.js). The device is a MIDI effect in front of Live's External Instrument, which owns
// MIDI out, audio return and latency compensation. This script:
//   - moves channel-voice MIDI onto the chosen MIDI CH (the unit's TRIG CH for that track, or AUTO)
//   - claims its OT channels on the set-wide bus otinst.claims so two instances never play the same channel twice;
//     the older claim keeps the channel, the newer one reports CLASH and leaves its External Instrument alone
//   - asks Live to set the next External Instrument's Audio From; when Live refuses, says what to pick by hand
// Inlet 0 messages: source <0-9> | mode <0-2> | channel <1-16> | offset <n> | init | portscan, port <name>, portsdone
//                   | claim <id> <since> <source> <mode> <where…> | bye <id> | who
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
    return input + (applied === "live" ? "  ✓ SET" : "  → set Audio From by hand");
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
