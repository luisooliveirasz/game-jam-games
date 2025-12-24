progress1 = Approach(progress1, 1, step);
progress2 = Approach(progress2, 1, step);
step += 0.001;
if (progress1 == 1)
{
	letters1 += spd;

	var _letter = floor(letters1);
	fText1 = string_copy(text1, 1, _letter);
}

if (progress2 == 1 && string_width(fText1) == string_width(text1))
{
	letters2 += spd;

	var _letter = floor(letters2);
	fText2 = string_copy(text2, 1, _letter);
}

if (string_length(fText2) == string_length(text2) && (InputMulticheckPressed("keyEnter") || InputMulticheckPressed("keyUse")))
{
	if (instance_exists(mush))
		instance_destroy(mush);
	instance_destroy();
}