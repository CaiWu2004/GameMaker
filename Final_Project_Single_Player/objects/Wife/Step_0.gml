/// Wife - Step

// She's talking while her dialogue box is open
talking = instance_exists(Obj_Dialog) && Obj_Dialog.speaker == id;

// Update the prompt text
interact_prompt = "talk to " + npc_name;

// Show the right sprite
var _want = talking ? Wife_Talking : Wife_Idle;
if (sprite_index != _want)
{
    sprite_index = _want;
    image_index  = 0;
}