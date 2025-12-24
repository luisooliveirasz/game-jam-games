//gpu_set_blendenable(0);
//gpu_set_colorwriteenable(0, 0, 0, 1);

//draw_set_alpha(0);
//var x1 = x - sprite_xoffset;
//var y1 = y - sprite_yoffset;
//draw_rectangle(x1, y1, x1 + sprite_width, y1 + sprite_height, 0);
//draw_set_alpha(1);

//gpu_set_colorwriteenable(1, 1, 1, 1);
//gpu_set_blendenable(1);

if (drawSelf)
{
	draw_sprite_ext(sprite_index, image_index, x, y, xScale, yScale, image_angle, image_blend, image_alpha);
}

if (global.debug)
{
	draw_rectangle_color(bbox_left, bbox_top, bbox_right, bbox_bottom, c_red, c_red, c_red, c_red, 1);
	draw_line_color(x - 2, y, x + 2, y, c_blue, c_blue);
	draw_line_color(x, y - 2, x, y + 2, c_blue, c_blue);
}


