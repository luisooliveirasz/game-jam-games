event_inherited();

areaRadius = 200;

teleportTimer = room_speed * random_range(8, 10);
knockbackMaxResistence = 1;

shootAnim = false;

shootTime = room_speed * 1.5;
shootTimer = shootTime;

trailColor = #6CB9C9;

playChargeSound = true;

OnAreaOverlap = function()
{
	if (!onPlasma && global.purifiedEnemy != id)
	{
		if (shootTimer > 0)
		{
			shootTimer--;
		}
		else if (global.purifiedEnemy != id || !onPlasma || !purified || canShoot)// Attack
		{
			shootAnim = true;
		}
	}
}

Teleport = function()
{
	minX = oCamera.x - oCamera.wHalf;
	minY = oCamera.y - oCamera.hHalf;
	
	maxX = minX + WIDTH;
	maxY = minY + HEIGHT;
	
	do
	{
		x = random_range(minX, maxX);
		y = random_range(minY, maxY);
	}
	until (instance_place(x, y, pSolid) == noone &&
		   point_distance(x, y, oPlayer.x, oPlayer.y) > 64)
}
