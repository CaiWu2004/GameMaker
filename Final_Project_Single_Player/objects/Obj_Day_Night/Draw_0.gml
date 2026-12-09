/// Obj_Day_Night - Draw
if (!array_contains(outdoor_rooms, room)) exit;

var _tint = get_tint();

// Cover what the camera sees (works with or without Obj_Follow_Camera)
var _vx = 0, _vy = 0, _vw = room_width, _vh = room_height;
if (view_enabled && view_visible[0]) {
	var _cam = view_camera[0];
	_vx = camera_get_view_x(_cam);
	_vy = camera_get_view_y(_cam);
	_vw = camera_get_view_width(_cam);
	_vh = camera_get_view_height(_cam);
}

// Darkness / sunset tint
if (_tint.a > 0) {
	draw_set_alpha(_tint.a);
	draw_set_colour(_tint.col);
	draw_rectangle(_vx, _vy, _vx + _vw, _vy + _vh, false);
	draw_set_alpha(1);
}

// Street lamps glow when it gets dark
var _glow = clamp(_tint.a / 0.65, 0, 1);
if (_glow > 0.05) {
	gpu_set_blendmode(bm_add);
	var _light = merge_colour(c_black, make_colour_rgb(255, 200, 120), _glow * 0.6);
	with (Obj_Street_Lamp) {
		var _lx = (bbox_left + bbox_right) / 2;
		var _ly = bbox_top + (bbox_bottom - bbox_top) * 0.15; // near the top of the lamp
		var _r  = (bbox_bottom - bbox_top) * 0.6;
		draw_circle_colour(_lx, _ly, _r, _light, c_black, false);
	}
	gpu_set_blendmode(bm_normal);
}
draw_set_colour(c_white);