//Variables
var lang = global.settings[$ "lang"];
var dsGrid = menuList[page];
var dsGridHeight = ds_grid_height(dsGrid);
var menuX = leftBorderX;
var text = dsGrid[# 0, 0][lang];
var textSep = string_height(text) * 2.0; //Set the distance between the options
var menuY = borderY;
var menuYTop = menuY;
var menuYPos = menuYTop;

//---Draw text---
//SetDisplayTexfilter(0, width, height);
display_set_gui_size(width, height);
DrawSetText(font, fa_left, fa_top); //Set the font, halign and valign

//Loop through the menu options
for (var i = 0; i < dsGridHeight; i++)
{
	var txt = dsGrid[# 0, i][lang];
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
			//Start the game
			with (oIceCreamTent)
			{
				sprite_index = sIceCreamTentStart;
				image_index = 0;
			}
			//global.started = 1;
			instance_destroy();
		}
	}
	
	if (applyBuff)
	{
		menuX = leftBorderX + buff[i];
	}
	
	if (i == currentSelection)
	{
		draw_sprite_ext(sIceCream, 0, menuX - (sprite_get_width(sIceCream) * .5), menuYPos - 4, 2.5, 2.5, 0, c_white, 1);
	}
	
	DrawTextOutlined(floor(menuX), menuYPos, txt, color,, outline);
	
	menuYPos += textSep;
}

menuYPos = menuYTop;

menuY = height - borderY;
for (var i = 0; i < dsGridHeight; i++)
{
	var currentText = dsGrid[# 0, i][lang];
	var selected = i == currentSelection;
	
	if (!selected)
	{
		var _menuX = leftBorderX;
		var color = defaultColor;
	}
	else //Is the current options selected
	{
		var _menuX = leftBorderX + menuXMargin;
		var color = selectedColor;
	}
	
	_menuX += string_width(currentText + " ");
	
	if (dsGrid[# 1, i] == MENU_TYPE.SLIDER)
	{
		var value = global.settings[$ dsGrid[# 2, i]];
			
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
			
		var xx = (selected ? _menuX + sliderBuffX : _menuX);
		var str = string(floor(value * 100)) + "%";
		DrawTextOutlined(xx, menuYPos, str, color,, outline);
	}
	else if (dsGrid[# 1, i] == MENU_TYPE.TOGGLE)
	{
		var name = dsGrid[# 2, i];
		var yes = ["Sim", "Yes", "Si"];
		var no = ["Não", "No", "No"];
		var _str = global.settings[$ name] ? yes[lang] : no[lang];
		DrawTextOutlined(_menuX, menuYPos, _str + " (F4)" , color,, outline);
	}
	
	menuYPos += textSep;
}

//Reset the configs
DrawSetText(-1, -1, -1);
SetDisplayTexfilter(0, DISPLAY_WIDTH, DISPLAY_HEIGHT);