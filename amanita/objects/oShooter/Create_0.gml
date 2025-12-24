xScale = 1;
yScale = 1;


waitTimer = 0;

direction = image_angle + 90;

mode = 0;

shoot = function()
{
	var blt = instance_create_depth(image_xscale == 1 ? bbox_right : bbox_left, bbox_bottom - ((bbox_bottom - bbox_top) * 0.5) - 1, depth, oShooterBullet);
	blt.speed = 2.0 * image_xscale;
	
	xScale = 0.8;
	yScale = 1.2;
}

image_speed = 0;
rad = 212 + (16 * 8);