draw_set_color(c_white);

draw_clear(make_color_rgb(20, 35, 30));

var center_x = room_width / 2;
var center_y = room_height / 2;

var machine_color = make_color_rgb(120, 25, 40);
var gold_color = make_color_rgb(220, 175, 70);
var dark_color = make_color_rgb(60, 15, 25);

draw_set_alpha(1);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);


draw_set_color(gold_color);

draw_roundrect(
    center_x - 365,
    center_y - 305,
    center_x + 365,
    center_y + 305,
    false
);

draw_set_color(machine_color);

draw_roundrect(
    center_x - 360,
    center_y - 300,
    center_x + 360,
    center_y + 300,
    false
);


draw_set_color(dark_color);

draw_roundrect(
    center_x - 300,
    center_y - 280,
    center_x + 300,
    center_y - 210,
    false
);


// Title
draw_set_color(gold_color);

draw_text_transformed(
    center_x,
    center_y - 245,
    "SLOT MACHINE",
    3, 3, 0
);


// Draw the three reels
for (var i = 0; i < 3; i++) {

    var reel_x = center_x + (i - 1) * reel_spacing;
    var reel_y = center_y - 60;


    // Gold reel border
    draw_set_color(gold_color);

    draw_roundrect(
        reel_x - 87,
        reel_y - 97,
        reel_x + 87,
        reel_y + 97,
        false
    );


    // Reel background
    draw_set_color(make_color_rgb(240, 235, 220));

    draw_roundrect(
        reel_x - 82,
        reel_y - 92,
        reel_x + 82,
        reel_y + 92,
        false
    );


    // Draw pixel-art symbol
    draw_sprite_ext(
        spr_slots,
        reels[i],
        reel_x,
        reel_y,
        symbol_scale,
        symbol_scale,
        0,
        c_white,
        1
    );
}


// Game message
draw_set_color(c_yellow);

draw_text_transformed(
    center_x,
    center_y + 85,
    message,
    1.5, 1.5, 0
);


// Money
draw_set_color(c_white);

draw_text_transformed(
    center_x - 220,
    center_y + 155,
    "Money: $" + string(money),
    1.5, 1.5, 0
);


// Bet
draw_text_transformed(
    center_x + 220,
    center_y + 155,
    "Bet: $" + string(bet),
    1.5, 1.5, 0
);


// Spin button color
if (spinning) {

    draw_set_color(c_gray);
}
else if (point_in_rectangle(
    mouse_x,
    mouse_y,
    center_x - 90,
    center_y + 130,
    center_x + 90,
    center_y + 180
)) {

    draw_set_color(c_yellow);
}
else {

    draw_set_color(gold_color);
}


// Spin button background
draw_roundrect(
    center_x - 90,
    center_y + 130,
    center_x + 90,
    center_y + 180,
    false
);


// Spin button text
draw_set_color(c_black);

if (spinning) {

    draw_text_transformed(
        center_x,
        center_y + 155,
        "SPINNING",
        1.5, 1.5, 0
    );
}
else {

    draw_text_transformed(
        center_x,
        center_y + 155,
        "SPIN",
        2, 2, 0
    );
}


// Controls
draw_set_color(c_white);

draw_text(
    center_x,
    center_y + 215,
    "UP / DOWN - Change Bet"
);

draw_text(
    center_x,
    center_y + 240,
    "SPACE / CLICK - Spin"
);

draw_text(
    center_x,
    center_y + 265,
    "R - Restart Game"
);


// Out of money
if (money <= 0 && !spinning) {

    draw_set_color(c_yellow);

    draw_text(
        center_x,
        center_y + 285,
        "Out of money! Press R to restart."
    );
}

// Back to casino hint
draw_set_color(c_white);
draw_text(
    center_x,
    center_y + 330,
    "ESC - Return to Casino"
);

// Reset drawing settings
draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);