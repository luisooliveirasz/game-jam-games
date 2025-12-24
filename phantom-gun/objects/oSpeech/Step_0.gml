if (point_distance(x, y, oPlayer.x, oPlayer.y) > radius)
{
	oCamera.yBuff = 0;
}

if (text == options[3][global.lang])
{
	disappearTimer--;
}

oCamera.yBuff = -48;

currentTextChars = min(currentTextChars + 0.25, string_length(text));
currentText = string_copy(text, 1, floor(currentTextChars));
