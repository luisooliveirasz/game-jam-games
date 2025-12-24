var i = 0;
repeat (array_length(menuList))
{
	ds_grid_destroy(menuList[i++]);
}