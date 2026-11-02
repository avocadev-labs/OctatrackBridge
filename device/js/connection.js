// connection.js — is the Octatrack there? Pure rules (ES5, no Max or Live calls); build_bridge.py joins it into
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
