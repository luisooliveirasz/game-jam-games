draw_sprite_ext(sprite_index, image_index, round(x), ceil(y), xScale * facing * mushXScale, yScale * mushYScale, image_angle, image_blend, image_alpha);

if (flash > 0)
{
	gpu_set_fog(true, c_white, 0, 1);
	draw_sprite_ext(sprite_index, image_index, round(x), ceil(y), xScale * facing * mushXScale, yScale * mushYScale, image_angle, image_blend, image_alpha);
	gpu_set_fog(false, c_black, 0, 0);
	flash--;
}

if (DEBUG_MODE)
{
	draw_set_color(c_red);
	draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);
	draw_set_color(c_white);
	
	draw_point(global.playerLastX, global.playerLastY);
}