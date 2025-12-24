ds_list_destroy(global.occluders);
if (surface_exists(global.shadowsSurface))
{
	surface_free(global.shadowsSurface);
}

ini_open(SAVEFILE);
ini_write_real("Settings", "volume", global.settings.volume);
ini_write_real("Settings", "fullscreen", global.settings.fullscreen);
ini_write_real("Settings", "language", global.settings.lang);
ini_close();