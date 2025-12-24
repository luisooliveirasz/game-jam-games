if (place_meeting(x, y - 1, oPlayer))
{
	if (!collided)
	{
		var _spd = spd;
		with (oPlayer)
		{
			vspd = _spd;
		}
		collided = true;
	}
}
else
{
	collided = false;
}