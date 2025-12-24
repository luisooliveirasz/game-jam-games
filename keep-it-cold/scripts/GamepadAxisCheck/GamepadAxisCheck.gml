function GamepadAxisCheck(axis, dir, deadzone){
	switch (dir)
	{
		case UP:
		{
			if (global.axisVector[$ axis] <= -deadzone)
			{
				return 1;
			}
		}
		break;
		
		case DOWN:
		{
			if (global.axisVector[$ axis] >= deadzone)
			{
				return 1;
			}
		}
		break;
	}
	return 0;
}