event_inherited();

make_interactable("play Slot Machine", function()
{
    // Remember where the player is standing, so Esc in the slots puts him back here
    if (instance_exists(Player))
    {
        global.spawn_x      = Player.x;
        global.spawn_y      = Player.y;
        global.spawn_sprite = Player.sprite_index;
    }
    room_goto(rm_slot_machine);
}, 80);

