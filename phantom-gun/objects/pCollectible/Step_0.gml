if (xSpeed != 0 || ySpeed != 0)
{
	xSpeed = Approach(xSpeed, 0, 0.1);
	ySpeed = Approach(ySpeed, 0, 0.1);
}

depth = -bbox_bottom;
