function GamepadMulticheck(inputArray){
	for (var i = 0; i < array_length(inputArray); i++)
	{
		if (is_array(inputArray[i]))
		{
			if (inputArray[i][1] == global.gpDeadzone)
			{
				if (gamepad_axis_value(0, inputArray[i][0]) >= inputArray[i][1])
				{
					return 1;
				}
			}
			else if (inputArray[i][1] == -global.gpDeadzone)
			{
				if (gamepad_axis_value(0, inputArray[i][0]) <= inputArray[i][1])
				{
					return 1;
				}
			}
		}
		else if (gamepad_button_check(0, inputArray[i])) return 1;
	}
	return 0;
}