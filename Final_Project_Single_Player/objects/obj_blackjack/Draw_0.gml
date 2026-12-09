// Background
draw_clear(make_color_rgb(20, 90, 60));

var center_x = room_width / 2;

draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);


draw_text_transformed(
    center_x, 40, "BLACKJACK", 2, 2, 0
);

// Money and bet
draw_text(center_x, 90, "Money: $" + string(global.money));
draw_text(center_x, 115, "Bet: $" + string(bet));

// Dealer score
if (game_state == "playing") {
    draw_text(
        center_x, 165,
        "Dealer: " + string(hand_value([dealer_hand[0]])) + " + ?"
    );
}
else {
    draw_text(
        center_x, 165,
        "Dealer: " + string(hand_value(dealer_hand))
    );
}


var dealer_count = array_length(dealer_hand);
var dealer_start = center_x - (dealer_count - 1) * card_spacing / 2;

for (var i = 0; i < dealer_count; i++) {

    var card_x = dealer_start + i * card_spacing;
    var card_y = 250;

    if (i == 1 && game_state == "playing") {

        draw_sprite_ext(
            spr_card_back, 0,
            card_x, card_y,
            card_scale, card_scale,
            0, c_white, 1
        );
    }
    else {

        draw_sprite_ext(
            spr_cards, dealer_hand[i],
            card_x, card_y,
            card_scale, card_scale,
            0, c_white, 1
        );
    }
}

// Player score
draw_text(
    center_x, 365,
    "Player: " + string(hand_value(player_hand))
);


var player_count = array_length(player_hand);
var player_start = center_x - (player_count - 1) * card_spacing / 2;

for (var i = 0; i < player_count; i++) {

    var card_x = player_start + i * card_spacing;
    var card_y = 450;

    draw_sprite_ext(
        spr_cards, player_hand[i],
        card_x, card_y,
        card_scale, card_scale,
        0, c_white, 1
    );
}


draw_set_color(c_yellow);

draw_text_transformed(
    center_x, 560,
    message, 2, 2, 0
);

// Controls
draw_set_color(c_white);

if (game_state == "betting") {

    draw_text(center_x, 620, "UP / DOWN - Change Bet");
    draw_text(center_x, 650, "ENTER - Deal Cards");
}
else if (game_state == "playing") {

    draw_text(center_x, 620, "H - Hit     S - Stand");
}
else if (game_state == "result") {

    draw_text(center_x, 620, "ENTER - Next Round");
}
else if (game_state == "gameover") {
     draw_text(center_x, 620, "You are out of money!");
}

draw_set_color(c_white);
draw_text(center_x, 700, "ESC - Return to casino");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);