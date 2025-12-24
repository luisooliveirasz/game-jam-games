function KeyboardMulticheck(inputArray){
	for (var i = 0; i < array_length(inputArray); i++)
	{
		if (keyboard_check(inputArray[i])) return 1;
	}
	return 0;
}