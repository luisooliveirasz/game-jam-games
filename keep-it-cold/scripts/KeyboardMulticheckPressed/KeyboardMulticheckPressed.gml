function KeyboardMulticheckPressed(inputArray){
	for (var i = 0; i < array_length(inputArray); i++)
	{
		if (keyboard_check_pressed(inputArray[i])) return 1;
	}
	return 0;
}