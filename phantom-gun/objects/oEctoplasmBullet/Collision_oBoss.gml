if (other.invincible)
{
	exit;
}

var dir = point_direction(x, y, other.x, other.y);
var _knockbackForce = knockbackForce;

with (other)
{
	if (life > 0)
	{
		life -= 50;
	}
	
	flash = 3;
	knockbackForceX = lengthdir_x(2.5, dir);
	knockbackForceY = lengthdir_y(2.5, dir);
	invincibleTimer = invincibleTime;
}
instance_destroy();
