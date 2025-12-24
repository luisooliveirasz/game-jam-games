function GamepadMulticheckPressed(inputArray, dir = 0){
	static canPress = 1;
	for (var i = 0; i < array_length(inputArray); i++)
	{
		if (is_array(inputArray[i])) //Check for gamepad analog
		{
			var deadzone = global.gpDeadzone;
			if (global.axisVector[$ "Y"] > -deadzone && global.axisVector[$ "Y"] < deadzone)
			{
				canPress = 1;
			}
			if (canPress)
			{
				if (GamepadAxisCheck("Y", dir, deadzone))
				{
					canPress = 0;
					return 1;
				}
			}
		}
		else if (gamepad_button_check_pressed(0, inputArray[i]))
		{
			return 1;
		}
	}
	return 0;
}