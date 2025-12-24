if (!instance_exists(pEnemy) && !global.playerDead)
{
	open = true;
	image_index = 1;
	if (distance_to_object(oPlayer) < 1)
	{
		if (createTransition)
		{
			audio_play_sound(Door_Opening, 0, false);
			createTransition = false;
			var t = instance_create_depth(0, 0, 0, oTransition);
			t.roomTarget = roomTarget;
			global.playerSpawnX = playerSpawnX;
			global.playerSpawnY = playerSpawnY;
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
