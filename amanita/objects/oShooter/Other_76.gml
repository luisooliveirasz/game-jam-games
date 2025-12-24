if (event_data[? "message"] == "_shoot")
{
	var snd = audio_play_sound(Plant_shot, 0, false);
	audio_sound_gain(snd, audio_sound_get_gain(snd) * 0.5, 0);
	image_speed = 0;
	image_index = 0;
	shoot();
}