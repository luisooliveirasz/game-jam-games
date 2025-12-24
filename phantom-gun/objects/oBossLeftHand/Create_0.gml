owner = noone;
dis = 0;
realDir = 0;
z = 0;
siner = 180;
open = false;

UpdatePosition = function()
{
	x = owner.x + lengthdir_x(dis, realDir);
	y = owner.y + lengthdir_y(dis, realDir);
	depth = -bbox_bottom - 1;
	
	realDir = lerp(realDir, direction, 0.15);
	
	siner++;
	siner %= 360;
	z = sin(siner * 0.02) * 3;
}
