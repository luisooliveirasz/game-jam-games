if (fade)
{
	image_alpha = max(0, image_alpha - (fadeTime / 60));
}
else
{
	image_alpha = min(1, image_alpha + (fadeTime / 60));
}
