GameStart();

StructsInit();
GlobalVarsInit();

surface_depth_disable(true);

PubsubSubscribe("Player died", function()
{
	ScreenShake(5, 20);
	global.playerDied = true;
	audio_play_sound(Death_sound, 0, false);
});

PubsubSubscribe("Player hit", function()
{
	ScreenShake(5, 20);
});

pauseBackground = -1;

room_goto(ROOM_START);

musicVolume = 1;
realMusicVolume = musicVolume;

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