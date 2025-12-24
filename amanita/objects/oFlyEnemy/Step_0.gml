 if (instance_exists(oPlayer))
{
	if (!collided)
	{
		if (oPlayer.bbox_top >= bbox_bottom && collision_circle(x, y, rad, oPlayer, false, true))
		{
			collided = true;
		}
	}
	else
	{
		if (yy == -1)
		{
		}
		if (waitTimer > 0)
		{
			waitTimer--;
		}
		y += ySpd;
		if (ySpd < 0.25)
		{
			ySpd += 0.005;
		}
		else
		{
			ySpd -= 0.1;
		}
		if (side == 0)
		{
			side = -sign(oPlayer.x - x);
		}
		progress = Approach(progress, 1, .05);
		x -= xSpd * side;
		xSpd = min(xSpd + 0.001, 1.5);
	}
}

if (collided)
{
	sprite_index = Inimigo_3_voando;
}