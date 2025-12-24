if (pauseBackground != -1)
{
	draw_sprite(pauseBackground, 0, camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]));
}

if (room == rShop01 || room = rShop02)
{
	if (!surface_exists(global.shopSurface))
	{
		global.shopSurface = surface_create(room_width, room_height);
	}
	
	surface_set_target(global.shopSurface);
	draw_clear_alpha(c_black, 0.5);
	
	gpu_set_blendmode(bm_subtract);
	draw_sprite(sShopFilter, 0, room_width * 0.5, room_height * 0.5);
	gpu_set_blendmode(bm_normal);
	
	surface_reset_target();
	draw_surface(global.shopSurface, 0, 0)
}
