exit;

if (oMenu.endTimer > 0)
{
	alpha = Approach(alpha, 1, 0.05);
}

draw_set_alpha(alpha);
	
draw_set_font(fGame);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var mult = 1.5;
	
display_set_gui_size(DISPLAY_WIDTH * mult, DISPLAY_HEIGHT * mult);
	
draw_set_color(#6CB9C9);
draw_text(206 * mult, (640 - HEIGHT * 3) * mult, text);
draw_set_color(c_white);

draw_set_halign(-1);
draw_set_valign(-1);

display_set_gui_size(DISPLAY_WIDTH, DISPLAY_HEIGHT);

draw_set_font(-1);
draw_set_alpha(1);
