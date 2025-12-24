if (!bah)
{
//Variables
var dsGrid = menuList[page];
var dsGridHeight = ds_grid_height(dsGrid);
var menuX = leftBorderX;
var text = dsGrid[# 0, 0];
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
	var txt = dsGrid[# 0, i];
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
			if (audio_is_playing(menu_loop))
			{
				audio_stop_sound(menu_loop);
			}
			
			if (audio_is_playing(menu_intro))
			{
				audio_stop_sound(menu_intro);
			}
			
			global.started = true;
			
			audio_play_sound(mGameplay, 1, 1);
			with (oGame)
			{
				musicVolume = 1;
			}
			
			//global.started = 1;
			instance_destroy();
			bah = true;
			exit;
		}
	}
	
	if (applyBuff)
	{
		menuX = leftBorderX + buff[i];
	}
	
	if (i == currentSelection)
	{
		draw_sprite_ext(sMushrooms, i % sprite_get_number(sMushrooms), menuX - (sprite_get_width(sMushrooms) * 1.75), menuYPos - 16 + (sprite_get_height(sMushrooms) * 3.0), 2.5, 2.5, 0, c_white, 1);
	} 
	
	DrawTextOutlined(floor(menuX), menuYPos, txt, color,, 0);
	
	menuYPos += textSep;
}

menuYPos = menuYTop;

menuY = height - borderY;
for (var i = 0; i < dsGridHeight; i++)
{
	var currentText = dsGrid[# 0, i];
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
			
		var xx = (selected ? _menuX + sliderBuffX : _menuX);
		var str = string(floor(value * 100)) + "%";
		draw_text_color(xx, menuYPos, str, color, color, color, color, 1);
	}
	else if (dsGrid[# 1, i] == MENU_TYPE.TOGGLE)
	{
		var name = dsGrid[# 2, i];
		var yes = "Yes";
		var no = "No";
		var _str = SAVE_DATA[$ name] ? yes : no;
		draw_text_color(_menuX, menuYPos, _str + " (F4)" , color, color, color, color, 1);
	}
	
	menuYPos += textSep;
}

draw_sprite_ext(mage_jam, 0, 16, height - 64, .25, .25, 0, c_white, mjAlpha);

//Reset the configs
DrawSetText(-1, -1, -1);
display_set_gui_size(DISP_WIDTH, DISP_HEIGHT);
}
