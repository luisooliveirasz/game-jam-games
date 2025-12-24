if (instance_exists(owner))
{
	if (!owner.onGround)
	{
		flying = true;
	}
	else
	{
		flying = false;
	}
	image_xscale = owner.facing;
	
	if (owner.sprite_index == sHat)
	{
		instance_destroy();
	}
}


if (!flying)
{
	sprite_index = Asas_fechando;
}