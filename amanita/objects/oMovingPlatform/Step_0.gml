
if (waitTime > 0)
{
	waitTime--;
	hspd = 0;
	vspd = 0;
}
else
{
	if (!goBack)
	{
		var point = endPoint;
	}
	else
	{
		var point = startPoint;
	}

	if (point_distance(x, y, point.x, point.y) < moveSpeed)
	{
		goBack = !goBack;
		waitTime = waitTimer;
	}

	var dir = point_direction(x, y, point.x, point.y);
	
	hspd = lengthdir_x(moveSpeed, dir);
	vspd = lengthdir_y(moveSpeed, dir);
}

x += hspd;
y += vspd;
