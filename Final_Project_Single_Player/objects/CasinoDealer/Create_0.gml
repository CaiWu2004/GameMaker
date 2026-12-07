/// CasinoDealer - Create
event_inherited();          // Obj_NPC does the name tag, F to talk, dialogue box

// Andrew / Vincent are set in each instance's Creation Code in the Casino room
npc_name = "Dealer";

// The last line is the question: F = play, Esc = leave.
dialog = [
    "Welcome to the tables. Feeling lucky tonight?",
    { name: "You", msg: "Always." },
    "Blackjack pays 3 to 2. The house always has the edge, though.",
    "So... want to take a seat and play a hand?",
];

confirm_text = "play";
on_confirm = function()
{
    // Remember where the player is standing, so Esc in blackjack puts him back here
    if (instance_exists(Player))
    {
        global.spawn_x      = Player.x;
        global.spawn_y      = Player.y;
        global.spawn_sprite = Player.sprite_index;
    }
    room_goto(rm_blackjack);
};