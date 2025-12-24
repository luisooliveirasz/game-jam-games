if (create)
{
	if (place_meeting(x, y, oPlayer))
	{
		if (fadeMusic)
		{
			with (oGame)
			{
				musicVolume = 0;
			}
		}
		
		CreateTransition(rTarget);
		create = false;
	}
}

visible = DEBUG_MODE;