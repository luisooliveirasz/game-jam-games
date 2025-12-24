if (global.restarted)
{
	instance_destroy();
}

keyEnter = KBGPMulticheckPressed("keyEnter");
keyRight = KBGPMulticheckPressed("keyRight");
keyUp = KBGPMulticheckPressed("keyUp", UP);
keyLeft = KBGPMulticheckPressed("keyLeft");
keyDown = KBGPMulticheckPressed("keyDown", DOWN);

var dsGrid = menuList[page];
var dsGridHeight = ds_grid_height(dsGrid);

if (menuControl)
{
	if (page != MENU_PAGE.HOW_TO_PLAY)
	{
		switch (dsGrid[# 1, currentSelection])
		{
			case MENU_TYPE.SLIDER:
			{
				var input = (KBGPMulticheck("keyRight") - KBGPMulticheck("keyLeft"));
				if (input != 0)
				{
					var name = dsGrid[# 2, currentSelection];
					global.settings[$ name] += input * .005;
					global.settings[$ name] = clamp(global.settings[$ name], 0, 1);
					sliderBuffX = sliderBuffTotal * input;
			
					if (global.settings[$ name] != 0 && global.settings[$ name] != 1)
					{
						if (!audio_is_playing(snSwitchMenu))
						{
							audio_play_sound(snSwitchMenu, 0, 0)
						}
					}
				}
			}
			break;
	
			case MENU_TYPE.TOGGLE:
			{
				input = KBGPMulticheckPressed("keyEnter");
				if (input)
				{
					window_set_fullscreen(!window_get_fullscreen());
					var name = dsGrid[# 2, currentSelection]; //Send the window mode to Draw GUI
					global.settings[$ name] = window_get_fullscreen();
				}
			}
			break;
		}
	
		//Check for user keyboard input
		var keyState = keyDown - keyUp;
		if (keyState != 0)
		{
			currentSelection += keyState;
			audio_play_sound(snSwitchMenu, 0, 0);
	
			menuXMargin = 0;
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
	else
	{
		currentSelection = 0;
	}
	
	if (keyEnter)
	{
		finalSelection = dsGrid[# 1, currentSelection];
	}
}
	
if (applyMarginBuff)
{
	menuXMargin = lerp(menuXMargin, menuXMarginMax, .2);
}

switch (finalSelection)
{
	case MENU_TYPE.SCRIPT_EXECUTE:
	{
		script_execute(dsGrid[# 2, currentSelection]);
	}
	break;
	
	case MENU_TYPE.PAGE_TRANSFER:
	{
		ChangePage(dsGrid[# 2, currentSelection], dsGrid[# 3, currentSelection], dsGrid[# 4, currentSelection]);
	}
	break;
	
	case MENU_TYPE.CHANGE_LANGUAGE:
	{
		script_execute(dsGrid[# 2, currentSelection], dsGrid[# 3, currentSelection]);
	}
	break;
}
finalSelection = -1;

toggleBuffX = lerp(toggleBuffX, 0, .15);
sliderBuffX = lerp(sliderBuffX, 0, .15);

