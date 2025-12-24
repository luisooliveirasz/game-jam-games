if (other.invincible)
{
	exit;
}

var dir = point_direction(x, y, other.x, other.y);
var _knockbackForce = knockbackForce;

with (other)
{
	if (object_index == oEnemy3)
	{
		//life--;
		flash = 3;
		//knockbackForceX = lengthdir_x(2.5, dir);
		//knockbackForceY = lengthdir_y(2.5, dir);
	}
	else
	{
		//knockbackForceX = lengthdir_x(_knockbackForce, dir);
		//knockbackForceY = lengthdir_y(_knockbackForce, dir);
	}
	
	var snd = choose(Monster_Impact_1, Monster_Impact_2, Monster_Impact_3, Monster_Impact_4, Monster_Impact_5, Monster_Impact_6);
	audio_play_sound(snd, 0, false);
	
	knockbackResistence--;
	
	invincibleTimer = invincibleTime;
}
instance_destroy();
