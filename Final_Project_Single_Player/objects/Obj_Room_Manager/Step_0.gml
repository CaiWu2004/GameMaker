// Disable room switching during minigames
if (room == rm_blackjack || room == rm_slot_machine) {
    exit;
}

// Space -> House from Home
if (room == Home && keyboard_check_pressed(vk_space)) {
    goto_room(House);
}
// 1 -> House
else if (keyboard_check_pressed(ord("1")) || keyboard_check_pressed(vk_numpad1)) {
    goto_room(House);
}
// 2 -> Street
else if (keyboard_check_pressed(ord("2")) || keyboard_check_pressed(vk_numpad2)) {
    goto_room(Street);
}
// 3 -> Casino
else if (keyboard_check_pressed(ord("3")) || keyboard_check_pressed(vk_numpad3)) {
    goto_room(Casino);
}
// 4 -> Credits
else if (keyboard_check_pressed(ord("4")) || keyboard_check_pressed(vk_numpad4)) {
    goto_room(Credit);
}