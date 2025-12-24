if (surface_exists(surf))
{
	surface_free(surf);
}
if (!restart)
{
	with (oGame)
	{
		musga = audio_play_sound(mMenu, 1, 1);
		decayMenuMusicVolume = 0;
		menuMusicVolume = 1;
		gain = 1;
	}
}