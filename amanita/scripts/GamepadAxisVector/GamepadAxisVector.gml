function GamepadAxisVector(side){
	var device = global.device;
	if (side == GP_AXIS_LEFT)
	{
		var _x = gamepad_axis_value(device, gp_axislh);
		var _y = gamepad_axis_value(device, gp_axislv);
		return new Vector2(_x, _y);
	}
	else if (side == GP_AXIS_RIGHT)
	{
		var _x = gamepad_axis_value(device, gp_axisrh);
		var _y = gamepad_axis_value(device, gp_axisrv);
		return new Vector2(_x, _y);
	}
}