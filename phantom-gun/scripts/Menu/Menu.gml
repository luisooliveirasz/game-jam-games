///@param name1
///@param type1 
///@param arg
///@param ...
function CreateMenuPage()
{
	var arg, i = 0;
	repeat (argument_count)
	{
		arg[i] = argument[i];
		i++;
	}
	
	var dsGridID = ds_grid_create(6, argument_count);
	
	i = 0;
	
	repeat (argument_count)
	{
		var arr = arg[i];
		var arrLeng = array_length(arr);
		var xx = 0;
		repeat (arrLeng)
		{
			dsGridID[# xx, i] = arr[xx];
			xx++;
		}
		
		i++;
	}
	return dsGridID;
}

function ChangePage(newPage, newSelection, sound)
{
	page = newPage;
	currentSelection = newSelection;
	finalSelection = -1;
	audio_play_sound(sound, 0, false);
}

/// @description draw_text_outlined(x, y, string, colour, outline_colour)
/// @param x
/// @param y
/// @param string
/// @param color
/// @param outlineColor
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

function DrawTextOutlinedScaled(xx, yy, str, color, outlineColor = c_black, width = 1, xScale, yScale)
{
	draw_set_colour(outlineColor);
	draw_text_transformed(xx - width, yy, str        , xScale, yScale, 0);
	draw_text_transformed(xx + width, yy, str        , xScale, yScale, 0);
	draw_text_transformed(xx, yy - width, str        , xScale, yScale, 0);
	draw_text_transformed(xx, yy + width, str        , xScale, yScale, 0);
	draw_text_transformed(xx + width, yy + width, str, xScale, yScale, 0);
	draw_text_transformed(xx - width, yy - width, str, xScale, yScale, 0);
	draw_text_transformed(xx + width, yy - width, str, xScale, yScale, 0);
	draw_text_transformed(xx - width, yy + width, str, xScale, yScale, 0);
	draw_set_colour(color);
	draw_text_transformed(xx, yy, str, xScale, yScale, 0);
	draw_set_colour(c_white);
}

/// @description draw_sprite_outlined(sprite, subimg, x, y, xscale, yscale, )
/// @param sprite
/// @param subimg
/// @param x
/// @param y
/// @param xscale
/// @param yscale
/// @param width
function DrawSpriteOutlined(spr, img, xx, yy, xs, ys, w)
{
	gpu_set_fog(1, c_black, 1, 0);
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
