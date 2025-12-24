y -= 0.3;

image_alpha -= 0.05;

depth = -bbox_bottom;

if (image_alpha == 0)
{
	instance_destroy();
}
