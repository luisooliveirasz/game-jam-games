// Inherit the parent event
event_inherited();

if (!collided)
{
	var colliding = instance_place(x, y, oPlayer);
	if (colliding != noone)
	{
		global.final = 1;
		if (colliding.onGround)
		{
			image_index = 1;
			image_speed = 1;
			collided = 1;
			colliding.drawSelf = 0;
			audio_play_sound(mFinal, 1, 0);
			alarm[2] = 42;
		}
	}
}
else
{
	if (x > 248)
	{
		spd = lerp(spd, global.scenerySpeed * .75, .15);
	}
	else
	{
		spd = lerp(spd, 0, .15);
	}
	global.layerHspd = spd;
	
	
}

//if (image_index >= 35 && sisterSound)
//{
//	sisterSound = 0;
//}