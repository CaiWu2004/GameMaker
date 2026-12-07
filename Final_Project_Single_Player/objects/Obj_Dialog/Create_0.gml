/// Obj_Dialog - Create
// Made by create_dialog(). Obj_Interact_Manager sends F and Esc presses here.

messages        = [];        // array of { name, msg }
current_message = 0;         // which line we're on
current_char    = 0;         // how many letters are showing (typewriter)
draw_message    = "";        // the part of the line drawn so far
char_speed      = global.dialog_style.char_speed; // letters per step (set in src_dialog)
speaker         = noone;     // who we're talking to
on_confirm      = undefined; // function to run on F at the last line (optional)
confirm_text    = "yes";     // word shown after F on the last line

/// Called by Obj_Interact_Manager when F is pressed
advance = function()
{
    var _str = messages[current_message].msg;

    // Still typing -> show the whole line straight away
    if (current_char < string_length(_str))
    {
        current_char = string_length(_str);
        draw_message = _str;
        return;
    }

    // Last line finished -> close the box, and run on_confirm if there is one
    if (current_message >= array_length(messages) - 1)
    {
        var _action = on_confirm;
        instance_destroy();
        if (_action != undefined) _action();
        return;
    }

    // Otherwise go to the next line
    current_message++;
    current_char = 0;
    draw_message = "";
}

/// Called by Obj_Interact_Manager when Esc is pressed: leave without doing anything
close = function()
{
    instance_destroy();
}