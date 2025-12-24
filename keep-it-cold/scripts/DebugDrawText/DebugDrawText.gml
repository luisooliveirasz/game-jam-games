function DebugDrawText(){
	for (var i = 0; i < array_length(global.debugText); i++)
	{
		DrawSetText(f12, fa_right, fa_top);
		DrawTextOutlined(DISPLAY_WIDTH, i * 25, global.debugText[i], c_white, c_black);
		DrawSetText(-1, -1, -1);
	}
}