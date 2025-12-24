draw_set_font(fSus12);
var i = 0;
var yy = 0;
repeat (array_length(text))
{
	if (i == 7)
	{
		yy += sep * 0.5;
	}
	draw_text_transformed(X, Y + yy, text[i], .5, .5, 0);
	yy += sep;
	i++;
}
draw_set_font(-1);