function GameRestart()
{
	with (oGame)
	{
		global.playerLife = global.playerMaxLife;
		global.ectoplasm = 0;
		global.playerDead = false;
		global.weaponSlot = 0;
		global.coins = 0;
		global.checkpointRoom = rLevel00;
		global.purificatorRangeSkill = false;
		global.ectoplasmSkill = false;
		global.roomsDeadInstances = [];
		global.playerSpawnX = -1;
		global.playerSpawnY = -1;
		
		oHUD.SpeedrunTimerReset();
		global.paused = false;
		event_user(0);
		
		loopBoss = false;
		musicGain = 1;
		
		with (oHUD)
		{
			drawBossBar = false;
			heartsScale = array_create(4, 1);
			heartsScale[3] = 0;
		}
		
		audio_stop_all();
	}
}