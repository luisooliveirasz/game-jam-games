if (smashed)
{
	image_xscale = lerp(image_xscale, 0, .15);
	image_yscale = lerp(image_yscale, 0, .15);
}

if (abs(image_xscale) < 0.05)
{
	instance_destroy();
}