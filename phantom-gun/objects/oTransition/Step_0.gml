if (!changed)
{
	if (alpha == 1)
	{
		if (timer > 0)
		{
			timer--;
		}
		else
		{
			changed = true;
			room_goto(roomTarget);
			with (oGame)
			{
				musicGain = 1;
			}
			OnChange();
		}
	}
	
	alpha = min(alpha + alphaIncrease, 1);
}
else
{
	alpha = max(alpha - alphaIncrease, 0);
	
	if (alpha == 0)
	{
		instance_destroy();
	}
}
