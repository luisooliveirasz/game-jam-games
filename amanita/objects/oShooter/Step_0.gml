if (instance_exists(oPlayer))
{
	var xx = abs(oPlayer.x - x);
	var yy = abs(oPlayer.y - y);
	if (xx < rad && yy < rad * 0.125)
	{
		if (waitTimer > 0)
		{
			waitTimer--;
		}
		else
		{
			waitTimer = waitTime;
			image_speed = 1;
		}
	}
}