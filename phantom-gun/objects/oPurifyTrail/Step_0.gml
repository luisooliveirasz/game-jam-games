if (global.purifiedEnemy != owner)
{
	image_alpha = Approach(image_alpha, 0, alphaDecrease);
	speed = Approach(speed, 0, speedDecrease);
}
else
{
	image_xscale = Approach(image_xscale, 0, scaleDecrease);
	image_yscale = Approach(image_yscale, 0, scaleDecrease);
	
	if (image_xscale < 0.75)
	{
		image_alpha = Approach(image_alpha, 0, alphaDecrease);
	}
	
	if (image_alpha == 0)
	{
		instance_destroy();
	}
}

if (instance_exists(owner))
{
	depth = owner.depth + 2;
}
