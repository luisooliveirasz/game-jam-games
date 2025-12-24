for (var i = 0; i < array_length(global.roomsDeadInstances); i++)
{
	if (global.roomsDeadInstances[i] == id)
	{
		instance_destroy(id, false);
		exit;
	}
}

event_inherited();

tangible = true;
ectoplasm = 5;

stunned = false;
stunTime = room_speed * 5;
stunTimer = 0;

areaRadius = 64;
areaOverlapping = false;

tryingToEscape = false;
escapeSpeed = 0.5;

purified = false;

siner = random(360);

areaRadius = 128;

purifyTimer = global.purifyTime;

xBuff = 0;

fly = true;

invincible = false;
invincibleTime = room_speed * 0.5;
invincibleTimer = 0;

spriteY = 0;

knockbackMaxResistence = 1;
knockbackResistence = 1;
knockbackTime = room_speed * 2;
knockbackTimer = 0;
onPlasma = false;
canShoot = true;

applyYSort = false;

trailColor = #FFFFFF;

drawShadow = false;
shadow = instance_create_depth(x, y, depth, oShadow);
shadow.owner = id;
alarm[6] = 1;

Destroy = function()
{
	if (Chance(0.5))
	{
		var dir = point_direction(x, y, oPlayer.x, oPlayer.y) - 180;
		var _speed = 1.0;
	
		var coin = instance_create_depth(x, spriteY, depth, oCoin);
		coin.xSpeed = lengthdir_x(_speed, dir);
		coin.ySpeed = lengthdir_y(_speed, dir);
	}
}

DrawPurified = function(_x, _y)
{
	var sine = sin(get_timer() * 0.00005) * 2;
	var dir = point_direction(x, y, oPlayer.x, oPlayer.y) - 180;
	draw_sprite_ext(sprite_index, image_index, _x + lengthdir_x(sine, dir), _y - z + lengthdir_y(sine, dir), xScale * facing, yScale, image_angle, image_blend, image_alpha);
}

OnAreaOverlap = function()
{
	
	
}

OnAreaNotOverlap = function()
{
	
}

Onpurified = function()
{
	
}

Die = function()
{
	
}

EndStep = function()
{
	depth = -y;
	shadow.UpdatePosition();
}
