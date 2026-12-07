/// Wife - Create
event_inherited();          // Obj_NPC does the name tag, F to talk, dialogue box

npc_name    = "Wife";
idle_sprite = Wife_Idle;
talk_sprite = Wife_Talking; // swaps while she's talking

// A plain string = she says it.  { name: "You", msg: "..." } = someone else says it.
dialog = [
    "You're up early. Where are you off to?",
    { name: "You", msg: "Just heading out for a bit." },
    "Not the casino again... We still haven't paid this month's rent.",
    { name: "You", msg: "I know, I know. I'll be back soon." },
    "Please. Just come home with something left in your pocket.",
];

// What she says if you talk to her again
dialog_repeat = [
    "Still here? Go on, then. Be careful.",
];