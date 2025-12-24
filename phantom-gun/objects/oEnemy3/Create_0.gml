// Inherit the parent event
event_inherited();

life = 4;

tangible = false;

shadowType = SHADOW_TYPES.HUGE;

// Placeholder
xScale = 1;
yScale = 1;
maxXScale = 1;
maxYScale = 1;

fly = false;

walkSpeed = 0.5;
walkAccel = 0.15;
walkDeccel = 0.11;

walking = false;

knockbackMaxResistence = 2;

drawShadow = false;

Explode = function()
{
	var dir = point_direction(x, y, oPlayer.x, oPlayer.y) - 180;
	var _speed = 3.0;
	
	var enemy1 = instance_create_depth(x, y, depth, oMiniEnemy3);
	enemy1.xSpeed = lengthdir_x(_speed, dir);
	enemy1.ySpeed = lengthdir_y(_speed, dir);
	
	dir = random_range(dir - 135, dir + 135);
	
	var enemy1 = instance_create_depth(x, y, depth, oMiniEnemy3);
	enemy1.xSpeed = lengthdir_x(_speed, dir);
	enemy1.ySpeed = lengthdir_y(_speed, dir);
}

OnAreaOverlap = function()
{
	if (alarm_get(3) == -1)
	{
		alarm[3] = 5;
	}
	
	image_speed = 1;
	walking = true;
	
	var dir = point_direction(x, y, oPlayer.x, oPlayer.y);
	xSpeed = Approach(xSpeed, lengthdir_x(walkSpeed, dir), walkAccel);
	ySpeed = Approach(ySpeed, lengthdir_y(walkSpeed, dir), walkAccel);
}

OnAreaNotOverlap = function()
{
	image_index = 0;
	image_speed = 0;
	walking = false;
	
	xSpeed = Approach(xSpeed, 0, walkDeccel);
	ySpeed = Approach(ySpeed, 0, walkDeccel);
}
