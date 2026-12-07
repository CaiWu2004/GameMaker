/// Obj_NPC - Step

// Talking while this NPC's dialogue box is open
talking = instance_exists(Obj_Dialog) && Obj_Dialog.speaker == id;

// Prompt text (picks up npc_name set in Creation Code)
interact_prompt = "talk to " + npc_name;

// Swap to the talking sprite if this NPC has one
if (talk_sprite != -1)
{
    var _want = talking ? talk_sprite : idle_sprite;
    if (sprite_index != _want)
    {
        sprite_index = _want;
        image_index  = 0;
    }
}