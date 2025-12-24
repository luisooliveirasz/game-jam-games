if (!instance_exists(oPauseMenu))
{
	draw_set_alpha(alpha);
	width = WIDTH;
	height = HEIGHT;
	display_set_gui_size(width, height);

	var i = 0;
	var a = 4;

	repeat (ds_list_size(global.inventory))
	{
		if (i == global.itemSelected)
		{
			gpu_set_fog(true, c_white, 0, 1);
			draw_sprite(Hud1, i, w * 0.5 + ((w * 0.5) * i) + (w * i) - 1, h * 0.5 + 1 + slotsBuff[i] - 5);
			draw_sprite(Hud1, i, w * 0.5 + ((w * 0.5) * i) + (w * i) - 1, h * 0.5 - 1 + slotsBuff[i] - 5);
			draw_sprite(Hud1, i, w * 0.5 + ((w * 0.5) * i) + (w * i) + 1, h * 0.5 + 1 + slotsBuff[i] - 5);
			draw_sprite(Hud1, i, w * 0.5 + ((w * 0.5) * i) + (w * i) + 1, h * 0.5 - 1 + slotsBuff[i] - 5);
			gpu_set_fog(false, c_black, 0, 0);
		}
		draw_sprite(Hud1, i, w * 0.5 + ((w * 0.5) * i) + (w * i), h * 0.5 + slotsBuff[i] - 5);
		i++;
	}

	var t = 38;

	//var p = 
	if (!ds_list_empty(global.inventory))
	{
		draw_set_alpha(barAlpha);
		draw_sprite(Barra, 0, w * 0.5, h * 2.0 - a);
		//var q = (global.mushroomTimer / (wi));
		draw_set_color(c);
		
		draw_sprite_ext(Barra2, 0, w * 0.5, h * 2.0 - a, ((global.mushroomTimer / t) / .33), 1, 0, c_white, barAlpha);
		draw_set_color(c_white);
		draw_set_alpha(1);
	}

	draw_set_color(c_white);

	//var _spr = sHeart;
	//var _w = sprite_get_width(_spr);
	//var _h = sprite_get_height(_spr);
	//i = 0;
	//repeat (global.playerLife)
	//{
	//	draw_sprite_ext(_spr, 0, 8 + (_w * 0.5 + (i * (_w * 1.5))), 8 + (_h * 0.5), 1, 1, 0, c_white, alpha);
	//	i++;
	//}

	display_set_gui_size(DISP_WIDTH, DISP_HEIGHT);
	draw_set_alpha(1);
}