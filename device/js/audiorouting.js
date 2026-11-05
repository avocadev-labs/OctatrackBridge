// audiorouting.js — the shared 20-channel map and its mono/stereo rules (ES5, no Max or Live calls). The data is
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

/** @return the three choices for a source, each {mode, channels, label} ("T1 · 1-2", "T1 L · 1", "T1 R · 2"). */
function audioOptions(key) {
    var s = audioSource(key);
    if (!s) return [];
    return OT_AUDIO.modes.map(function (m) {
        var ch = audioChannels(key, m.key);
        var side = m.key === "left" ? " L" : m.key === "right" ? " R" : "";
        return {mode: m.key, channels: ch, label: s.label + side + " · " + ch.join("-")};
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
