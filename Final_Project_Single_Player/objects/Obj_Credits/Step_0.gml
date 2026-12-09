/// Obj_Credits - Step

var _fast = keyboard_check(vk_space) || keyboard_check(vk_down);
var _back = keyboard_check(vk_up);

if (timer > 0) {
	timer--;
	if (_fast) timer = 0; // skip the title pause
}
else if (!finished) {
	scroll += _fast ? fast_speed : scroll_speed;
}

// Scroll back up / mouse wheel
if (_back) scroll -= fast_speed;
if (mouse_wheel_up())   scroll -= 40;
if (mouse_wheel_down()) scroll += 40;

scroll   = clamp(scroll, 0, end_scroll);
finished = (scroll >= end_scroll);

// R - replay the credits from the top
if (keyboard_check_pressed(ord("R"))) {
	scroll = 0;
	timer  = start_delay;
}

// Enter / Escape - back to the title screen
if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_escape)) {
	if (room_exists(Home)) room_goto(Home);
}