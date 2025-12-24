keyEnter = InputCheckPressed("keyEnter");
keyRight = InputCheckPressed("keyRight");
keyUp    = InputCheckPressed("keyUp");
keyLeft  = InputCheckPressed("keyLeft");
keyDown  = InputCheckPressed("keyDown");

var dsGrid = menuList[page];
var dsGridHeight = ds_grid_height(dsGrid);

if (mouse_check_button_pressed(mb_left))
{
	finalSelection = dsGrid[# 1, currentSelection];
}

if (menuControl)
{
	{
		if (dsGrid[# 1, currentSelection] == MENU_TYPE.SLIDER)
		{
			if (mouse_check_button_pressed(mb_left))
			{
				draggingVolume = true;
				mouseDeltaXStart = mouse_x;
			}
			var mouseDelta = mouseDeltaXStart - mouse_x;
			if (mouse_check_button(mb_left))
			{
				draggingVolume = true;
				mouseDeltaXStart = mouse_x;
			}
			else
			{
				draggingVolume = false;
			}
			var input = (InputCheck("keyRight") - InputCheck("keyLeft"));
			if (input != 0)
			{
				var name = dsGrid[# 2, currentSelection];
				SAVE_DATA[$ name] += input * .005;
				SAVE_DATA[$ name] = clamp(SAVE_DATA[$ name], 0, 1);
			
				if (SAVE_DATA[$ name] != 0 && SAVE_DATA[$ name] != 1)
				{
					if (!audio_is_playing(snSwitchMenu))
					{
						var snd = audio_play_sound(UI_Move, 0, 0);
						audio_sound_gain(snd, audio_sound_get_gain(snd) * 0.25, 0);
					}
				}
			}
			else if (mouseDelta != 0)
			{
				if (mouse_check_button(mb_left))
				{
					var name = dsGrid[# 2, currentSelection];
					SAVE_DATA[$ name] += -((mouseDelta * .0075));
					SAVE_DATA[$ name] = clamp(SAVE_DATA[$ name], 0, 1);
			
					if (SAVE_DATA[$ name] != 0 && SAVE_DATA[$ name] != 1)
					{
						if (!audio_is_playing(snSwitchMenu))
						{
							var snd = audio_play_sound(UI_Move, 0, 0);
							audio_sound_gain(snd, audio_sound_get_gain(snd) * 0.25, 0);
						}
					}
				}
			}
		}
		else if (dsGrid[# 1, currentSelection] == MENU_TYPE.TOGGLE)
		{
			input = InputCheckPressed("keyEnter") || mouse_check_button_pressed(mb_left);
			if (input)
			{
				var name = dsGrid[# 2, currentSelection]; //Send the window mode to Draw GUI
				if (name == "fullscreen")
				{
					window_set_fullscreen(!window_get_fullscreen());
					SAVE_DATA[$ name] = window_get_fullscreen();
				}
				else
				{
					SAVE_DATA[$ name] = !SAVE_DATA[$ name];
				}
			}
		}
	
		//Check for user keyboard input
		var keyState = keyDown - keyUp;
		if (keyState != 0)
		{
			currentSelectionYBuff = 0;
			currentSelection += keyState;
			audio_play_sound(UI_Move, 0, 0);
	
			if (currentSelection > dsGridHeight - 1)
			{
				currentSelection = 0;
			}
	
			if (currentSelection < 0)
			{
				currentSelection = dsGridHeight - 1;
			}
		}
	}

	if (keyEnter)
	{
		finalSelection = dsGrid[# 1, currentSelection];
	}
}

currentSelectionYBuff = lerp(currentSelectionYBuff, -2, 0.15);

switch (finalSelection)
{
	case MENU_TYPE.SCRIPT_EXECUTE:
	{
		dsGrid[# 2, currentSelection]();
	}
	break;
	
	case MENU_TYPE.PAGE_TRANSFER:
	{
		ChangePage(dsGrid[# 2, currentSelection], dsGrid[# 3, currentSelection], dsGrid[# 4, currentSelection]);
	}
	break;
	
	case MENU_TYPE.CHANGE_LANGUAGE:
	{
		self[$ dsGrid[# 2, currentSelection]](dsGrid[# 3, currentSelection]);
	}
	break;
}
finalSelection = -1;

//audio_group_set_gain(agMusic, global.settings.musicVolume * .25, 0);
//audio_group_set_gain(agSfx, global.settings.sfxVolume * .25, 0);

siner++;