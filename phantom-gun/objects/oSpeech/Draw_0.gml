var sep = 14;

if (disappearTimer <= 0)
{
	visible = false;
}

if (currentText == "")
{
	//exit;
}

if (string_count("\n", currentText) != string_count("\n", options[2][global.lang]) && currentText != options[3][global.lang])
{
	draw_set_font(font);

	width = string_width(currentText);
	var border = 4;
	draw_sprite_ext(sSpeech, 0, x, y, ((width + border * 2) / sprite_get_width(sprite_index)), 1, 0, c_white, 1);
	
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(#6CB9C9);
	draw_text_ext(x, ceil(y - sprite_height * 0.5) - 1, currentText, sep, -1);
	draw_set_color(c_white);
	draw_set_halign(-1);
	draw_set_valign(-1);
	
	draw_set_font(-1);
	
	draw_sprite(sArrow, 0, x, y - 2);
}
else
{
	draw_set_font(font);

	width = string_width(currentText);
	var border = 4;
	draw_sprite_ext(sSpeech, 0, x, y, ((width + border * 2) / sprite_get_width(sprite_index)), ((string_height(text) - 2) / sprite_get_height(sprite_index)), 0, c_white, 1);
	
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(#6CB9C9);
	draw_text_ext(x, ceil(y - sprite_height), currentText, sep, -1);
	draw_set_color(c_white);
	draw_set_halign(-1);
	draw_set_valign(-1);

	draw_set_font(-1);

	draw_sprite(sArrow, 0, x, y - 2);
}

