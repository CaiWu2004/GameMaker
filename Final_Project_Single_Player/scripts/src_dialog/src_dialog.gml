/// scr_dialog
// Dialogue system based on GameMaker's "Make Your First RPG" tutorial,
// changed to use F (through Obj_Interact_Manager) instead of Space.

// Colour of each speaker's name in the box. Names not listed use c_yellow.
global.char_colors = {
    "You":     c_aqua,
    "Wife":    c_fuchsia,
    "Andrew":  c_orange,
    "Vincent": c_orange,
    "Dealer":  c_orange,
};

/// Open a dialogue box.
/// _messages: array of lines. Each line is either
///     { name: "Wife", msg: "Hello" }   (someone speaking)
///  or "Hello"                          (the speaker's npc_name is used)
/// _speaker: the instance being talked to (or noone)
/// _on_confirm: (optional) function to run if the player presses F on the
///              last line. Then the last line shows "F play   ESC leave".
/// _confirm_text: (optional) word shown after F on the last line
function create_dialog(_messages, _speaker = noone, _on_confirm = undefined, _confirm_text = "yes")
{
    if (instance_exists(Obj_Dialog)) return;   // only one box at a time
    if (array_length(_messages) == 0) return;

    // Turn plain strings into { name, msg } using the speaker's name
    var _default_name = "";
    if (_speaker != noone && instance_exists(_speaker)
    &&  variable_instance_exists(_speaker, "npc_name"))
    {
        _default_name = _speaker.npc_name;
    }

    var _list = [];
    for (var i = 0; i < array_length(_messages); i++)
    {
        var _m = _messages[i];
        if (is_string(_m)) _m = { name: _default_name, msg: _m };
        array_push(_list, _m);
    }

    var _inst = instance_create_depth(0, 0, -10000, Obj_Dialog);
    _inst.messages        = _list;
    _inst.speaker         = _speaker;
    _inst.current_message = 0;
    _inst.current_char    = 0;
    _inst.draw_message    = "";
    _inst.on_confirm      = _on_confirm;
    _inst.confirm_text    = _confirm_text;
}

/// True while a dialogue box is on screen
function dialog_is_open()
{
    return instance_exists(Obj_Dialog);
}

/// Colour for a speaker's name
function dialog_name_color(_name)
{
    if (variable_struct_exists(global.char_colors, _name)) return global.char_colors[$ _name];
    return c_yellow;
}