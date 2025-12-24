function Input() constructor {
	static AddArray = function(name, keyboardArray, gamepadArray)
	{
		self[$ name] = [keyboardArray, gamepadArray];
	}
	
	static AddKey = function(name, keyboardKey, gamepadKey)
	{
		if (keyboardKey != undefined)
		{
			self[$ name][KEYBOARD][array_length(self[$ name][KEYBOARD])] = keyboardKey;
		}
		if (gamepadKey != undefined)
		{
			self[$ name][GAMEPAD][array_length(self[$ name][GAMEPAD])] = gamepadKey;
		}
	}
	
	static ResetKeys = function()
	{
		delete global.input;
		global.input = InputKeysSetup();
	}
}