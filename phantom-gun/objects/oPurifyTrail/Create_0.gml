owner = noone;
color = #FFFFFF;
alphaDecrease = 0.05;
speedDecrease = 0.1;
scaleDecrease = 0.02;

DrawSelf = function()
{
	gpu_set_fog(true, color, 1, 0);
	draw_self();
	gpu_set_fog(false, c_black, 0, 0);
}
