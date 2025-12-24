global.roomsCompleted[room] = [];

var _rShop01 = rShop01;
var _rShop02 = rShop02;

if (room == rMenu)
{
	if (audio_is_playing(mMenu1))
	{
		audio_stop_sound(mMenu1);
	}
	
	audio_play_sound(mMenu1, 2, true);
	audio_play_sound(mMenu2, 1, true);
	audio_sound_gain(mMenu2, 0, 0);
	audio_sound_gain(mMenu1, audio_sound_get_gain(mMenu2), 0);
}
else if (room == rLevel00)
{
	
}
else if (room == rShop01)
{
	if (audio_is_playing(mGameplay))
	{
		audio_pause_sound(mGameplay);
	}
	else if (audio_is_playing(mGameplayLoop))
	{
		audio_pause_sound(mGameplayLoop);
	}
	
	audio_play_sound(mShop, 1, true);
}
else if (room == rLevel05)
{
	audio_stop_sound(mShop);
	
	if (audio_is_paused(mGameplay))
	{
		audio_resume_sound(mGameplay);
	}
	else if (audio_is_paused(mGameplayLoop))
	{
		audio_resume_sound(mGameplayLoop);
	}
}
else if (room == _rShop02)
{
	if (audio_is_playing(mGameplay))
	{
		audio_pause_sound(mGameplay);
	}
	else if (audio_is_playing(mGameplayLoop))
	{
		audio_pause_sound(mGameplayLoop);
	}
	
	audio_play_sound(mShop, 1, true);
}
else if (room == rBoss)
{
	if (audio_is_playing(mGameplay))
	{
		audio_stop_sound(mGameplay);
	}
	
	if (audio_is_playing(mGameplayLoop))
	{
		audio_stop_sound(mGameplayLoop);
	}
	
	audio_group_stop_all(audiogroup_default);
	audio_play_sound(mBossIntro, 0, false);
	loopBoss = true;
	
	//Boss music
	//audio_play_sound(mShop, 1, true);
}

if (room == rFinal)
{
	audio_play_sound(mMenu1, 0, false);
}
