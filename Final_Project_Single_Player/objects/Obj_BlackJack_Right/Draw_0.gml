draw_self();

// Show the prompt when the player is close enough to play
if (instance_exists(Player)) {

    var nearest_x = clamp(Player.x, bbox_left, bbox_right);
    var nearest_y = clamp(Player.y, bbox_top, bbox_bottom);

    var distance = point_distance(
        Player.x, Player.y,
        nearest_x, nearest_y
    );

    if (distance <= 80) {

        draw_set_color(c_white);
        draw_set_halign(fa_center);

        draw_text(x + sprite_width / 2, bbox_top - 20, "Press F to play Blackjack");

        draw_set_halign(fa_left);
    }
}