if (event_data[? "message"] == "footsteps")
{
	var snd = choose(Step_1, Step_2, Step_3, Step_4, Step_5, Step_6);
	audio_play_sound(snd, 0, false);
	if (!onGround)
	{
		if (audio_is_playing(snd))
		{
			audio_stop_sound(snd);
		}
	}
}
if (event_data[? "message"] == "comeu")
{
	MushroomEffectSet(global.inventory[| global.itemSelected]);
	eating = false;
}