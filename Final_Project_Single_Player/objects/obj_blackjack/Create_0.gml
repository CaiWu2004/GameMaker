randomize();

bet = min(100, global.money);
bet_increment = 25;
deck = [];
player_hand = [];
dealer_hand = [];
game_state = "betting";
card_scale = 2;
card_spacing = 110;
message = "Place your bet";

// Create and shuffle the deck
function shuffle_deck() {
    deck = [];

    for (var i = 0; i < 52; i++) {
        array_push(deck, i);
    }

    deck = array_shuffle(deck);
}

// Draw a card from the deck
function draw_card() {
    return array_pop(deck);
}

// Calculate the value of a hand
function hand_value(hand) {
    var total = 0;
    var aces = 0;

    for (var i = 0; i < array_length(hand); i++) {

        var rank = (hand[i] mod 13) + 1;

        if (rank == 1) {
            total += 11;
            aces += 1;
        }
        else if (rank >= 10) {
            total += 10;
        }
        else {
            total += rank;
        }
    }

    // Change Ace from 11 to 1 if needed
    while (total > 21 && aces > 0) {
        total -= 10;
        aces -= 1;
    }

    return total;
}

function end_round(result) {

    if (result == "blackjack") {
        global.money += bet * 2.5;
        message = "Blackjack! You win!";
    }
    else if (result == "win") {
        global.money += bet * 2;
        message = "You win!";
    }
    else if (result == "tie") {
        global.money += bet;
        message = "Push! It's a tie.";
    }
    else {
        message = "You lose!";
    }

    game_state = "result";
}

// Start a new round
function start_round() {

	if (bet > global.money || bet <= 0) {
		message = "Invalid bet!";
		return;
	}

	global.money -= bet;

    shuffle_deck();

    player_hand = [];
    dealer_hand = [];

    array_push(player_hand, draw_card());
    array_push(dealer_hand, draw_card());

    array_push(player_hand, draw_card());
    array_push(dealer_hand, draw_card());

    game_state = "playing";
    message = "Hit or Stand?";

    var player_total = hand_value(player_hand);
    var dealer_total = hand_value(dealer_hand);

    if (player_total == 21 && dealer_total == 21) {
        end_round("tie");
    }
    else if (player_total == 21) {
        end_round("blackjack");
    }
    else if (dealer_total == 21) {
        end_round("lose");
    }
}

function player_hit() {

    array_push(player_hand, draw_card());

    if (hand_value(player_hand) > 21) {
        end_round("lose");
        message = "Bust! You went over 21.";
    }
    else if (hand_value(player_hand) == 21) {
        dealer_turn();
    }
}

function dealer_turn() {

    while (hand_value(dealer_hand) < 17) {
        array_push(dealer_hand, draw_card());
    }

    var player_total = hand_value(player_hand);
    var dealer_total = hand_value(dealer_hand);

    if (dealer_total > 21) {
        end_round("win");
        message = "Dealer busts! You win!";
    }
    else if (player_total > dealer_total) {
        end_round("win");
    }
    else if (player_total < dealer_total) {
        end_round("lose");
    }
    else {
        end_round("tie");
    }
}