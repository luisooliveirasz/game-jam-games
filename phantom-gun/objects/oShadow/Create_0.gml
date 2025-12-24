owner = noone;

fade = false;
fadeTime = 1;

UpdatePosition = function()
{
	if (owner != noone)
	{
		x = round(owner.x);
		y = ceil(owner.y);
		depth = owner.depth + 4;
	}
}

image_speed = 0;
