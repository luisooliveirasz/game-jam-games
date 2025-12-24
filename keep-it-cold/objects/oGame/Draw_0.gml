if (pauseBackground != -1)
{
	draw_sprite_ext(pauseBackground, 0, 0, 0, 1 / 3, 1 / 3, 0, c_white, 1);
}

if (global.debug)
{
	if (instance_exists(oSun))
	{
		var xx = room_width * .5;
		var yy = room_height * .5;
		var c = c_blue;
		draw_line_color(xx - 3, yy, xx + 3, yy, c, c);
		draw_line_color(xx, yy - 3, xx, yy + 3, c, c);
		c = c_red;
		var leng = 16;
		var dir = point_direction(xx, yy, oSun.x, oSun.y);
		draw_circle_color(xx, yy, leng, c, c, 1);
		var xx2 = xx + lengthdir_x(leng, dir);
		var yy2 = yy + lengthdir_y(leng, dir);
		c = c_blue;
		draw_line_color(xx, yy, xx2, yy2, c, c);
		DebugAddText("Sun angle: " + string(dir), 3);
	}
}