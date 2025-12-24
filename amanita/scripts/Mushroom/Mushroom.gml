function MushroomAlphaApply()
{
	image_alpha = Approach(image_alpha, global.mushroomEffectAlpha, 0.05);
}

function MushroomEffectSet(effect)
{
	if (global.mushroomCurrentEffect != -1)
	{
		return;
	}
	
	global.mushroomCurrentEffect = effect;
	global.mushroomTimer = global.mushroomTime;
}

function MushroomEffectReset()
{
	global.mushroomCurrentEffect = -1;
	global.mushroomTimer = 0;
}

function MushroomAdd(effect)
{
	ds_list_add(global.inventory, effect);
}