instance_create_depth(x, y, depth, oVaseExplosion);
var snd = choose(Vase_Break_1, Vase_Break_2, Vase_Break_3, Vase_Break_4, Vase_Break_5, Vase_Break_6);
audio_play_sound(snd, 0, false);

repeat (irandom_range(2, 4))
{
	var piece = instance_create_depth(x, y, depth, oVasePieces);
	piece.direction = irandom_range(direction - 90, direction + 90);
	piece.speed = 3.0;
}

var chance = random(1);

if (chance < 0.50)
{
	//var dir = point_direction(x, y, oPlayer.x, oPlayer.y) - 180;
	//var _speed = 3.0;
	
	//var heart = instance_create_depth(x, y, depth, oCollectibleHeart);
	//heart.xSpeed = lengthdir_x(_speed, dir);
	//heart.ySpeed = lengthdir_y(_speed, dir);
	var dir = point_direction(x, y, oPlayer.x, oPlayer.y) - 180;
	var _speed = 3.0;
	
	var coin = instance_create_depth(x, y, depth, oCoin);
	coin.xSpeed = lengthdir_x(_speed, dir);
	coin.ySpeed = lengthdir_y(_speed, dir);
}

array_push(global.roomsDeadInstances, id);
