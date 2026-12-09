if (keyboard_check_pressed(vk_escape)) {
    room_goto(Casino);
    exit;
}


var center_x = room_width / 2;
var center_y = room_height / 2;


// When the machine is not spinning
if (!spinning) {

    if (keyboard_check_pressed(vk_up)) {
        bet = min(bet + bet_increment, money);
    }

    if (keyboard_check_pressed(vk_down)) {
        bet = max(25, bet - bet_increment);
        bet = min(bet, money);
    }

    if (keyboard_check_pressed(vk_space)) {
        start_spin();
    }

    if (mouse_check_button_pressed(mb_left)) {

        if (point_in_rectangle(
            mouse_x,
            mouse_y,
            center_x - 90,
            center_y + 130,
            center_x + 90,
            center_y + 180
        )) {
            start_spin();
        }
    }
}


// When the machine is spinning
else {

    spin_timer += 1;

    // Update the three reels
    for (var i = 0; i < 3; i++) {

        if (spin_timer < spin_duration[i]) {

            if (spin_timer mod 5 == 0) {

                reels[i] = irandom(symbol_count - 1);
            }
        }
    }

    // Stop spinning and check the result
    if (spin_timer >= spin_duration[2]) {

        spinning = false;

        check_result();
    }
}


// Restart the game
if (keyboard_check_pressed(ord("R"))) {
    room_restart();
}