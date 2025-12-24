draw_sprite_ext(sprite_index, image_index, round(x), ceil(y), xScale * facing * image_xscale, yScale * image_yscale, image_angle, image_blend, image_alpha);

if (DEBUG_MODE)
{
	draw_set_color(c_red);
	draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);
	draw_set_color(c_white);
}