//Variable
var dsGrid = menuList[page];
var dsGridHeight = ds_grid_height(dsGrid);
var menuX = leftBorderX;
var text = dsGrid[# 0, 0][global.lang];
var textSep = string_height(text); //Set the distance between the options
var menuY = borderY;
var menuYTop = menuY;
var menuYPos = menuYTop;

//---Draw text---
display_set_gui_size(width, height);
DrawSet(c_white, alpha, fa_center, fa_top, font); //Set the font, halign and valign

if (MouseIsDragging() && !draggingVolume)
{
	var dsGrid = menuList[page];
	var dsGridHeight = ds_grid_height(dsGrid);
	
	var _minY = menuY;
	
	var oldSelection = currentSelection;
	currentSelection = max(0, min(dsGridHeight - 1, (device_mouse_y_to_gui(0) - _minY) div textSep));
	
	if (oldSelection != currentSelection)
	{
		currentSelectionYBuff = 0;
	}
}

//Loop through the menu options
for (var i = 0; i < dsGridHeight; i++)
{
	var txt = dsGrid[# 0, i][global.lang];
	var value = (dsGridHeight - 1);
	
	if (i != currentSelection)
	{
		menuX = leftBorderX;
		var color = defaultColor;
	}
	else //Is the current options selected
	{
		menuX = leftBorderX + menuXMargin;
		var color = selectedColor;
	}
	
	if (dsGrid[# 1, i] == MENU_TYPE.SHOW_TEXT)
	{
		var color = $F4F4F4;
		menuYPos += 16;
	}
	
	if (applyBuff)
	{
		timer++;
		if (i * (room_speed / 6) <= timer)
		{
			buff[i] += (buffTotal - buff[i]) / 15;
		}
		
		if (buff[dsGridHeight - 1] <= buffTotal + 2)
		{
			_end = true;
		}
	}
	
	if (applyBuff)
	{
		menuX = leftBorderX + buff[i];
	}
	
	if (dsGrid[# 1, i] == MENU_TYPE.SLIDER)
	{
		var value = SAVE_DATA[$ dsGrid[# 2, i]];
			
		if (value == 0)
		{
			color1 = defaultColor;
		}
		else
		{
			color1 = selectedColor;
		}
			
		if (value == 1)
		{
			color2 = defaultColor;
		}
		else
		{
			color2 = selectedColor;
		}
			
		txt += string(floor(value * 100)) + "%";
		//DrawTextOutlined(xx, menuYPos, str, color,, outline);
	}
	else if (dsGrid[# 1, i] == MENU_TYPE.TOGGLE)
	{
		var name = dsGrid[# 2, i];
		var yes = ["Yes", "Sim"];
		var no = ["No", "Não"];
		txt += (SAVE_DATA[$ name] ? yes[global.lang] : no[global.lang]);
		//DrawTextOutlined(_menuX, menuYPos, _str + " (F4)" , color,, outline);
	}
	
	if (i != currentSelection)
	{
		var color = defaultColor;
	}
	else //Is the current options selected
	{
		//var _siner = sin(siner * .15) * 2;
		var color = selectedColor;
		//DrawSpriteOutlined(sMenuPointer, 0, menuX - (string_width(txt) * .5) + (sin(get_timer() * .000001) * 2) - 6, menuYPos + (string_height(txt) *.5) - 4, 1, 1, 2); 
		//DrawSpriteOutlined(sMenuPointer, 0, menuX + (string_width(txt) * .5) - (sin(get_timer() * .000001) * 2) + 6, menuYPos + (string_height(txt) *.5) - 4, -1, 1, 2);
	}
	
	DrawTextOutlined(floor(menuX), menuYPos + yBuff[i] + (i == currentSelection ? currentSelectionYBuff : 0), txt, color, #0D001A, outline);
	
	menuYPos += textSep;
}

//Reset the configs
DrawReset();
display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);