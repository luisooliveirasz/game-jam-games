function InputMulticheck(keyName)
{
	var i = 0;
	repeat (array_length(global.input[$ keyName][KEYBOARD]))
	{
		if (keyboard_check(global.input[$ keyName][KEYBOARD][i++]))
		{
			return true;
		}
	}
	
	if (global.gamepadConnected)
	{
		for (var i = 0; i < array_length(global.input[$ keyName][GAMEPAD]); i++)
		{
			var device = global.device;
			var deadzone = global.gamepadDeadzone;
			switch (global.input[$ keyName][GAMEPAD][i])
			{
				case GP_AXIS_LR:
				{
					if (gamepad_axis_value(device, gp_axislh) > deadzone)
					{
						return 1;
					}
				}
				break;
			
				case GP_AXIS_LU:
				{
					if (gamepad_axis_value(device, gp_axislv) < -deadzone)
					{
						return 1;
					}
				}
				break;
			
				case GP_AXIS_LL:
				{
					if (gamepad_axis_value(device, gp_axislh) < -deadzone)
					{
						return 1;
					}
				}
				break;
			
				case GP_AXIS_LD:
				{
					if (gamepad_axis_value(device, gp_axislv) > deadzone)
					{
						return 1;
					}
				}
				break;
			
				case GP_AXIS_RR:
				{
					if (gamepad_axis_value(device, gp_axisrh) > deadzone)
					{
						return 1;
					}
				}
				break;
			
				case GP_AXIS_RU:
				{
					if (gamepad_axis_value(device, gp_axisrv) < -deadzone)
					{
						return 1;
					}
				}
				break;
			
				case GP_AXIS_RL:
				{
					if (gamepad_axis_value(device, gp_axisrh) < -deadzone)
					{
						return 1;
					}
				}
				break;
			
				case GP_AXIS_RD:
				{
					if (gamepad_axis_value(device, gp_axisrv) > deadzone)
					{
						return 1;
					}
				}
				break;
			
				default:
				{
					if (gamepad_button_check(device, global.input[$ keyName][GAMEPAD][i]))
					{
						return 1;
					}
				}
				break;
			}
		}
	}
	return 0;
}