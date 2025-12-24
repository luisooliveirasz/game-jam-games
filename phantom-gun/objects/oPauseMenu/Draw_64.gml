draw_set_font(font);
//Variables
var dsGrid = menuList[page];
var dsGridHeight = ds_grid_height(dsGrid);

DrawSet(c_white, 1, fa_center, fa_middle, font); //Set the font, halign and valign
display_set_gui_size(width, height);

var menuX = width * .5;
var text = "M";
var textSep = string_height(text) * 1.125; //Set the distance between the options
var menuY = height * 0.5;
var menuYTop = menuY - ((textSep * (dsGridHeight - 3)) * 0.5);
var menuYPos = menuYTop;

draw_set_alpha(.85);
var c = c_black;
draw_rectangle_color(0, 0, width, height, c, c, c, c, 0);
draw_set_alpha(1);

if (MouseIsDragging() && !draggingVolume)
{
	var dsGrid = menuList[page];
	var dsGridHeight = ds_grid_height(dsGrid);
	
	if (page == MENU_PAGE.OPTIONS)
	{
		var _minY = height * 0.5 - (string_height(text) * 1.5);
	}
	else
	{
		var _minY = height * 0.5 - (string_height(text));
	}
	
	var oldSelection = currentSelection;
	currentSelection = max(0, min(dsGridHeight - 1, (device_mouse_y_to_gui(0) - _minY) div textSep));
	
	if (oldSelection != currentSelection)
	{
		currentSelectionYBuff = 0;
	}
}

//---Draw text---
if (!SAVE_DATA[$ "speedrunMode"])
{
	var pausedText = ["-Paused-", "Pausado"];
}
else
{
	var time = oHUD.GetSpeedrunTimer();
	var pausedText = ["-Paused: " + time + "-", "-Pausado: " + time + "-"];
}

DrawTextOutlined(menuX, menuYPos - (textSep * 2), pausedText[global.lang], defaultColor,, 2);

//Loop through the menu options
for (var i = 0; i < dsGridHeight; i++)
{
	var txt = dsGrid[# 0, i][global.lang];
	var value = (dsGridHeight - 1);
	
	if (dsGrid[# 1, i] == MENU_TYPE.SLIDER)
	{
		var value = SAVE_DATA[$ dsGrid[# 2, i]];
		txt += string(floor(value * 100)) + "%";
	}
	else if (dsGrid[# 1, i] == MENU_TYPE.TOGGLE)
	{
		var name = dsGrid[# 2, i];
		var yes = ["Yes", "Sim"];
		var no = ["No", "Não"];
		txt += (SAVE_DATA[$ name] ? yes[global.lang] : no[global.lang]);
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
		//DrawSpriteOutlined(sMenuPointer, 0, menuX - (string_width(txt) * .5) - string_width(" ") + _siner, menuYPos - 4, 1, 1, 2); 
		//DrawSpriteOutlined(sMenuPointer, 0, menuX + (string_width(txt) * .5) + string_width(" ") - _siner, menuYPos - 4, -1, 1, 2);
	}
	
	if (dsGrid[# 1, i] == MENU_TYPE.SHOW_TEXT)
	{
		var color = $F4F4F4;
		menuYPos += 64;
	}
	
	DrawTextOutlined(menuX, menuYPos + (i == currentSelection ? currentSelectionYBuff : 0), txt, color, #0D001A, 1);
	
	menuYPos += textSep;
}

//Reset the configs
DrawReset();
display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);
