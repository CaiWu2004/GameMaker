/// Obj_Dialog - Step  (typewriter effect)
if (array_length(messages) == 0) { instance_destroy(); exit; }

var _str = messages[current_message].msg;
if (current_char < string_length(_str))
{
    current_char += char_speed;
    draw_message = string_copy(_str, 1, floor(current_char));
}