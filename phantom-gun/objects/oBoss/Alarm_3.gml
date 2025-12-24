var snd = choose(Boss_Shot_1, Boss_Shot_2, Boss_Shot_3, Boss_Shot_4, Boss_Shot_5, Boss_Shot_6);
audio_play_sound(snd, 0, false);

var dir = point_direction(x, y, oPlayer.x, oPlayer.y) + attack02BulletsDir;
var dist = 20;
var diff = 25;

var i = 0;
repeat (4)
{
	var currentDir = dir - (diff * 2) + (diff * i);
	var _x = x + lengthdir_x(dist, currentDir);
	var _y = y + lengthdir_y(dist, currentDir);
	var blt = instance_create_depth(_x, _y, depth, oBossBullet02);
	blt.direction = currentDir;
	blt.image_angle = blt.direction;
	blt._speed = 3.5;
	++i;
}

attack02Bullets--;
attack02BulletsDir += 15;
