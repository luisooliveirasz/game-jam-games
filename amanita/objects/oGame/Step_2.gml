///@desc Pause
if (room != rInit && !instance_exists(oTransition) && !instance_exists(oMenu) && !instance_exists(oMushText))
{
	if (InputMulticheckPressed("keyPause"))
	{
		global.paused = !global.paused;
		if (global.paused)
		{
			var viewX = view_get_xport(view_camera[0]), viewY = view_get_yport(view_camera[0]);
			matrix_set(matrix_world, matrix_build(-viewX, -viewY, 0, 0, 0, 0, 1, 1, 1));
			surface_set_target(application_surface);
			surface_reset_target();
			instance_deactivate_all(1);
			//instance_activate_object(pauseMenu);
			var sfcW  = surface_get_width(application_surface);
		    var sfcH = surface_get_height(application_surface);
		    var sfc = surface_create(sfcW, sfcH);
		    surface_set_target(sfc);
		    gpu_set_colorwriteenable(false, false, false, true);
			draw_clear(c_black);
			draw_rectangle_colour(0, 0, sfcW, sfcH, c_black, c_black, c_black, c_black, false);
			gpu_set_colorwriteenable(true, true, true, false);
			draw_surface(application_surface, 0, 0);
	        pauseBackground = sprite_create_from_surface(sfc, 0, 0, sfcW, sfcH, false, false, 0, 0);
		    surface_reset_target();
			gpu_set_colorwriteenable(true,true,true,true);
			matrix_set(matrix_world, matrix_build(0, 0, 0, 0, 0, 0, 1, 1, 1));
			surface_free(sfc);
			pauseMenu = instance_create_depth(0, 0, depth, oPauseMenu);
		}
		else
		{
			event_user(0);
		}
	}
}