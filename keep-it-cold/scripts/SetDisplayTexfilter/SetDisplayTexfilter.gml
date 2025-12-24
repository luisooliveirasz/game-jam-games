function SetDisplayTexfilter(texfilter, w, h){
	gpu_set_texfilter(texfilter);
	display_set_gui_size(w, h);
}