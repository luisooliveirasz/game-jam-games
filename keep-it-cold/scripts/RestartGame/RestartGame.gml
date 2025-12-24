function RestartGame(restartVar){
	global.started = 0;
	if (restartVar)
	{
		global.restarted = 1;
	}
	else
	{
		global.restarted = 0;
	}
	global.scenerySpeed = SCENERY_SPEED;
	global.houseTimer = 0;
	global.heatLevel = 0;
	global.final = 0;
	if (ds_exists(global.occluders, ds_type_list))
	{
		ds_list_destroy(global.occluders);
	}
	global.occluders = ds_list_create();
	if (instance_exists(oPauseMenu))
	{
		with (oGame)
		{
			event_user(0);
		}
	}
	room_goto(rLevel01);
}