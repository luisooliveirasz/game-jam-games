// Inherit the parent event
event_inherited();

if (instance_exists(target))
{
	if (x >= target.x)
	{
		if (!jumped)
		{
			if (point_distance(x, y, target.x, target.y) < rad && onGround)
			{
				vspd = -jumpSpd;
				jumped = 1;
				if (!instance_exists(oTransition))
				{
					audio_play_sound(snSkateboarder, 0, 0);
				}
				alarm[0] = 1;
			}
		}
	}
}

var hydrant = instance_nearest(x, y, oHydrant);
if (hydrant != noone)
{
	if (x >= hydrant.x)
	{
		if (!jumped2)
		{
			if (point_distance(x, y, hydrant.x, hydrant.y) < 32 && onGround)
			{
				vspd = -jumpSpd;
				jumped2 = 1;
				audio_play_sound(snSkateboarder, 0, 0);
				alarm[0] = 1;
			}
		}
	}
}

if (!onGround)
{
	if (vspd < 0)
	{
		sprite_index = sSkateboarderJump;
	}
	else
	{
		sprite_index = sSkateboarderFall;
	}
}
else
{
	updateSpd = 1;
	sprite_index = sSkateboarder;
}