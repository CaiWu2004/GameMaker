/// Obj_Follow_Camera - Create
// Zooms in and follows the Player

zoom   = 2;            // 1 = whole window, 2 = twice as close, 3 = even closer
follow = 0.1;          // 0.1 = smooth follow, 1 = locked to the player

cam_w = 1366 / zoom;   // how much of the room the camera shows
cam_h = 768  / zoom;

// Turn on view 0 for this room
view_enabled    = true;
view_visible[0] = true;
view_xport[0] = 0;
view_yport[0] = 0;
view_wport[0] = 1366;  // size on screen (your window size)
view_hport[0] = 768;

camera = camera_create_view(0, 0, cam_w, cam_h);
view_camera[0] = camera;

// Start right on the player (no swoosh at the start)
if (instance_exists(Player)) {
    x = Player.x;
    y = Player.y - Player.target_size / 2;
}