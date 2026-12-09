if (instance_number(object_index) > 1) {
    instance_destroy();
    exit;
}

persistent = true;

current_bgm = -1;
current_sound = -1;

bgm_volume = 1;
target_volume = 1;
fade_speed = 0.02;

play_bgm = function(_sound)
{
    if (current_sound == _sound) {
        return;
    }

    if (current_bgm != -1) {
        audio_stop_sound(current_bgm);
    }

    current_sound = _sound;
    current_bgm = audio_play_sound(_sound, 0, true);

    audio_sound_gain(current_bgm, 1, 0);
}