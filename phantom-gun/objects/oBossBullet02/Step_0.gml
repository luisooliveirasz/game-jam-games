if (!self._static)
{
	speed = _speed;
}

image_xscale = lerp(image_xscale, 1, 0.15);
image_yscale = lerp(image_yscale, 1, 0.15);

if (image_xscale >= 0.99)
{
	self._static = false;
}
