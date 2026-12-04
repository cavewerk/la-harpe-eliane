// cues.js: the cue bank (ADR 0015).
//
// A cue sets, for all eight voices, the partial amplitudes, voice gain,
// envelope length and slow, and drone on/off. It never touches tuning.
// Storage is a pattrstorage named "cues" that sees only the cue_* pattr
// objects in the main patch (@greedy 2); this script
// drives it and the cue strip in presentation.
//
// Inlet 0: control messages (slot, next, prev, store, delete, lock,
//          glide, name, init)
// Inlet 1: pattrstorage dumpout (slotlist, slotname, ...)
// Inlet 2: glide position 0..1 from a [line]
// Inlet 0 uses "remove" for Delete, since delete is a JavaScript keyword.
// Outlet 0: messages to pattrstorage
// Outlet 1: ramp messages to the [line]
// Outlet 2: UI messages, each starting with a routing word
//           (s1..s8, store, delete, name, status)

autowatch = 1;
inlets = 3;
outlets = 3;

var me = this;

var VOICES = ["bass", "tenor", "alto", "soprano", "alpha", "beta", "gamma", "delta"];
var NSLOTS = 8;

var filled = {};     // slot -> true
var names = {};      // slot -> name
var current = 0;     // last recalled or stored slot, 0 = none
var armed = "";      // "", "store" or "delete"
var locked = 0;
var glidems = 20;
var target = 0;      // slot a running glide is heading for

// pattr names in the main patch, each bound to one control, with the
// interpolation each needs: levels glide, switches jump at the start.
function clients() {
	var c = [];
	for (var i = 0; i < VOICES.length; i++) {
		var v = "cue_" + VOICES[i] + "_";
		c.push([v + "amp", "linear"]);        // mod_<voice>::multislider
		c.push([v + "gain", "linear"]);       // mod_<voice>::slider
		c.push([v + "envlength", "thresh"]);  // lyra_<voice>::env_length
		c.push([v + "envslow", "thresh"]);    // lyra_<voice>::env_slow
		c.push([v + "drone", "thresh"]);      // drone_<voice>
	}
	return c;
}

// Folder holding the project's data/, worked out from this patcher's file.
function dataDir() {
	var p = me.patcher;
	while (p.parentpatcher) p = p.parentpatcher;
	var f = p.filepath;                       // ".../patchers/LivingStringProject.maxpat"
	if (!f) return "";
	var cut = f.lastIndexOf("/patchers/");
	if (cut < 0) return "";
	return f.substring(0, cut) + "/data/";
}

function init() {
	var c = clients();
	for (var i = 0; i < c.length; i++) {
		if (c[i][1] === "thresh") outlet(0, ["interp", c[i][0], "thresh", 0.]);
		else outlet(0, ["interp", c[i][0], "linear"]);
	}
	var d = dataDir();
	post("cues: init, data folder " + (d || "(none)") + "\n");
	if (d) {
		var f = new File(d + "cues.json", "read");
		var exists = f.isopen;
		f.close();
		if (exists) outlet(0, ["read", d + "cues.json"]);
	}
	refresh();
	status(d ? "cues loaded" : "no data folder");
}

// --- UI messages in -------------------------------------------------------

function slot(n) {
	n = Math.floor(n);
	if (n < 1 || n > NSLOTS) return;
	if (armed === "store") {
		disarm();
		if (locked) { status("locked"); show(); return; }
		outlet(0, ["store", n]);
		current = n;
		save("stored " + n);
	} else if (armed === "delete") {
		disarm();
		if (locked) { status("locked"); show(); return; }
		outlet(0, ["delete", n]);
		outlet(0, ["slotname", n]);
		if (current === n) current = 0;
		save("deleted " + n);
	} else {
		go(n);
	}
}

function next() { step(1); }
function prev() { step(-1); }

function step(dir) {
	for (var n = current + dir; n >= 1 && n <= NSLOTS; n += dir) {
		if (filled[n]) { go(n); return; }
	}
	show();   // at an end: nothing to do, keep the strip as it was
}

function store(v) { arm(v ? "store" : ""); }
function remove(v) { arm(v ? "delete" : ""); }

function lock(v) {
	locked = v ? 1 : 0;
	if (locked) disarm();
	status(locked ? "locked" : "unlocked");
}

