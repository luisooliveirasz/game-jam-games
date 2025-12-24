if (!final)
{
	if (!alarmed)
	{
		if (timer > 0)
		{
			timer--;
		}
		else
		{
			alarm[0] = 1;
			alarmed = true;
		}
	}

	if (transitionTimer > 0)
	{
		transitionTimer--;
	}
	else
	{
		with (oGame)
		{
			musicVolume = 0;
		}
		instance_create_depth(0, 0, 0, oFinalTransition);
		final = true;
	}
}