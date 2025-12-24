//if (room == roomTarget && image_index < 1)
//{
//	instance_destroy();
//}

if (!change)
{
	if (rad == 32 && !go)
	{
		alarm[0] = room_speed;
		go = 1;
	}

	if (!alarmed)
	{
		rad = max(rad - 5, 32);
	}
	else
	{
		if (rad == 0)
		{
			change = 1;
			alarmed = 0;
			alarm[2] = changeTime;
			if (playCredits)
			{
				alarm[1] = room_speed * .5;
			}
		}
		else
		{
			rad = max(rad - 2, 0);
		}
	}
}
else
{
	if (alarmed2)
	{
		rad = min(rad + 8, room_width);
	}
	
	if (rad == room_width)
	{
		if (restart)
		{
			with (oIceCreamTent)
			{
				sprite_index = sIceCreamTentStart;
				image_index = 0;
			}
		}
		instance_destroy();
	}
}