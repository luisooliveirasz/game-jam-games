// Inherit the parent event
event_inherited();

// Start invincible
invincible = true;

tangible = false;
life = 2;

shadowType = SHADOW_TYPES.NORMAL;

fly = false;

walkSpeed = 0.5;
walkAccel = 0.15;
walkDeccel = 0.11;

walking = false;

invincibleTimer = invincibleTime;

drawShadow = false;

OnAreaOverlap = function()
{
	if (alarm_get(3) == -1)
	{
		alarm[3] = 5;
	}
	
	walking = true;
	
	var dir = point_direction(x, y, oPlayer.x, oPlayer.y);
	xSpeed = Approach(xSpeed, lengthdir_x(walkSpeed, dir), walkAccel);
	ySpeed = Approach(ySpeed, lengthdir_y(walkSpeed, dir), walkAccel);
}

OnAreaNotOverlap = function()
{
	walking = false;
	
	xSpeed = Approach(xSpeed, 0, walkDeccel);
	ySpeed = Approach(ySpeed, 0, walkDeccel);
}
