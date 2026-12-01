/// Wife - Create
event_inherited();

sprite_index = Wife_Idle;
image_speed  = 1;

talking     = false;   // true while her dialogue box is open

// Draw in front of / behind things based on where her feet are
depth = -y;

npc_name = "Wife";

// What she says. A plain string = she says it.
// { name: "You", msg: "..." } = someone else says it.
dialog = [
    "You're up early. Where are you off to?",
    { name: "You", msg: "Just heading out for a bit." },
    "Not the casino again... We still haven't paid this month's rent.",
    { name: "You", msg: "I know, I know. I'll be back soon." },
    "Please. Just come home with something left in your pocket.",
];

make_interactable("talk to " + npc_name, function()
{
    create_dialog(dialog, id);
}, 40);