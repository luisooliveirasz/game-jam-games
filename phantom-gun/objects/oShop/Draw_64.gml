if (instance_exists(global.itemSelected))
{	
	if (global.itemSelected.nearby)
	{
		itemYBuff = lerp(itemYBuff, 0, 0.2);
		itemAlpha = lerp(itemAlpha, 1, 0.2);
		
		draw_set_font(fGame);
		draw_set_valign(fa_bottom);
		
		var desc = global.itemSelected.desc[global.itemSelected.type][global.lang];
		var desc2 = global.itemSelected.desc2[global.itemSelected.type][global.lang];
		var border = 4;
		var descLines;
		var price = "0" + string(global.itemSelected.cost);
		
		if (desc2 == oItem.desc2[ITEM.PLASMA_BULLET][global.lang])
		{
			descLines = 2;
		}
		else
		{
			descLines = 1;
		}
		
		var _y = DISPLAY_HEIGHT + 30 - (12 * string_count("\n", desc2));
		var border = 5;
		var scale = 1.25;
		var coinDisplayScale = 1.75;
		
		draw_set_alpha(itemAlpha);
		
		draw_sprite_ext(sSpeech, 0, 265, _y + itemYBuff, ((border * 2) + (string_width(desc) * (1 / scale))) / sprite_get_width(sSpeech), 3.5, 0, c_white, itemAlpha);
		
		draw_set_halign(fa_center);
		display_set_gui_size(DISPLAY_WIDTH * scale, DISPLAY_HEIGHT * scale);
		draw_set_color(#6CB9C9);
		
		draw_text((265) * scale, (_y - 50 + itemYBuff) * scale, desc);
		
		scale = coinDisplayScale;
		
		draw_set_halign(fa_right);
		
		display_set_gui_size(DISPLAY_WIDTH * scale, DISPLAY_HEIGHT * scale);
		draw_text((266) * scale, (_y - 42 + itemYBuff) * scale, price);
		
		draw_set_color(c_white);
		draw_sprite(sNewMoeda, 0, (271) * scale, (_y - 42 + itemYBuff - 3) * scale);
		
		scale = 1.75;
		
		draw_set_color(#6CB9C9);
		draw_set_halign(fa_center);
		draw_set_valign(fa_top);
		display_set_gui_size(DISPLAY_WIDTH * scale, DISPLAY_HEIGHT * scale);
		draw_text((266) * scale, (_y - 42 + itemYBuff) * scale, desc2);
		
		draw_set_halign(-1);
		
		display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);
		draw_set_alpha(1);
	}
	else
	{
		itemYBuff = itemYBuffTarget;
		itemAlpha = 0;
		
		if (instance_number(oItem) != 2)
		{
			
		}
	}
}
