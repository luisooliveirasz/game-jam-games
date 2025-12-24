if (delay <= 0)
{
	letters += ((string_length(text) / duration) / room_speed);

	var _letter = floor(letters);
	textCurrent = string_copy(text,1, _letter);

	if (_letter % 3 == 0)
	{
		if (play)
		{
			//Play sound
			play = false;
		}
		else
		{
			play = true;
		}
	}
	
	var charAt = string_char_at(textCurrent, string_length(textCurrent));
	//charNextAt = string_char_at(text, string_length(textCurrent) < string_length(text) ? string_length(textCurrent) + 1 : string_length(textCurrent));
	if (charAt == "?")
	{
		delay =  delay1 * .25;
	}
	else if (charAt == ",")
	{
		delay = delay1;
	}
}
else
{
	delay--;
}

draw_set_font(font);
if (h == 0)
{
	h = string_height(textCurrent) * scale;
}
w = string_width(textCurrent) * scale;
draw_set_font(-1);

if (control)
{
	if (InputMulticheckPressed("keyEnter"))
	{
		var leng = string_length(text);
		if ((letters >= leng))
		{
			control = false;
			alarm[0] = 1;
		}
		else
		{
			letters = leng;
		}
	}
}
pointerScale = lerp(pointerScale, 1, .15);
