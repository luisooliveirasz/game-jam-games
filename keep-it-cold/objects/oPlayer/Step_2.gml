
if (!locked && !lost)
{
	#region
	for (var i = 0; i < ds_list_size(global.occluders); i++)
	{
		if (global.occluders[| i].Intersects(self) || place_meeting(x, y, global.occluders[| i].Owner))
		{
			collision = 1;
			break;
		}
		else
		{
			collision = 0;
		}
	}
	
	if (global.houseTimer < global.totalTime - 4 SECONDS)
	{
		if (collision)
		{
			global.heatLevel = max(global.heatLevel - (1.0 / increaseTime), 0);
		}
		else
		{
			global.heatLevel = min(global.heatLevel + (1.0 / decreaseTime), 1);
		}
	}

	#endregion

	hspd += hspdFrac;
	vspd += vspdFrac;

	hspdFrac = hspd - (floor(abs(hspd)) * sign(hspd));
	hspd -= hspdFrac;

	vspdFrac = vspd - (floor(abs(vspd)) * sign(vspd));
	vspd -= vspdFrac;
}

Collision();
x = clamp(x, abs(bbox_left - x), room_width - (bbox_right - x));