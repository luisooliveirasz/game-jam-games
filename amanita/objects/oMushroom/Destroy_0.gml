if (effect != -1)
{
	MushroomAdd(effect);
	global.itemSelected = ds_list_find_index(global.inventory, effect);
}

if (arrow != -1)
{
	var a = instance_create_depth(x, y - 64, 0, oArrow);
	a.image_index = arrow;
}