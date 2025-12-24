// Inherit the parent event
event_inherited();

if (sprite_index == sIceCreamTentStart)
{
	if (playSound)
	{
		if (image_index >= 1)
		{
			var snd = audio_play_sound(snInit, 0, 0);
			audio_sound_gain(snd, global.settings.volume * .75, 0);
			playSound = 0;
		}
	}
	if (image_index >= 10)
	{
		with (oPlayer)
		{
			sprite_index = spriteWalk;
		}
	}
}
