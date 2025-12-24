if (audio_is_playing(mAmbience))
{
	audio_is_playing(mAmbience)
}
if (audio_is_playing(mFinal))
{
	audio_stop_sound(mFinal);
}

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
		if (audio_is_playing(mGameplay))
		{
			audio_stop_sound(mGameplay);
		}
		global.levelRoom = 2;
		if (!audio_is_playing(mCave))
		{
			audio_play_sound(mCave, 1, true);
		}
		musicVolume = 1;
	}
	break;
	
	case rFinal:
	{
		var s = audio_play_sound(mFinal, 0, false);
		audio_sound_gain(s, (audio_sound_get_gain(mFinal) * 1.8) * 3, 0);
	}
	break;
}