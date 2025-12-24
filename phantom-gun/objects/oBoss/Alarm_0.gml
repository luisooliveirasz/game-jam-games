with (instance_create_depth(x, y - z, depth + 1, oPurifyTrail))
{
	var dir = point_direction(x, y, oPlayer.x, oPlayer.y);
	owner = other.id;
	direction = dir;
	speed = 2.0;
	sprite_index = sBossNoHat;
	color = #6CB9C9;
	alphaDecrease = 0.18;
}
