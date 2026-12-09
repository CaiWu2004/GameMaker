/// Obj_Day_Night - Draw GUI
var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

// "Day X" banner in the middle of the screen (shows in every room)
if (day_banner_timer > 0) {
	var _fps = game_get_speed(gamespeed_fps);
	var _bs  = 5 * (_gw / 1366); // same size in every room
	draw_set_alpha(clamp(day_banner_timer / _fps, 0, 1)); // fades out in the last second
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_colour(c_black);
	draw_text_transformed(_gw / 2 + 4, _gh / 2 + 4, "Day " + string(global.day), _bs, _bs, 0);
	draw_set_colour(c_yellow);
	draw_text_transformed(_gw / 2, _gh / 2, "Day " + string(global.day), _bs, _bs, 0);
	draw_set_alpha(1);
}

// Clock + day (top left in the House, top right everywhere else)
if (show_clock && (array_contains(outdoor_rooms, room) || array_contains(casino_rooms, room) || room == House)) {
	var _h  = floor(time);
	var _m  = floor(frac(time) * 60);
	var _ap = (_h < 12) ? "AM" : "PM";
	var _h12 = _h mod 12; if (_h12 == 0) _h12 = 12;
	var _day_txt  = "Day " + string(global.day);
	var _time_txt = string(_h12) + ":" + string_replace(string_format(_m, 2, 0), " ", "0") + " " + _ap;
	var _txt = _day_txt + "   " + _time_txt;

	// Same size on screen in every room (rooms without a camera have a bigger GUI)
	var _s   = 2 * (_gw / 1366);
	var _pad = 10 * (_gw / 1366);
	var _tw  = string_width(_txt) * _s;
	var _th  = string_height(_txt) * _s;

	// Top left in the House, top right everywhere else
	var _bx = (room == House) ? 20 * (_gw / 1366) : _gw - 20 * (_gw / 1366) - _tw - _pad * 2;
	var _by = 20 * (_gw / 1366);

	// Dark see-through box behind the text
	draw_set_alpha(0.6);
	draw_set_colour(c_black);
	draw_roundrect(_bx, _by, _bx + _tw + _pad * 2, _by + _th + _pad * 2, false);
	draw_set_alpha(1);

	// Text: yellow day, white time
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	var _tx = _bx + _pad;
	var _ty = _by + _pad;
	draw_set_colour(c_yellow);
	draw_text_transformed(_tx, _ty, _day_txt + "   ", _s, _s, 0);
	draw_set_colour(c_white);
	draw_text_transformed(_tx + string_width(_day_txt + "   ") * _s, _ty, _time_txt, _s, _s, 0);
}

// Reset draw settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);
