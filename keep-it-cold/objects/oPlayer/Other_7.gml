if (sprite_index == spriteLost || sprite_index == spriteLostBird || sprite_index == spriteLostBeat)
{
	image_index = image_number - 1;
	if (createTransition)
	{
		alarm[0] = room_speed;
		createTransition = 0;
	}
}
else if (sprite_index = sPlayerJump)
{
	image_index = image_number - 1;
}