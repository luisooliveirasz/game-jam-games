if (global.playerSpawnX[global.levelRoom] != -1)
{
	x = global.playerSpawnX[global.levelRoom];
	y = global.playerSpawnY[global.levelRoom];
}

if (global.playerSpawnFace[global.levelRoom] != 0)
{
	facing = global.playerSpawnFace[global.levelRoom];
}

with (oCamera)
{
	if (instance_exists(target))
	{
		x = target.x;
		y = target.y;
		xstart = target.x;
		ystart = target.y;
	}

	xTo = xstart;
	yTo = ystart;
}