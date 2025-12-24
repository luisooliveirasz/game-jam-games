owner = noone;

side = 1;
scale = 1;

delayTime = 20;
delay = 0;

UpdatePosition = function()
{
	var distance = 8;
	
	if (global.inputMode == KEYBOARD)
	{
		global.inputDirection = point_direction(owner.x, owner.y, mouse_x, mouse_y);
	}
	else
	{
		var axisHValue = gamepad_axis_value(global.device, gp_axisrh);
		var axisVValue = gamepad_axis_value(global.device, gp_axisrv);
		if (abs(axisHValue) > GAMEPAD_DEADZONE || abs(axisVValue) > GAMEPAD_DEADZONE)
		{
			global.inputDirection = point_direction(0, 0, axisHValue, axisVValue);
		}
	}
	
	image_angle = global.inputDirection;
	image_yscale = (image_angle > 90 && image_angle < 270 ? -1 : 1) * scale;
	
	x = owner.x + lengthdir_x(distance, image_angle);
	y = (owner.y + owner.gunYOffset) + lengthdir_y(distance, image_angle);
	
	depth = owner.gunDepth;
}
