var lang = global.settings[$ "lang"];

DrawSetText(font, fa_center, fa_middle);
display_set_gui_size(width, height);

draw_set_color(c_black);
draw_rectangle(0, 0, width, height, 0);
draw_set_color(c_white);

//surface_set_target(surf);
var textSep = string_height(text[0][lang]);
var menuYPos = menuY - ((textLeng * textSep) * .5);
for (var i = 0; i < textLeng; i++)
{
	var txt = text[i][lang];
	
	draw_set_alpha(alpha);
	draw_text(menuX, round(menuYPos), txt);
	draw_set_alpha(1);
	
	//Extra spaces
	if (i = 0 || i == textLeng - 2)
	{
		menuYPos += textSep;
	}
	
	menuYPos += textSep;
}

//surface_reset_target();
display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);
DrawSetText(-1, -1, -1);