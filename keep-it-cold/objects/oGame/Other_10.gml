if (instance_exists(oPlayer))
{
	if (!oPlayer.lost && !global.final)
	{
		global.layerHspd = global.scenerySpeed;
	}
}
instance_destroy(pauseMenu);
instance_activate_all();
if (pauseBackground != -1)
{
	sprite_delete(pauseBackground);
}
pauseBackground = -1;