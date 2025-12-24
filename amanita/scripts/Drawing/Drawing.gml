/// @param x
/// @param y
/// @param string
/// @param color
/// @param [outlineColor=c_black]
/// @param [width=1]
function DrawTextOutlined(xx, yy, str, color, outlineColor = c_black, width = 1)
{
	draw_set_colour(outlineColor);
	draw_text(xx - width, yy, str);
	draw_text(xx + width, yy, str);
	draw_text(xx, yy - width, str);
	draw_text(xx, yy + width, str);
	draw_text(xx + width, yy + width, str);
	draw_text(xx - width, yy - width, str);
	draw_text(xx + width, yy - width, str);
	draw_text(xx - width, yy + width, str);
	draw_set_colour(color);
	draw_text(xx, yy, str);
	draw_set_colour(c_white);
}

/// @param sprite
/// @param subimg
/// @param x
/// @param y
/// @param xscale
/// @param yscale
/// @param [outlineColor=c_black]
/// @param [width=1]
function DrawSpriteOutlined(spr, img, xx, yy, xs, ys, c = c_black, w = 1)
{
	gpu_set_fog(1, c, 1, 0);
	draw_sprite_ext(spr, img, xx - w, yy, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx + w, yy, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx, yy - w, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx, yy + w, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx + w, yy + w, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx - w, yy - w, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx + w, yy - w, xs, ys, 0, c_white, 1);
	draw_sprite_ext(spr, img, xx - w, yy + w, xs, ys, 0, c_white, 1);
	gpu_set_fog(0, c_white, 0, 0);
	draw_sprite_ext(spr, img, xx, yy, xs, ys, 0, c_white, 1);
}

function DrawSetText(font, halign, valign, color = c_white)
{
	draw_set_font(font);
	draw_set_halign(halign);
	draw_set_valign(valign);
	draw_set_color(color);
}

function DrawRectangleWidth(x1, y1, x2, y2, w, color)
{
	draw_line_width_color(x1 - w, y1 - w / 2, x2, y1 - w / 2, w, color, color); //Top
	draw_line_width_color(x2 - w / 2, y1 - w / 2, x2 - w / 2, y2 - w / 2, w, color, color); //Right
	draw_line_width_color(x1 - w, y2, x2, y2, w, color, color); //Bottom
	draw_line_width_color(x1 - w / 2, y1 + w / 2, x1 - w / 2, y2 - w / 2, w, color, color); //Left
}