/// scr_day_events
// These run once when the game starts, so they exist in every room
global.day  = 1;   // Day 1, Day 2, Day 3...
global.hour = 9;   // current hour (0-24), kept updated by Obj_Day_Night
global.money = 10000; // starting money (shared by blackjack and slots)

// Remembers which day each message was last shown (so each shows once per day)
global.morning_msg_day = 0;
global.go_home_msg_day = 0;

// true between 9 PM and 5 AM
function is_night() {
	return (global.hour >= 21 || global.hour < 5);
}

// Runs ONCE at midnight when a new day starts (add day-specific events here later)
function on_new_day(_day) {
	// example:
	// if (_day == 3) say("Rent is due today.");
}

// The player says one line
function say(_msg) {
	create_dialog([ { name: "You", msg: _msg } ]);
}

// Turns an hour like 0 or 9.5 into "12 AM" or "9 AM"
function hour_text(_hour) {
	var _h   = floor(_hour);
	var _ap  = (_h < 12) ? "AM" : "PM";
	var _h12 = _h mod 12;
	if (_h12 == 0) _h12 = 12;
	return string(_h12) + " " + _ap;
}

// Runs every step from Obj_Day_Night
function check_time_events() {
	// Wait until any open dialogue box is closed
	if (instance_exists(Obj_Dialog)) return;

	var _h = global.hour;

	// 9 AM - 10 AM, in the House (every day, including day 1)
	if (_h >= 9 && _h < 11 && room == House && global.morning_msg_day != global.day) {
		global.morning_msg_day = global.day;
		say("It's " + hour_text(_h) + ", it's morning. I should find my wife.");
		return;
	}

	// 12 AM - 2 AM, in the casino (every day)
	var _in_casino = (room == Casino || room == rm_blackjack || room == rm_slot_machine);
	if (_h < 3 && _in_casino && global.go_home_msg_day != global.day) {
		global.go_home_msg_day = global.day;
		say("Look at the time, it's " + hour_text(_h) + " already. I should head home.");
	}
}