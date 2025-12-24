var snd = choose(Boss_Shot_1, Boss_Shot_2, Boss_Shot_3, Boss_Shot_4, Boss_Shot_5, Boss_Shot_6);
audio_play_sound(snd, 0, false);

var rotBullet = instance_nearest(oPlayer.x, oPlayer.y, oBossRotatingBullets);
var blt = instance_create_depth(rotBullet.x, rotBullet.y, depth, oBossBullet01);
blt.direction = point_direction(x, y, oPlayer.x, oPlayer.y);
blt.image_angle = blt.direction;
blt.speed = 3.5;

instance_destroy(rotBullet);

bullets--;

var num = instance_number(oBossRotatingBullets);
var angleIncrease = 360 / num;
var i = 0;
repeat (num)
{
	instance_find(oBossRotatingBullets, i).direction = angleIncrease * i;
	++i;
}
