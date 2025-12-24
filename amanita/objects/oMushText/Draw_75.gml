draw_set_color(c_black);
draw_set_alpha(.75);

var out = false;

var one = 54;

//Rec 1
draw_rectangle(0, 0, DISP_WIDTH, one * 2 * progress1, out);

//Rec 2
draw_rectangle(0, DISP_HEIGHT, DISP_WIDTH, DISP_HEIGHT - ((one) * progress2), out);

draw_set_alpha(1);

//Text
DrawSetText(fDefault12, fa_center, fa_top, c_white);
draw_set_color(c_white);
DrawTextOutlined((DISP_WIDTH * 0.5), one - (string_height(fText2) * 0.5), fText2, c_white);
DrawTextOutlined((DISP_WIDTH * 0.5), DISP_HEIGHT - (one - 16), fText1, c_white);

DrawSetText(-1, -1, -1, c_white);