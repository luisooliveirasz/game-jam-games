// Inherit the parent event
event_inherited();

runSpeed = 1.0;
escapeSpeed = 0.5;
runAcceleration = 0.2;

attacking = false;
attackRadius = 28;

attackWaitTime = room_speed * 0.5;
attackWaitTimer = 0;

attackSpeed = 3.5;

attackDirection = 0;
dashTime = room_speed * 0.35;
dashTimer = 0;

afterAttackWaitTime = room_speed * 1.5;
afterAttackWaitTimer = 0;

areaRadius = 96;
angle = 0;

trailColor = #6D85A5;

chargeSound = noone;
dashSound = noone;

OnAreaOverlap = function()
{
	angle++;
	
	var dir = point_direction(x, y, oPlayer.x, oPlayer.y);
	xSpeed = Approach(xSpeed, lengthdir_x(runSpeed, dir), runAcceleration);
	ySpeed = Approach(ySpeed, lengthdir_y(runSpeed, dir), runAcceleration);
}

OnAreaNotOverlap = function()
{
	angle = 0;
	
	xSpeed = Approach(xSpeed, 0, runAcceleration);
	ySpeed = Approach(ySpeed, 0, runAcceleration);
}
