// Inherit the parent event
event_inherited();

// The dealer stands behind this table, so the player can never get close
// enough to him. Pressing F at the table talks to this table's dealer instead.
dealer = noone;   // set in Step (nearest CasinoDealer)

make_interactable("talk to the dealer", function()
{
    if (instance_exists(dealer)) dealer.on_interact();
}, 40);

