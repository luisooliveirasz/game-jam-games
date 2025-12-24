if (!instance_exists(oBoss) && !global.playerDead)
{
	open = true;
	image_index = 1;
	if (distance_to_object(oPlayer) < 1)
	{
		if (createTransition)
		{
			createTransition = false;
			audio_play_sound(Door_Opening, 0, false);
			var t = instance_create_depth(0, 0, 0, oTransition);
			t.roomTarget = rFinal;
			t.timer = room_speed * 2;
		}
	}
}

if (!open)
{
	if (distance_to_object(oPlayer) < 1)
	{
		if (playLockedSound)
		{
			playLockedSound = false;
			audio_play_sound(Locked_Door, 0, false);
		}
	}
	else
	{
		playLockedSound = true;
	}
}
