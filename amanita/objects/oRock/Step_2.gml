if (place_meeting(x + hspd, y, pSolid))
{
	var onePx = sign(hspd);
	yplus = 0;
	while (place_meeting(x + hspd, y - yplus, pSolid) && yplus <= abs(1 * hspd))
	{
		yplus++;
	}
	if (yplus > 0)
	{
		slope = true;
	}
	else
	{
		slope = false;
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

var inst = instance_place(x, y + 1, oTWallLeft);
var inst2 = instance_place(x, y + 1, oTWallRight);

if (inst != noone)
{
	slopel = true;
}
else
{
	slopel = false;
}

if (inst2 != noone)
{
	sloper = true;
}
else
{
	sloper = false;
}

x  = clamp(x, x - bbox_left, room_width - (bbox_right - x));
y  = clamp(y, y - bbox_top, room_height - (bbox_bottom - y));

ang -= hspd * 3;

if (hspd > .25)
{
	if (!audio_is_playing(Moving_rock))
	{
		var s = audio_play_sound(Moving_rock, 0, false);
		audio_sound_gain(s, audio_sound_get_gain(Moving_rock) * .35, 0);
	}
}