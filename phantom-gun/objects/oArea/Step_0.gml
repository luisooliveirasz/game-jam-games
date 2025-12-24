var list = ds_list_create();

instance_place_list(x, y, pEnemy, list, false); // Detect the enemies in the area

if (!ds_list_empty(list))
{
	clear = false;
}
else
{
	clear = true;
}

ds_list_destroy(list);
