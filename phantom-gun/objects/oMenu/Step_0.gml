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


//aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
global.gameFinished = false;
global.speedrunTimerFrames = 0;
global.speedrunTimerSeconds = 0;
global.speedrunTimerMinutes = 0;

if (started)
{
	menu2Volume = Approach(menu2Volume, 1, 0.05);
	if (endTimer == -1)
	{
		alpha = Approach(alpha, 0, 0.05);
	
		var viewY = camera_get_view_y(cam);
		if (viewY >= HEIGHT * 1.49)
		{
			// Cutscene
			oMenuBG02.image_speed = 1;
			camSpeed = Approach(camSpeed, 0, camAccel);
			camera_set_view_pos(cam, x, min(room_height, viewY + camSpeed));
			
			if (viewY >= room_height - 5)
			{
				endTimer = endTime;
			}
		}
		else
		{
			// Cutscene
			camSpeed = Approach(camSpeed, camMaxSpeed, camAccel);
			camera_set_view_pos(cam, x, min(room_height, viewY + camSpeed));
		}
	}
	else if (endTimer > 0)
	{
		endTimer--;
	}
	else
	{
		// Create transition
		if (createTransition)
		{
			with (oGame)
			{
				musicGain = 0;
			}
			var t = instance_create_depth(0, 0, 0, oTransition);
			t.alphaIncrease = 0.01;
			t.roomTarget = rLevel00;
			t.timer = room_speed;
			createTransition = false;
			t.OnChange = function()
			{
				with (oGame)
				{
					if (audio_is_playing(mMenu1))
					{
						audio_stop_sound(mMenu1);
						audio_stop_sound(mMenu2);
					}
					
					audio_play_sound(mGameplay, 1, false);
					musicGain = 1;
					loopGameplay = true;
					
				}
			}
		}
	}
}

if (menuControl)
{
	{
		switch (dsGrid[# 1, currentSelection])
		{
			case MENU_TYPE.SLIDER:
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
					sliderBuffX = sliderBuffTotal * input;
			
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
						sliderBuffX = sliderBuffTotal * input;
			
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
			break;
	
			case MENU_TYPE.TOGGLE:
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
			break;
		}
	
		//Check for user keyboard input
		var keyState = keyDown - keyUp;
		if (keyState != 0)
		{
			currentSelectionYBuff = 0;
			currentSelection += keyState;
			audio_play_sound(UI_Move, 0, false);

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
	
	if (keyEnter)
	{
		finalSelection = dsGrid[# 1, currentSelection];
	}
}

currentSelectionYBuff = lerp(currentSelectionYBuff, -2, 0.15);
	
if (applyMarginBuff)
{
	menuXMargin = lerp(menuXMargin, menuXMarginMax, .2);
}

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

toggleBuffX = lerp(toggleBuffX, 0, .15);
sliderBuffX = lerp(sliderBuffX, 0, .15);

if (_end)
{
	if (recAlpha > 0)
	{
		recAlpha = Approach(recAlpha, 0, .02);
	}
	else
	{
		instance_destroy();
	}
}

audio_sound_gain(mMenu1, (SAVE_DATA.musicVolume * oGame.musicVolume) * SAVE_DATA.masterVolume, 0);
audio_group_set_gain(agSFX, SAVE_DATA.sfxVolume * SAVE_DATA.masterVolume, 0);
if (!started)
{
	audio_sound_gain(mMenu2, 0, 0);
}
else
{
	audio_sound_gain(mMenu2, ((SAVE_DATA.musicVolume * oGame.musicVolume) * SAVE_DATA.masterVolume) * menu2Volume, 0);
}
