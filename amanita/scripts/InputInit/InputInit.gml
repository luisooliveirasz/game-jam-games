function InputInit(){
	#macro KEYBOARD 0
	#macro GAMEPAD 1
	#macro GP_AXIS_LEFT 0
	#macro GP_AXIS_RIGHT 1
	#macro GP_AXIS_LR 0
	#macro GP_AXIS_LU 1
	#macro GP_AXIS_LL 2
	#macro GP_AXIS_LD 3
	#macro GP_AXIS_RR 4
	#macro GP_AXIS_RU 5
	#macro GP_AXIS_RL 6
	#macro GP_AXIS_RD 7
	global.device = 0;
	global.gamepadDeadzone = .2;
	global.input = InputKeysSetup();
	global.axisVector = [new Vector2(), new Vector2()];
	global.gamepadConnected = 0;
}