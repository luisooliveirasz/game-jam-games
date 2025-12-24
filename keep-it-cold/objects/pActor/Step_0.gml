event_inherited();


if (applyStep)
{
	onGround = place_meeting(x, y + 1, oWall);

	if (!onGround)
	{
		if (!flyer)
		{
			if (x <= room_width + 64)
			{
				vspd += GRAVITY * mass; //Apply gravity
			}
		}
	}

	if (walk)
	{
		hspd = spd;
	}
}