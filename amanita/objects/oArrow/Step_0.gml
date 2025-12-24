x = xstart + sin(siner * 0.03) * 3;

if (timer > 0)
{
	image_alpha = min(image_alpha + .05, 1);
	timer--;
}
else
{
	if (image_alpha <= .01)
	{
		instance_destroy();
	}
	image_alpha -= .05;
}

siner++;