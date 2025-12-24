if (place_meeting(x, y, oPlayer) && !collided)
{
	with (oGame)
	{
		musicVolume = 0;
	}
	collided = true;
}
visible = DEBUG_MODE;