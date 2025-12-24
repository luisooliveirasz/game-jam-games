function InputMulticheckPressed(keyName){
	for (var i = 0; i < array_length(global.input[$ keyName][KEYBOARD]); i++)
	{
		if (keyboard_check_pressed(global.input[$ keyName][KEYBOARD][i]))
		{
			return 1;
		}
	}
	
	if (global.gamepadConnected)
	{
		for (var i = 0; i < array_length(global.input[$ keyName][GAMEPAD]); i++)
		{
			var device = global.device;
			var deadzone = global.gamepadDeadzone;
			static axisCheck = array_create(8, 0);
			switch (global.input[$ keyName][GAMEPAD][i])
			{
				case GP_AXIS_LR:
				{
					if (axisCheck[GP_AXIS_LR])
					{
						if (gamepad_axis_value(device, gp_axislh) > deadzone)
						{
							axisCheck[GP_AXIS_LR] = 0;
							return 1;
						}
					}
					else if (gamepad_axis_value(device, gp_axislh) > -deadzone && gamepad_axis_value(device, gp_axislh) < deadzone)
					{
						axisCheck[GP_AXIS_LR] = 1;
					}
				
				}
				break;
			
				case GP_AXIS_LU:
				{
					if (axisCheck[GP_AXIS_LU])
					{
						if (gamepad_axis_value(device, gp_axislv) < -deadzone)
						{
							axisCheck[GP_AXIS_LU] = 0;
							return 1;
						}
					}
					else if (gamepad_axis_value(device, gp_axislv) > -deadzone && gamepad_axis_value(device, gp_axislv) < deadzone)
					{
						axisCheck[GP_AXIS_LU] = 1;
					}
				}
				break;
			
				case GP_AXIS_LL:
				{
					if (axisCheck[GP_AXIS_LL])
					{
						if (gamepad_axis_value(device, gp_axislh) < -deadzone)
						{
							axisCheck[GP_AXIS_LL] = 0;
							return 1;
						}
					}
					else if (gamepad_axis_value(device, gp_axislh) > -deadzone && gamepad_axis_value(device, gp_axislh) < deadzone)
					{
						axisCheck[GP_AXIS_LL] = 1;
					}
				}
				break;
			
				case GP_AXIS_LD:
				{
					if (axisCheck[GP_AXIS_LD])
					{
						if (gamepad_axis_value(device, gp_axislv) > deadzone)
						{
							axisCheck[GP_AXIS_LD] = 0;
							return 1;
						}
					}
					else if (gamepad_axis_value(device, gp_axislv) > -deadzone && gamepad_axis_value(device, gp_axislv) < deadzone)
					{
						axisCheck[GP_AXIS_LD] = 1;
					}
				}
				break;
			
				case GP_AXIS_RR:
				{
					if (axisCheck[GP_AXIS_RR])
					{
						if (gamepad_axis_value(device, gp_axisrh) > deadzone)
						{
							axisCheck[GP_AXIS_RR] = 0;
							return 1;
						}
					}
					else if (gamepad_axis_value(device, gp_axisrh) > -deadzone && gamepad_axis_value(device, gp_axisrh) < deadzone)
					{
						axisCheck[GP_AXIS_RR] = 1;
					}
				}
				break;
			
				case GP_AXIS_RU:
				{
					if (axisCheck[GP_AXIS_RU])
					{
						if (gamepad_axis_value(device, gp_axisrv) < -deadzone)
						{
							axisCheck[GP_AXIS_RU] = 0;
							return 1;
						}
					}
					else if (gamepad_axis_value(device, gp_axisrv) > -deadzone && gamepad_axis_value(device, gp_axisrv) < deadzone)
					{
						axisCheck[GP_AXIS_RU] = 1;
					}
				}
				break;
			
				case GP_AXIS_RL:
				{
					if (axisCheck[GP_AXIS_RL])
					{
						if (gamepad_axis_value(device, gp_axisrh) < -deadzone)
						{
							axisCheck[GP_AXIS_RL] = 0;
							return 1;
						}
					}
					else if (gamepad_axis_value(device, gp_axisrh) > -deadzone && gamepad_axis_value(device, gp_axisrh) < deadzone)
					{
						axisCheck[GP_AXIS_RL] = 1;
					}
				}
				break;
			
				case GP_AXIS_RD:
				{
					if (axisCheck[GP_AXIS_RD])
					{
						if (gamepad_axis_value(device, gp_axisrv) > deadzone)
						{
							axisCheck[GP_AXIS_RD] = 0;
							return 1;
						}
					}
					else if (gamepad_axis_value(device, gp_axisrv) > -deadzone && gamepad_axis_value(device, gp_axisrv) < deadzone)
					{
						axisCheck[GP_AXIS_RD] = 1;
					}
				}
				break;
			
				default:
				{
					if (gamepad_button_check_pressed(device, global.input[$ keyName][GAMEPAD][i]))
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