function GameStart()
{
	//randomize();
	surface_resize(application_surface, SURF_WIDTH, SURF_HEIGHT);
	display_set_gui_size(DISP_WIDTH, DISP_HEIGHT);
	audio_group_load(musicgroup);
	InputInit();
}