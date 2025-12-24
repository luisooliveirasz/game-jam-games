alarmed2 = 1;
RestartGame(restart);
with (oGame)
{
	createHouse = 1;
}
if (playEnd)
{
	audio_play_sound(snTransitionEnd, 0, 0);
}