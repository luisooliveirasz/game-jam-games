function GamepadMulticheckReleased(inputArray){
	for (var i = 0; i < array_length(inputArray); i++)
	{
		if (gamepad_button_check_released(0, inputArray[i])) return 1;
	}
	return 0;
}