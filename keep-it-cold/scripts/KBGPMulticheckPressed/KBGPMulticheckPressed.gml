function KBGPMulticheckPressed(name, axis = 0){
	return KeyboardMulticheckPressed(global.settings.input.keyboard[$ name]) || GamepadMulticheckPressed(global.settings.input.gamepad[$ name], axis);
}