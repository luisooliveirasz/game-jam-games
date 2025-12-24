if (!global.final)
{
	if (alpha != 1)
	{
		if (global.started)
		{
			alpha = min(alpha + .1, 1);
		}
	}
}
else
{
	if (alpha != 0)
	{
		alpha = max(alpha - .1, 0);
	}
}