if (!collided)
{
	y = ystart - 3 + dsin(siner) * 3;
	siner++;
	siner %= 360;

	if (place_meeting(x, y, oPlayer))
	{
		collided = true;
		var s = audio_play_sound(Collect_Mushroom, 0, false);
		audio_sound_gain(s, audio_sound_get_gain(Collect_Mushroom) * 2.3, 0);
		//Player sound
	}
}
else
{
	image_xscale = lerp(image_xscale, 0, .15);
	image_yscale = lerp(image_yscale, 0, .15);
	if (abs(image_xscale) < .01)
	{
		instance_destroy();
	}
}