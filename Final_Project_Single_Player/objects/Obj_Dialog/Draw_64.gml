/// Obj_Dialog - Draw GUI  (box along the bottom of the screen)
// All sizes and colours come from global.dialog_style in the src_dialog script.
if (array_length(messages) == 0) exit;

var _st = global.dialog_style;
if (_st.font != -1) draw_set_font(_st.font);

var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

var _box_x1 = _st.margin;
var _box_x2 = _gw - _st.margin;
var _box_y1 = _gh * _st.box_top;
var _box_y2 = _gh - _st.margin;
var _pad    = _st.padding;

// Box
draw_set_alpha(_st.box_alpha);
draw_set_colour(_st.box_colour);
draw_roundrect_ext(_box_x1, _box_y1, _box_x2, _box_y2, 16, 16, false);
draw_set_alpha(1);
draw_set_colour(_st.border_colour);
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
    draw_text_transformed(_tx, _ty, _name, _st.name_scale, _st.name_scale, 0);
    _ty += string_height(_name) * _st.name_scale + 8;
}

// The line, wrapped to fit the box
var _wrap = (_box_x2 - _box_x1 - _pad * 2) / _st.text_scale;
draw_set_colour(_st.text_colour);
draw_text_ext_transformed(_tx, _ty, draw_message, -1, _wrap, _st.text_scale, _st.text_scale, 0);

// "F" hint once the line has finished typing (blinks)
if (current_char >= string_length(messages[current_message].msg)
&&  (current_time div 400) mod 2 == 0)
{
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);
    draw_set_colour(_st.hint_colour);
    var _hint;
    if (current_message < array_length(messages) - 1) _hint = "F >";
    else if (on_confirm != undefined)                   _hint = "F  " + confirm_text + "     ESC  leave";
    else                                                _hint = "F  close";
    draw_text_transformed(_box_x2 - _pad, _box_y2 - _pad / 2, _hint, 1.5, 1.5, 0);
}

// Reset
draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);