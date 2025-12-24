function KeyboardMulticheckReleased(inputArray){
	for (var i = 0; i < array_length(inputArray); i++)
	{
		if (keyboard_check_released(inputArray[i])) return 1;
	}
	return 0;
}