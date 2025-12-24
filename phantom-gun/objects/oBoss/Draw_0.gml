// Inherit the parent event
event_inherited();

if (global.debug)
{
	draw_text(x, y - 50, string(stMachine.State));
	draw_point(x, y);
}
