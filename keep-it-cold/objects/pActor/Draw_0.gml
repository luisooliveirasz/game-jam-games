if (drawSelf) draw_self();


if (global.debug)
{
	var c = c_red;
	draw_rectangle_color(bbox_left, bbox_top, bbox_right, bbox_bottom, c, c, c, c, 1);
	
	c = c_blue;
	if (rad != 0)
	{
		draw_circle_color(x, y, rad, c, c, 1);
	}
}