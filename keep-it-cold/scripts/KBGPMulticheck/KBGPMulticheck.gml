function KBGPMulticheck(name){
	return KeyboardMulticheck(global.settings.input.keyboard[$ name]) || GamepadMulticheck(global.settings.input.gamepad[$ name]);
}