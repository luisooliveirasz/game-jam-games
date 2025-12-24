if (other.invincible)
{
	exit;
}

var dir = point_direction(x, y, other.x, other.y);
var _knockbackForce = knockbackForce;

with (other)
{
	if (object_index == oEnemy2)
	{
		//bubbleBlockingTimer = bubbleBlockingTime;
	}
	else if (object_index == oEnemy3 || object_index == oMiniEnemy3)
	{
		var snd = choose(Hit_1, Hit_2, Hit_3, Hit_4, Hit_5, Hit_6);
		audio_play_sound(snd, 0, false);
		
		life--;
		flash = 3;
		knockbackForceX = lengthdir_x(2.5, dir);
		knockbackForceY = lengthdir_y(2.5, dir);
	}
	else
	{
		knockbackForceX = lengthdir_x(_knockbackForce, dir);
		knockbackForceY = lengthdir_y(_knockbackForce, dir);
	}
	invincibleTimer = invincibleTime;
}
