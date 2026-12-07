/// Obj_NPC - Draw End  (name tag above the head, always on top)
if (!show_name) exit;

var _tag_y = y - sprite_height + 20;       // just above the head
var _scale = 1.5;
var _tw = string_width(npc_name) * _scale;
var _th = string_height(npc_name) * _scale;
var _pad = 6;

draw_set_alpha(0.75);
draw_set_colour(c_black);
draw_roundrect_ext(x - _tw / 2 - _pad, _tag_y - _th - _pad,
                   x + _tw / 2 + _pad, _tag_y + _pad / 2, 10, 10, false);
draw_set_alpha(1);

draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_set_colour(c_white);
draw_text_transformed(x, _tag_y, npc_name, _scale, _scale, 0);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);