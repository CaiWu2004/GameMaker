if (keyboard_check_pressed(vk_escape)) {
    room_goto(Casino);
    exit;
}


// Betting phase
if (game_state == "betting") {

    if (keyboard_check_pressed(vk_up)) {
        bet = min(bet + bet_increment, global.money);
    }

    if (keyboard_check_pressed(vk_down)) {
        bet = max(25, bet - bet_increment);
        bet = min(bet, global.money);
    }

    if (keyboard_check_pressed(vk_enter)) {
        start_round();
    }
}


// Playing phase
else if (game_state == "playing") {

    if (keyboard_check_pressed(ord("H"))) {
        player_hit();
    }

    else if (keyboard_check_pressed(ord("S"))) {
        dealer_turn();
    }
}


// Result phase
else if (game_state == "result") {

    if (keyboard_check_pressed(vk_enter)) {

        player_hand = [];
        dealer_hand = [];

        if (global.money <= 0) {
            game_state = "gameover";
            message = "You ran out of money!";
        }
        else {
            bet = min(bet, global.money);
            game_state = "betting";
            message = "Place your bet";
        }
    }
}