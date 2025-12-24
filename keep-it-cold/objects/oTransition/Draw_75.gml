//draw_sprite_tiled_ext(sprite_index, image_index, 0, 0, 2, 2, c_white, 1);
if (posX == 0 && posY == 0)
{
	if (instance_exists(oPauseMenu))
	{
		instance_activate_object(oPlayer);
		var xx = oPlayer.x;
		var yy = oPlayer.y - 7;
		instance_deactivate_object(oPlayer);
	}
	else
	{
		var xx = oPlayer.x;
		var yy = oPlayer.y - 7;
	}
}
else
{
	if (!change)
	{
		var xx = posX;
		var yy = posY;
	}
	else
	{
		//if (posEnd)
		{
			var xx = 50;
			var yy = 141;
		}
	}
}

if (!instance_exists(oCredits))
{
	display_set_gui_size(WIDTH, HEIGHT);
	if (!surface_exists(surf))
	{
		surf = surface_create(960, 540);
		surface_set_target(surf);
		draw_clear_alpha(c_black, 0);
		surface_reset_target();
	}
	else
	{
		draw_surface(surf, 0, 0);
	}
	
	surface_set_target(surf);
	draw_set_color(c_black);
	draw_rectangle(0, 0, room_width, room_height, 0);
	draw_set_color(c_white);
	gpu_set_blendmode(bm_subtract);
	draw_set_circle_precision(500);
	draw_circle(xx, yy, rad, 0);
	gpu_set_blendmode(bm_normal);
	surface_reset_target();
}

display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);