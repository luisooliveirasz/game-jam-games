///@desc Pause
if (room != rInit && !instance_exists(oTransition) && !instance_exists(oMenu) && !global.final)
{
	if (KBGPMulticheckPressed("keyPause"))
	{
		global.paused = !global.paused;
		if (global.paused)
		{
			surface_set_target(application_surface);
			instance_deactivate_object(self);
			with (all)
			{
				event_perform(ev_draw, 74);
				event_perform(ev_draw, ev_gui);
				event_perform(ev_draw, 75);
			}
			instance_activate_object(self);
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
			surface_free(sfc);
			pauseMenu = instance_create_depth(0, 0, depth, oPauseMenu);
			global.layerHspd = 0;
		}
		else
		{
			event_user(0);
		}
	}
}
