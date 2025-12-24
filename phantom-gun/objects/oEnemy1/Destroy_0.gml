// Inherit the parent event
event_inherited();
if (audio_is_playing(dashSound))
{
	audio_stop_sound(dashSound);
}
