draw_set_font(fGame);
var len = array_length(text);
for (var i = 0; i < len; i++)
{
	DrawTextOutlined(textX, textY + (sep * i), text[(len - 1) - i], #6CB9C9, #0D001A, 1);
}

draw_set_font(-1);
