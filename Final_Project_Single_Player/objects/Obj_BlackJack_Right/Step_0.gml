// Find this table's dealer and show his name in the prompt
dealer = instance_nearest((bbox_left + bbox_right) / 2, bbox_top, CasinoDealer);
if (dealer != noone) interact_prompt = "talk to " + dealer.npc_name;