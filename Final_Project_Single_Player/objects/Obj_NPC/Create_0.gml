//Make this a parent of npc and than in its creation code add an npc_name = "..." an a dialog = ["...'] for the dialog box. With this you can customize the dialogue for each character



event_inherited()

image_speed = 1
depth = -y

npc_name = "Stranger"
dialog = [ "..." ]
dialog_repeat = undefined
on_confirm = undefined
confirm_text = "yes"
idle_sprite = sprite_index
talk_sprite = -1
show_name = true
talking = false
talk_count = 0

make_interactable(" talk to " + npc_name, function(){
	var _lines = dialog;
	if (talk_count > 0 && dialog_repeat != undefined) _lines = dialog_repeat
	talk_count++
	create_dialog(_lines, id, on_confirm, confirm_text )
}, 40)