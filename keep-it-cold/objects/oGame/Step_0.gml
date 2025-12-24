if (decayMenuMusicVolume)
{
	if (menuMusicVolume <= 0)
	{
		audio_stop_sound(musga);
	}
	else
	{
		menuMusicVolume = max(menuMusicVolume - .02, 0);
		audio_sound_gain(musga, menuMusicVolume, 0);
	}
}

if (global.houseTimer >= global.totalTime && createHouse)
{
	instance_create_layer(455, 135, "Occluders", oFinalHouse);
	createHouse = 0;
}

 #region Debug

if (DEBUG)
{
	if (keyboard_check_pressed(vk_f1))
	{
		global.debug = !global.debug;
	}
	
	if (global.debug)
	{
		DebugAction(vk_f2, game_restart);
		
		DebugAddText("Mouse pos: " + StringConcat("(", mouse_x, ", ", mouse_y, ")"), 0);
		DebugAddText("GP Axis: " + StringConcat("(", global.axisVector.X, ", ", global.axisVector.Y, ")"), 1);
		DebugAddText("Heat level: " + string(global.heatLevel), 2);
		
		if (instance_exists(oSun))
		{
			DebugAddText(StringConcat("Sun pos: ", "(", oSun.x, ", ", oSun.y, ")"), 4);
		}
		
		DebugAddText("House timer: " + string(global.houseTimer), 5);
		DebugAddText("House percentage: " + string(global.houseTimer / 144) + "%", 6);
		DebugAddText("Scenery speed: " + string(global.scenerySpeed), 7);
	}
}

#endregion

//global.layerHspd = layer_get_hspeed("Ground2");
if (!instance_exists(oPauseMenu))
{
	//audio_group_set_gain(agMusic, global.settings.musicVolume, 0);
	//audio_group_set_gain(agSfx, global.settings.sfxVolume, 0);
	audio_group_set_gain(audiogroup_default, global.settings.volume, 0);
}

if (room == rLevel01 && global.started)
{
	layer_hspeed(global.layerSea, global.layerHspd * .25);
	layer_hspeed(global.layerBeach, global.layerHspd * .5);
	layer_hspeed(global.layerGround, global.layerHspd);
}

if (instance_exists(oPlayer))
{
	if (global.started && !oPlayer.lost)
	{
		if (!instance_exists(oPauseMenu))
		{
			global.houseTimer = min(global.houseTimer + 1, global.totalTime);
			if (global.houseTimer < global.totalTime - 4 SECONDS)
			{
				var increase = .0006 / ((global.totalTime - global.houseTimer) / (global.totalTime * .125));
				global.scenerySpeed = max(global.scenerySpeed - increase, -2.1);
			}
			else
			{
				var increase = .001;
				global.scenerySpeed = min(global.scenerySpeed + increase, -1.5);
			}
		}
	}
	
	if (oPlayer.lost || global.final)
	{
		global.layerHspd = 0;
	}
	else
	{
		global.layerHspd = global.scenerySpeed;
	}

	if (global.heatLevel >= 1)
	{
		if (!oPlayer.lost)
		{
			with (oPlayer)
			{
				audio_stop_all();
				lost = 1;
				image_index = 0;
				sprite_index = spriteLost;
				audio_play_sound(snLost, 0, 0);
			}
		}
	}
	
	if (global.houseTimer >= global.totalTime - 2 SECONDS)
	{
		if (gain > 0)
		{
			gain = max(gain - .01, 0);
			audio_sound_gain(mGameplay, global.settings.volume * gain, 0);
		}
		else
		{
			audio_stop_sound(mGameplay);
		}
	}
}

global.settings[$ "fullscreen"] = window_get_fullscreen();