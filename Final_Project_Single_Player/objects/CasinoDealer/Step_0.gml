/// CasinoDealer - Step

// He's talking while his dialogue box is open
talking = instance_exists(Obj_Dialog) && Obj_Dialog.speaker == id;

// Update the prompt text (also picks up a name set in Creation Code)
interact_prompt = "talk to " + npc_name;