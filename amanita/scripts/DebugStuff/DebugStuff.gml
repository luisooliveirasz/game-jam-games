function Print(str = "sus")
{
	show_debug_message(str);
}

function Show(str = "sus")
{
	show_message(str);
}

function DebugAddText(str, pos)
{
	with (DEBUG)
	{
		AddText(str, pos);
	}
}

function DebugDraw()
{
	with (DEBUG)
	{
		Draw();
	}
}