// Inherit the parent event
event_inherited();

if (playSound)
{
	if (x <= room_width - 8)
	{
		audio_play_sound(snDogAppear, 0, 0);
		playSound = 0;
	}
}