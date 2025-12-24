instance_destroy(pauseMenu);
instance_activate_all();
if (pauseBackground != -1)
{
	sprite_delete(pauseBackground);
}
pauseBackground = -1;
