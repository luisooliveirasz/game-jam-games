// Inherit the parent event
event_inherited();

x += -1.5 * .45;

if (x <= range)
{
	if (play)
	{
		if (!instance_exists(oTransition))
		{
			audio_play_sound(snBird, 0, 0);
			play = 0;
		}
	}
	y = ystart - (animcurve_channel_evaluate(acChannel, pos) * 70);
	pos = max(pos - ((1.0 / (3 SECONDS)) * timer), 0);
	timer = min(timer + .05, 1);
}