function GlobalVarsInit()
{
	global.debugMode = false;

	global.playerLocked = false;
	global.playerDied = false;
	
	global.playerLastX = -1;
	global.playerLastY = -1;
	
	global.playerSpawnX = array_create(3, -1);
	global.playerSpawnY = array_create(3, -1);
	global.playerSpawnFace = array_create(3, 0);
	
	global.mushroomTime = 8 SECONDS;
	global.mushroomTimer = global.mushroomTime;
	global.mushroomCurrentEffect = MUSH_EFFECTS.STRENGTH;
	global.mushroomEffectAlpha = 0;
	
	global.inventory = ds_list_create();
	global.itemSelected = 0;

	global.uiAlpha = 0.0;
	
	global.partSys = part_system_create();
	
	global.paused = false;
	
	part_system_depth(global.partSys, -100);
	
	global.playerMaxLife = 3;
	global.playerLife = global.playerMaxLife;
	global.playerInvincible = false;
	global.playerInvincibleTime = 1.5 SECONDS;
	global.playerInvincibleTimer = 0;
	
	global.started = false; //TODO
	global.final = false;
	
	global.levelRoom = 0;
	
	global.fadeBGTime = false;
}