function glide(ms) { glidems = Math.max(0, ms); }

function name() {
	var a = arrayfromargs(arguments);
	if (a.length && a[0] === "text") a.shift();
	var s = a.join(" ");
	if (!current || !filled[current]) { status("recall or store a cue first"); return; }
	if (locked) { status("locked"); return; }
	if (s.length) outlet(0, ["slotname", current, s]);
	else outlet(0, ["slotname", current]);
	save("named " + current);
}

// --- recall and glide -----------------------------------------------------

function go(n) {
	if (debug) post("cues: recall " + n + " filled " + JSON.stringify(filled) + " glide " + glidems + "\n");
	if (!filled[n]) { status("cue " + n + " is empty"); show(); return; }
	current = n;
	show();
	status("cue " + n + (names[n] ? " " + names[n] : ""));
	if (glidems <= 0) {
		outlet(1, "stop");
		outlet(0, ["recall", n]);
		return;
	}
	// Slot 0 is pattrstorage's scratch slot (never written to file): catch
	// where everything is now, then sweep from there to the cue.
	outlet(1, "stop");
	outlet(0, ["store", 0]);
	target = n;
	outlet(1, 0.);               // jump to the start...
	outlet(1, [1., glidems]);    // ...then ramp to the cue
}

function msg_float(f) {
	if (debug) post("cues: float in" + inlet + " " + f + "\n");
	if (inlet === 2 && target) {
		outlet(0, ["recall", 0, target, f]);
		if (f >= 1.) { if (debug) post("cues: glide done " + target + "\n"); target = 0; }
	}
}

// --- pattrstorage replies (inlet 1) --------------------------------------

function slotlist() {
	if (debug) post("cues: slotlist in" + inlet + " " + arrayfromargs(arguments).join(" ") + "\n");
	if (inlet !== 1) return;
	var a = arrayfromargs(arguments);
	filled = {};
	for (var i = 0; i < a.length; i++) if (a[i] >= 1 && a[i] <= NSLOTS) filled[a[i]] = true;
	names = {};
	for (var n = 1; n <= NSLOTS; n++) outlet(0, ["getslotname", n]);
	show();
}

function slotname(n) {
	if (inlet !== 1 || n === "done") return;
	var a = arrayfromargs(arguments);
	a.shift();
	var s = a.join(" ");
	if (s.length && s.indexOf("(unnamed)") < 0 && s !== "(undefined)") names[n] = s; else delete names[n];
	show();
}

var debug = 0;   // 1 posts every message in and out to the Max console
function anything() {
	if (debug) post("cues: in" + inlet + " " + messagename + " " + arrayfromargs(arguments).join(" ") + "\n");
}

// --- helpers --------------------------------------------------------------

function arm(what) {
	armed = locked ? "" : what;
	if (locked && what) status("locked");
	else if (armed) status("click a slot to " + armed);
	outlet(2, ["store", "set", armed === "store" ? 1 : 0]);
	outlet(2, ["delete", "set", armed === "delete" ? 1 : 0]);
}

function disarm() { arm(""); }

function refresh() { outlet(0, "getslotlist"); }

function save(what) {
	var d = dataDir();
	if (!d) { status(what + ", not saved: no data folder"); refresh(); return; }
	var t = new Date();
	function two(x) { return (x < 10 ? "0" : "") + x; }
	var stamp = t.getFullYear() + two(t.getMonth() + 1) + two(t.getDate()) + "-" +
		two(t.getHours()) + two(t.getMinutes()) + two(t.getSeconds());
	outlet(0, ["write", d + "cue-backups/cues_" + stamp + ".json"]);
	outlet(0, ["write", d + "cues.json"]);
	refresh();
	status(what + ", saved");
}

function show() {
	for (var n = 1; n <= NSLOTS; n++) {
		var label = n + "  " + (filled[n] ? (names[n] || "cue " + n) : "-");
		outlet(2, ["s" + n, "text", label]);
		outlet(2, ["s" + n, "texton", label]);
		outlet(2, ["s" + n, "set", n === current ? 1 : 0]);
	}
	outlet(2, ["name", "set", current && names[current] ? names[current] : ""]);
}

function status(s) { outlet(2, ["status", "set", s]); }
