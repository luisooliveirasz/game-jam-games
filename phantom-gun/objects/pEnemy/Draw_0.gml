var ix = round(x);
var iy = ceil(y);

if (!purified)
{
	draw_sprite_ext(sprite_index, image_index, ix + xBuff, iy - z, xScale * facing, yScale, image_angle, image_blend, image_alpha);
}
else
{
	DrawPurified(ix, iy);
}

if (global.debug)
{
	var color = areaOverlapping ? c_green : c_red;
	draw_set_color(color);
	draw_circle(ix, iy, areaRadius, true);
	draw_set_color(c_white);
}

if (flash > 0)
{
	gpu_set_fog(true, c_white, 1, 0);
	draw_sprite_ext(sprite_index, image_index, ix, iy - z, xScale * facing, yScale, image_angle, image_blend, image_alpha);
	gpu_set_fog(false, c_black, 0, 0);
	flash--;
}

if (onPlasma)
{
	draw_sprite_ext(sPlasmaKnockback, 0, round(x), ceil(y), 1, 1, 0, c_white, 1);
}
