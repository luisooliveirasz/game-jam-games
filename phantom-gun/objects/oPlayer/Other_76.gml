if (event_data[? "message"] == "dust")
{
	var snd = choose(Step_001, Step_002, Step_003, Step_004, Step_005, Step_006, Step_007);
	audio_play_sound(snd, 0, false);
	instance_create_depth(x + (facing), y, depth, oDust);
}
