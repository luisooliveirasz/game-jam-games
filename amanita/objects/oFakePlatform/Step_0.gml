if (!collided)
{
	if (place_meeting(x, y - 1, oPlayer))
	{
		collided = true;
	}
}
else
{
	if (waitTimer > 0)
	{
		waitTimer--;
	}
	else
	{
		vspd = spd;
	}
}