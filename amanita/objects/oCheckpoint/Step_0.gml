if (place_meeting(x, y, oPlayer))
{
	if (instance_exists(point))
	{
		global.playerSpawnX[global.levelRoom] = point.x;
		global.playerSpawnY[global.levelRoom] = point.y;
		global.playerSpawnFace[global.levelRoom] = playerFace;
		instance_destroy();
		instance_destroy(point);
	}
	else
	{
		Show("Bug: checkpoint marker doesn't exists");
	}
}

visible = DEBUG_MODE;