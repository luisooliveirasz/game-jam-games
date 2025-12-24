if (!is_undefined(menuList))
{
var i = 0;
repeat (array_length(menuList))
{
	ds_grid_destroy(menuList[i++]);
}
}