function KBGPMulticheckReleased(name){
	return KeyboardMulticheckReleased(global.settings.input.keyboard[$ name]) || GamepadMulticheckReleased(global.settings.input.gamepad[$ name]);

}