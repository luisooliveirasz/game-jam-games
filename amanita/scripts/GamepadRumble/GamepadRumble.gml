function GamepadRumble(leftMotor, rightMotor){
	gamepad_set_vibration(global.device, leftMotor, rightMotor);
}