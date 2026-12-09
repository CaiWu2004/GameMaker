/// Obj_Day_Night - Step
// Time runs faster inside the casino
var _speed = array_contains(casino_rooms, room) ? casino_speed : 1;

// Move the clock forward
time += (24 / (day_length_seconds * game_get_speed(gamespeed_fps))) * _speed;

// Hold T to fast-forward time (for testing - delete when done)
if (keyboard_check(ord("T"))) time += 0.05;

// Midnight -> new day
if (time >= 24) {
	time -= 24;
	global.day += 1;
	day_banner_timer = game_get_speed(gamespeed_fps) * 3; // show banner for 3 sec
	on_new_day(global.day);
}

global.hour = time; // so other objects can check the time
check_time_events();

if (day_banner_timer > 0) day_banner_timer--;