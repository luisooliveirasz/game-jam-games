if (!collided)
{
	if (place_meeting(x, y - 1, oPlayer))
	{
		collided = true;
		colliding = true;
		respawnTimer = respawnTime;
		audio_play_sound(Falling_Platform, 0, false);
	}
	xScale = lerp(xScale, 1, .15);
	yScale = lerp(yScale, 1, .15);
}
else
{
	if (waitTimer > 0)
	{
		xScale = lerp(xScale, 1, .15);
		yScale = lerp(yScale, 1, .15);
		waitTimer--;
	}
	else
	{
		vspd += grv;
		
		if (respawnTimer > 0)
		{
			respawnTimer--;
		}
		else
		{
			x = xstart;
			y = ystart;
			collided = false;
			waitTimer = waitTime;
			vspd = 0;
			xScale = 0;
			yScale = 0;
		}
	}
}

if (place_meeting(x, y - 1, oPlayer))
{
	colliding = true;
}
else
{
	colliding = false;
}