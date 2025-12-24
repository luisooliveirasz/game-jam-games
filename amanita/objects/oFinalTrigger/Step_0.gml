if (place_meeting(x, y, oPlayer))
{
	with (oGame)
	{
		musicVolume = 0;
	}
	global.final = true;
	instance_destroy();
}