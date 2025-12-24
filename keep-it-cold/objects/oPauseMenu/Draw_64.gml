//Variables
var lang = global.settings[$ "lang"]
var dsGrid = menuList[page];
var dsGridHeight = ds_grid_height(dsGrid);
var menuX = width * .5;
var text = dsGrid[# 0, 0][lang];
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
display_set_gui_size(width, height);
DrawSetText(font, fa_center, fa_middle); //Set the font, halign and valign

var pausedText = ["-Pausado-", "-Paused-", "-Pausado-"];
DrawTextOutlined(menuX, menuYPos - (textSep * 2), pausedText[lang], c_white,, 2);

//Loop through the menu options
for (var i = 0; i < dsGridHeight; i++)
{
	var txt = dsGrid[# 0, i][lang];
	var value = (dsGridHeight - 1);
	
	if (dsGrid[# 1, i] == MENU_TYPE.SLIDER)
	{
		var value = global.settings[$ dsGrid[# 2, i]];
		txt += string(floor(value * 100)) + "%";
	}
	else if (dsGrid[# 1, i] == MENU_TYPE.TOGGLE)
	{
		var name = dsGrid[# 2, i];
		var yes = ["Sim", "Yes", "Si"];
		var no = ["Não", "No", "No"];
		txt += (global.settings[$ name] ? yes[lang] : no[lang]) + " (F4)";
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
		DrawSpriteOutlined(sPointer, 0, menuX - (string_width(txt) * .5) - string_width(" ") + _siner, menuYPos - 4, 3, 3, 2); 
		DrawSpriteOutlined(sPointer, 0, menuX + (string_width(txt) * .5) + string_width(" ") - _siner, menuYPos - 4, -3, 3, 2);
	}
	
	if (dsGrid[# 1, i] == MENU_TYPE.SHOW_TEXT)
	{
		var color = $F4F4F4;
		menuYPos += 64;
	}
	
	DrawTextOutlined(menuX, menuYPos, txt, color,, 2);
	
	menuYPos += textSep;
}

//Reset the configs
DrawSetText(-1, -1, -1);
SetDisplayTexfilter(0, DISPLAY_WIDTH, DISPLAY_HEIGHT); 