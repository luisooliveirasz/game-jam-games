SAVE_DATA[$ "lang"] = global.lang;

// Speedrun timer
if (!global.gameFinished)
{
	if (room == rMenu || room == rControls)
	{
		global.speedrunTimerPaused = true;
	}
	else
	{
		global.speedrunTimerPaused = false;
	}
	
	if (!global.speedrunTimerPaused)
	{
		if (!global.paused)
		{
	
			global.speedrunTimerFrames++;
	
			if (global.speedrunTimerFrames >= 60)
			{
				global.speedrunTimerFrames = 0;
				global.speedrunTimerSeconds++;
			}
	
			if (global.speedrunTimerSeconds >= 60)
			{
				global.speedrunTimerSeconds = 0;
				global.speedrunTimerMinutes++;
			}
		}
	}
	else
	{
		global.speedrunTimerAlpha = Approach(global.speedrunTimerAlpha, 0.0, 0.05);
	}
	
	if (SAVE_DATA[$ "speedrunMode"])
	{
		global.speedrunTimerAlpha = Approach(global.speedrunTimerAlpha, 1.0, 0.05);
	}
	else
	{
		global.speedrunTimerAlpha = Approach(global.speedrunTimerAlpha, 0.0, 0.05);
	}
}

global.speedrunTimerXScale = lerp(global.speedrunTimerXScale, 1, 0.15);
global.speedrunTimerYScale = lerp(global.speedrunTimerYScale, 1, 0.15);

if (DEBUG)
{
	if (keyboard_check_pressed(global.debugToggleKey))
	{
		global.debug = !global.debug;
	}
}

if (room == rBoss)
{
	global.checkpointRoom = rBoss;
}

if (global.debug)
{
	if (keyboard_check(vk_control))
	{
		if (keyboard_check_pressed(ord("R")))
		{
			game_restart();
		}
	}
}

// Player invincibility
if (global.playerInvincibleTimer > 0)
{
	global.playerInvincible = true;
	global.playerInvincibleTimer--;
}
else
{
	global.playerInvincible = false;
}

if (!audio_is_playing(mGameplay) && !audio_is_playing(mGameplayLoop) && loopGameplay)
{
	audio_play_sound(mGameplayLoop, 1, true);
}

if (!audio_is_playing(mBossIntro) && !audio_is_playing(mBossLoop) && loopBoss)
{
	audio_play_sound(mBossLoop, 1, true);
}

if (!needToRestart && !global.playerDead)
{
	if (global.playerLife <= 0)
	{
		ScreenShake(10, 25);
		global.playerDead = true;
		instance_create_depth(oPlayer.x, oPlayer.y - (oPlayer.sprite_height * 0.5), -room_height, oPlayerDeathEffect);
		instance_destroy(oPlayer.weapon);
		needToRestart = true;
		restartTimer = restartTime;
	}
}
else if (!global.paused)
{
	if (restartTimer > 0)
	{
		restartTimer--;
	}
	else
	{
		if (!instance_exists(oTransition))
		{
			var t = instance_create_depth(0, 0, 0, oTransition);
			t.roomTarget = global.checkpointRoom;
			t.OnChange = function()
			{
				global.playerSpawnX = -1;
				global.playerSpawnY = -1;
				global.playerLife = global.playerMaxLife;
				global.coins = 0;
				global.ectoplasm = 0;
				global.playerDead = false;
				global.weaponSlot = 0;
				global.roomsDeadInstances = [];
				
				if (room != rBoss)
				{
					global.ectoplasmSkill = false;
					global.purificatorRangeSkill = false;
				}
				
				cursor_sprite = sCursor;
				
				with (oHUD)
				{
					heartsScale = array_create(4, 1);
					heartsScale[3] = 0;
				}
			}
			needToRestart = false;
		}
	}
}

if (room == rBoss)
{
	if (audio_is_playing(mGameplay))
	{
		audio_stop_sound(mGameplay);
	}
	
	if (audio_is_playing(mGameplayLoop))
	{
		audio_stop_sound(mGameplayLoop);
	}
}

// Audio stuff
musicVolume = Approach(musicVolume, musicGain, 0.02);
if (room != rMenu) // Set the gain manually
{
	audio_group_set_gain(audiogroup_default, ((SAVE_DATA.musicVolume * musicVolume) * SAVE_DATA.masterVolume) * 0.5, 0);
	audio_group_set_gain(agSFX, (SAVE_DATA.sfxVolume * SAVE_DATA.masterVolume) * 1.1, 0);
}

// Fullscreen
if (keyboard_check_pressed(vk_f4))
{
	window_set_fullscreen(!window_get_fullscreen());
}

SAVE_DATA.fullscreen = window_get_fullscreen();

if (room == rFinal)
{
	musicGain = 0;
}

if (global.inputMode == KEYBOARD)
{
	cursor_sprite = sCursor;
}
else
{
	cursor_sprite = -1;
}
