/// Obj_Follow_Camera - End Step
if (instance_exists(Player)) {
    x = lerp(x, Player.x, follow);
    y = lerp(y, Player.y - Player.target_size / 2, follow);
}

// Keep the camera inside the room
var _cx = clamp(x - cam_w / 2, 0, room_width  - cam_w);
var _cy = clamp(y - cam_h / 2, 0, room_height - cam_h);
camera_set_view_pos(camera, _cx, _cy);