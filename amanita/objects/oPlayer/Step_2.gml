	if (place_meeting(x + hspd, y, pSolid))
	{
		var onePx = sign(hspd);
		
		if (!place_meeting(x, y + 1, pSolid) && vspd >= 0 && place_meeting(x, y, pSolid))
		{
			while (!place_meeting(x, y + 1, pSolid))
			{
				y++;
			}
		}
		
		yplus = 0;
		while (place_meeting(x + hspd, y - yplus, pSolid) && yplus <= abs(1 * hspd))
		{
			yplus++;
		}
		if (place_meeting(x + hspd, y - yplus, pSolid))
		{
			while (!place_meeting(x + onePx, y, pSolid))
			{
				x += onePx;
			}
			hspd = 0;
		}
		else
		{
			y -= yplus;
		}
	}
	x += hspd;

	if (place_meeting(x, y + vspd, pSolid))
	{
		var onePx = sign(vspd);
		while (!place_meeting(x, y + onePx, pSolid))
		{
			y += onePx;
		}
		vspd = 0;
	}
	y += vspd;

if (instance_exists(oWings))
{
	wings.x = x - (1 * facing);
	wings.y = y - 5;
}

x  = clamp(x, x - bbox_left, room_width - (bbox_right - x));
y  = clamp(y, y - bbox_top, room_height - (bbox_bottom - y));

if (!finallyDead)
{
	xScale = lerp(xScale, xScaleMax, .15);
	yScale = lerp(yScale, yScaleMax, .15);
}
else
{
	xScale = lerp(xScale, 0, .15);
	yScale = lerp(yScale, 0, .15);
}

//var movingPlat = instance_place(x, y + (max(1, vspd)), oMovingPlatform);
//if (movingPlat)
//{
//	liftSpeedX = movingPlat.hspd;
//	liftSpeedY = movingPlat.vspd;
//}// Inherit the parent event