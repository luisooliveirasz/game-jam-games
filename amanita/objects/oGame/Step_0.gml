InputUpdate();

//if (global.final)
//{
//	global.uiAlpha = 0;
//}
//else if (global.started)
//{
//	global.uiAlpha = 1;
//}

if (global.started || global.final)
{
	global.uiAlpha = 1;
}
else
{
	global.uiAlpha = 0;
}

if (audio_is_playing(menu_loop) && audio_is_playing(mGameplay))
{
	audio_stop_sound(menu_loop);
}

if (audio_is_playing(menu_intro) && audio_is_playing(mGameplay))
{
	audio_stop_sound(menu_intro);
}

SAVE_DATA[$ "fullscreen"] = window_get_fullscreen();

realMusicVolume = Approach(realMusicVolume, musicVolume, .02)
audio_group_set_gain(musicgroup, (SAVE_DATA.Music * realMusicVolume) * 0.35, 0);
audio_group_set_gain(audiogroup_default, SAVE_DATA.SFX * 2.0, 0);

switch (room)
{
	case rLevel01:
	{
		global.levelRoom = 0;
	}
	break;
	
	case rLevel02:
	{
		global.levelRoom = 1;
	}
	break;
	
	case rLevel03:
	{
		global.levelRoom = 2;
	}
	break;
}

with (oWall)
{
	if (object_index == oWall || object_index == oTWallLeft || object_index == oTWallRight)
	{
		visible = DEBUG_MODE;
	}
}