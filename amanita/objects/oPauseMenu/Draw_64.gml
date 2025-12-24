display_set_gui_size(width, height);
//Variables
var dsGrid = menuList[page];
var dsGridHeight = ds_grid_height(dsGrid);
var menuX = width * .5;
var text = dsGrid[# 0, 0];
var textSep = string_height(text) * 2.0; //Set the distance between the options
var menuY = height * .5;
var menuYTop = menuY - ((textSep * (dsGridHeight - 3)) * .5);
var menuYPos = menuYTop;

draw_set_alpha(.85);
var c = c_black;
draw_rectangle_color(0, 0, width, height, c, c, c, c, 0);
draw_set_alpha(1);

//---Draw text---
//SetDisplayTexfilter(0, width, height);
DrawSetText(font, fa_center, fa_middle); //Set the font, halign and valign

var pausedText = "-Paused-";
draw_text_color(menuX, menuYPos - (textSep * 2), pausedText, c_white, c_white, c_white, c_white, 1);

//Loop through the menu options
for (var i = 0; i < dsGridHeight; i++)
{
	var txt = dsGrid[# 0, i];
	var value = (dsGridHeight - 1);
	
	if (dsGrid[# 1, i] == MENU_TYPE.SLIDER)
	{
		var value = SAVE_DATA[$ dsGrid[# 2, i]];
		txt += string(floor(value * 100)) + "%";
	}
	else if (dsGrid[# 1, i] == MENU_TYPE.TOGGLE)
	{
		var name = dsGrid[# 2, i];
		var yes = "Yes";
		var no = "No";
		txt += (SAVE_DATA[$ name] ? yes : no) + " (F4)";
		//DrawTextOutlined(_menuX, menuYPos, _str + " (F4)" , color,, 3);
	}
	
	if (i != currentSelection)
	{
		var color = defaultColor;
	}
	else //Is the current options selected
	{
		var _siner = sin(siner * .15) * 2;
		var color = selectedColor;
		draw_sprite_ext(sMenuPointer, 0, menuX - (string_width(txt) * .5) - string_width(" ") + _siner, menuYPos-2, 1.5, 1.5  , 0, c_white, 1); 
		draw_sprite_ext(sMenuPointer, 0, menuX + (string_width(txt) * .5) + string_width(" ") - _siner, menuYPos-2, -1.5, -1.5, 0, c_white, 1);
	}
	
	if (dsGrid[# 1, i] == MENU_TYPE.SHOW_TEXT)
	{
		var color = $F4F4F4;
		menuYPos += 16;
	}
	
	draw_text(menuX, menuYPos, txt);
	
	menuYPos += textSep;
}

//Reset the configs
DrawSetText(-1, -1, -1);
display_set_gui_size(DISP_WIDTH, DISP_HEIGHT);