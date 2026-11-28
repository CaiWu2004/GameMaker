// Press F near the table to play Blackjack
if (instance_exists(Player)) {

    // Distance from the player's feet to the nearest edge of the table
    var nearest_x = clamp(Player.x, bbox_left, bbox_right);
    var nearest_y = clamp(Player.y, bbox_top, bbox_bottom);

    var distance = point_distance(
        Player.x, Player.y,
        nearest_x, nearest_y
    );

    if (distance <= 80) {

        if (keyboard_check_pressed(ord("F"))) {
            room_goto(rm_blackjack);
        }
    }
}