if (timer > 0)
{
	timer--;
}
else
{
	image_alpha -= 0.02;
}

speed = max(speed - 0.15, 0);

if (image_alpha <= 0)
{
	instance_destroy();
}

depth = -bbox_bottom;
