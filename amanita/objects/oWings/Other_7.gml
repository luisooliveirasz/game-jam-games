if (flying)
{
	if (sprite_index == Asas_abrindo)
	{
		sprite_index = Asas_fechando;
	}
	else if (sprite_index == Asas_fechando)
	{
		sprite_index = Asas_abrindo;
	}
}
else
{
	image_index = image_number - 1;
}