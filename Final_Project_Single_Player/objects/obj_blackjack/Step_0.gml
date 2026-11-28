if (keyboard_check_pressed(vk_escape)) {
    room_goto(Casino);
    exit;
}

if (game_state == "betting") {
    if (keyboard_check_pressed(vk_up)) {
        bet = min(bet + bet_increment, money);
    }
    if (keyboard_check_pressed(vk_down)) {
        bet = max(25, bet - bet_increment);
        bet = min(bet, money);
	}
    if (keyboard_check_pressed(vk_enter)) {
        start_round();
    }
}

else if (game_state == "playing") {
    if (keyboard_check_pressed(ord("H"))) {
        player_hit();
    }

    else if (keyboard_check_pressed(ord("S"))) {
        dealer_turn();
    }
}

else if (game_state == "result") {

    if (keyboard_check_pressed(vk_enter)) {

        player_hand = [];
        dealer_hand = [];

        if (money <= 0) {
            game_state = "gameover";
            message = "You ran out of money!";
        }
        else {
            bet = min(bet, money);
            game_state = "betting";
            message = "Place your bet";
        }
    }
}

if (keyboard_check_pressed(ord("R"))) {
    room_restart();
}