if (place_meeting(x + hspd, y, pSolid))
{
	var onePx = sign(hspd);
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
	
	if (!place_meeting(x, y, pSolid) && vspd >= 0 && place_meeting(x, y + 2 + abs(hspd), pSolid))
	{
		while (!place_meeting(x, y + 1, pSolid))
		{
			y++;
		}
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

xScale = lerp(xScale, xScaleMax, .15);
yScale = lerp(yScale, yScaleMax, .15);