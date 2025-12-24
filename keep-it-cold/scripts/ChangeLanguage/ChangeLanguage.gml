function ChangeLanguage(lang){
	global.settings[$ "lang"] = lang;
	audio_play_sound(snSwitchMenu, 0, 0);
}