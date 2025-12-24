function InputUpdate(){
	var device = global.device;
	global.gamepadConnected = gamepad_is_connected(device);
	global.axisVector[GP_AXIS_LEFT].X = gamepad_axis_value(device, gp_axislh);
	global.axisVector[GP_AXIS_LEFT].Y = gamepad_axis_value(device, gp_axislv);
	global.axisVector[GP_AXIS_RIGHT].X = gamepad_axis_value(device, gp_axisrh);
	global.axisVector[GP_AXIS_RIGHT].Y = gamepad_axis_value(device, gp_axisrv);
}