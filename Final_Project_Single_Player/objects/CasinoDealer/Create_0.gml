/// CasinoDealer - Create
event_inherited();

image_speed = 1;

talking = false;            // true while his dialogue box is open

// Draw in front of / behind things based on where his feet are
depth = -y;

// To give one dealer a different name, put  npc_name = "Name"
// in that instance's Creation Code in the Casino room.
// You can also give one dealer different lines there with  dialog = [ ... ];
npc_name = "Dealer";

// A plain string = the dealer says it (his npc_name is shown).
// The last line is the question: F = play, Esc = leave.
dialog = [
    "Welcome to the tables. Feeling lucky tonight?",
    { name: "You", msg: "Always." },
    "Blackjack pays 3 to 2. The house always has the edge, though.",
    "So... want to take a seat and play a hand?",
];

make_interactable("talk to " + npc_name, function()
{
    // 3rd argument runs if the player presses F on the last line
    create_dialog(dialog, id, function()
    {
        // Remember exactly where the player is standing (and which way he faces),
        // so pressing Esc in blackjack puts him back right here
        if (instance_exists(Player))
        {
            global.spawn_x      = Player.x;
            global.spawn_y      = Player.y;
            global.spawn_sprite = Player.sprite_index;
        }
        room_goto(rm_blackjack);
    }, "play");
}, 40);