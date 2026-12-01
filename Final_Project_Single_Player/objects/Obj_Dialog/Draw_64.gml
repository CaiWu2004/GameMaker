/// Obj_Dialog - Draw GUI  (box along the bottom of the screen)
if (array_length(messages) == 0) exit;

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

var _margin = 24;
var _pad    = 20;
var _box_x1 = _margin;
var _box_x2 = _gw - _margin;
var _box_y1 = _gh * 0.70;
var _box_y2 = _gh - _margin;

// Box
draw_set_alpha(0.85);
draw_set_colour(c_black);
draw_roundrect_ext(_box_x1, _box_y1, _box_x2, _box_y2, 16, 16, false);
draw_set_alpha(1);
draw_set_colour(c_white);
draw_roundrect_ext(_box_x1, _box_y1, _box_x2, _box_y2, 16, 16, true);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

var _tx = _box_x1 + _pad;
var _ty = _box_y1 + _pad;

// Speaker's name
var _name = messages[current_message].name;
if (_name != "")
{
    draw_set_colour(dialog_name_color(_name));
    draw_text_transformed(_tx, _ty, _name, 2, 2, 0);
    _ty += string_height(_name) * 2 + 8;
}

// The line, wrapped to fit the box
var _scale = 1.75;
var _wrap  = (_box_x2 - _box_x1 - _pad * 2) / _scale;
draw_set_colour(c_white);
draw_text_ext_transformed(_tx, _ty, draw_message, -1, _wrap, _scale, _scale, 0);

// "F" hint once the line has finished typing (blinks)
if (current_char >= string_length(messages[current_message].msg)
&&  (current_time div 400) mod 2 == 0)
{
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);
    draw_set_colour(c_yellow);
    var _hint;
    if (current_message < array_length(messages) - 1) _hint = "F >";
    else if (on_confirm != undefined)                   _hint = "F  " + confirm_text + "     ESC  leave";
    else                                                _hint = "F  close";
    draw_text_transformed(_box_x2 - _pad, _box_y2 - _pad / 2, _hint, 1.5, 1.5, 0);
}

// Reset
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);