owner = noone;

onBossTop = false;
yDis = 40;
accel = 0.3;

UpdatePosition = function()
{
	accel += 0.3;
	//if (owner.stMachine.State != BOSS_STATES.ATTACK_03)
	//{
	//	image_xscale = -owner.facing;
	//	sprite_index = sBossHatShadow;
	//	x = owner.x;
	//	y = owner.y;
	//	ystart = y;
	//	depth = owner.depth - 1;
	//}
	//else
	{
		y = min(ystart + yDis, y + accel);
		sprite_index = sBossHat;
	}
}
