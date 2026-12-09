// Do not display HUD in minigames or menus
if (room == rm_blackjack || room == rm_slot_machine || room == Home || room == Credit) {
    exit;
}

var _gw  = display_get_gui_width();
var _k   = _gw / 1366;          // same size in every room
var _s   = 2 * _k;
var _pad = 10 * _k;

var _txt = "Money: $" + string(global.money);
var _tw  = string_width(_txt) * _s;
var _th  = string_height(_txt) * _s;

// Top right, under the day/time clock
var _bx2 = _gw - 20 * _k;
var _bx1 = _bx2 - _tw - _pad * 2;
var _by1 = 90 * _k;
var _by2 = _by1 + _th + _pad * 2;

// Dark see-through box
draw_set_alpha(0.6);
draw_set_color(c_black);
draw_roundrect(_bx1, _by1, _bx2, _by2, false);

// Money text
draw_set_alpha(1);
draw_set_color(c_yellow);
draw_set_halign(fa_right);
draw_set_valign(fa_top);
draw_text_transformed(_bx2 - _pad, _by1 + _pad, _txt, _s, _s, 0);

// Reset drawing settings
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);