/// Obj_Credits - Draw
// Every line is centred on x; the roll moves up through the centre of the room.

draw_set_font(-1);
draw_set_halign(fa_center);
draw_set_valign(fa_top);

// The first line starts centred in the room
var _top = y - lines[0].h / 2 - scroll;

for (var i = 0; i < array_length(lines); i++) {
	var _l  = lines[i];
	var _ly = _top + _l.yoff;

	// Skip lines that are off screen
	if (_ly + _l.h < 0) continue;
	if (_ly > room_height) break;

	// Fade out near the top and bottom of the room
	var _mid = _ly + _l.h / 2;
	draw_set_alpha(clamp(min(_mid, room_height - _mid) / fade_size, 0, 1));

	var _w = text_width / _l.scale;
	draw_set_colour(c_black); // shadow
	draw_text_ext_transformed(x + 2, _ly + 2, _l.text, line_sep, _w, _l.scale, _l.scale, 0);
	draw_set_colour(_l.col);
	draw_text_ext_transformed(x, _ly, _l.text, line_sep, _w, _l.scale, _l.scale, 0);
}
draw_set_alpha(1);

// Controls hint at the bottom
draw_set_valign(fa_bottom);
draw_set_colour(c_gray);
var _hint = finished
	? "Enter - Back to Title     R - Replay"
	: "Hold Space - Fast Forward     Up - Scroll Back     Enter - Back to Title";
draw_text(x, room_height - 10, _hint);

// Reset draw settings
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);