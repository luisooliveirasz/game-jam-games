function StartGame(){
	applyBuff = 1;
	audio_play_sound(snClickMenu, 0, 0); 
	with (oGame)
	{
		decayMenuMusicVolume = 1;
	}
	menuControl = 0;
}