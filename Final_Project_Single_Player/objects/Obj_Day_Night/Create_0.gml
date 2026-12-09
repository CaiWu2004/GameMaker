/// Obj_Day_Night - Create
// Only keep one (it's persistent, so the time carries between rooms)
if (instance_number(object_index) > 1) { instance_destroy(); exit; }
persistent = true;

// ----- Settings -----
day_length_seconds = 240;    // one full day = 4 real minutes
time               = global.hour; // starting hour comes from scr_day_events (8 = 8 AM)
outdoor_rooms      = [Street]; // rooms that get darker at night (add more if you want)
show_clock         = true;
casino_rooms = [Casino, rm_blackjack, rm_slot_machine]; // rooms where time speeds up
casino_speed = 4;   // 4 = time goes 4x faster in the casino
day_banner_timer = 0; // shows "Day X" in the middle of the screen when a day starts
// --------------------

depth = -10000; // draw in front of every object in the room

var _night = make_colour_rgb(10, 15, 50);
var _dawn  = make_colour_rgb(255, 150, 80);
var _dusk  = make_colour_rgb(255, 100, 60);

// Colour and darkness at each hour; everything in between blends smoothly
keys = [
	{ h: 0,  col: _night,  a: 0.65 },
	{ h: 5,  col: _night,  a: 0.65 },
	{ h: 7,  col: _dawn,   a: 0.25 },  // sunrise
	{ h: 9,  col: c_white, a: 0    },  // full daylight
	{ h: 17, col: c_white, a: 0    },
	{ h: 19, col: _dusk,   a: 0.30 },  // sunset
	{ h: 21, col: _night,  a: 0.65 },
	{ h: 24, col: _night,  a: 0.65 },
];

// Works out the overlay colour/alpha for the current time
get_tint = function() {
	for (var i = 0; i < array_length(keys) - 1; i++) {
		var _a = keys[i], _b = keys[i + 1];
		if (time >= _a.h && time < _b.h) {
			var _t = (time - _a.h) / (_b.h - _a.h);
			return { col: merge_colour(_a.col, _b.col, _t), a: lerp(_a.a, _b.a, _t) };
		}
	}
	return { col: keys[0].col, a: keys[0].a };
}