if (owner != noone)
{
	x = owner.x + lengthdir_x(dis, realDir + rotDir);
	y = owner.y + owner.rotBulletYOffset + lengthdir_y(dis * 0.5, realDir + rotDir);
	rotDir += 3;
	depth = -bbox_bottom;
}
realDis = lerp(realDis, dis, 0.15);
realDir = lerp(realDir, direction, 0.15);
