// Inherit the parent event
event_inherited();

if (collected)
{
	shadowAlpha -= 0.05;
	image_xscale = lerp(image_xscale, 0, .15);
	
	if (image_xscale <= 0.01)
	{
		instance_destroy();
	}
}
