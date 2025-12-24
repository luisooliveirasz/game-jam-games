// Inherit the parent event
event_inherited();

var dir = direction;
if (!position_meeting(x + lengthdir_x(1, dir), y + lengthdir_y(1, dir), oWall))
{
	direction -= 90;
}

image_angle = LerpDirection(image_angle, direction, 0.15);

direction %= 360;

hspd = lengthdir_x(spd, direction);
vspd = lengthdir_y(spd, direction);