/// @description draw_text_outlined(x, y, string, colour, outline_colour)
/// @param x
/// @param y
/// @param string
/// @param color
/// @param outlineColor
/// @param [width=1]
function DrawTextOutlined(xx, yy, str, color, outlineColor = c_black, width = 1) {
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
//function DrawTextOutlined(xx, yy, str, color, outlineColor = c_black, width = 1, xscale, yscale) {
//	draw_set_colour(outlineColor);
//	draw_text_transformed(xx - width, yy, str, xscale, yscale, 0);
//	draw_text_transformed(xx + width, yy, str, xscale, yscale, 0);
//	draw_text_transformed(xx, yy - width, str, xscale, yscale, 0);
//	draw_text_transformed(xx, yy + width, str, xscale, yscale, 0);
//	draw_text_transformed(xx + width, yy + width, str, xscale, yscale, 0);
//	draw_text_transformed(xx - width, yy - width, str, xscale, yscale, 0);
//	draw_text_transformed(xx + width, yy - width, str, xscale, yscale, 0);
//	draw_text_transformed(xx - width, yy + width, str, xscale, yscale, 0);
//	draw_set_colour(color);
//	draw_text_transformed(xx, yy, str, xscale, yscale, 0);
//	draw_set_colour(c_white);
//}