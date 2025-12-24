part_type_destroy(attackParticle);
if (audio_is_playing(Cleanser_Loop))
{
	audio_stop_sound(Cleanser_Loop);
}

if (audio_is_playing(Cleanser_Off))
{
	audio_stop_sound(Cleanser_Off);
}

if (audio_is_playing(Cleanser_Startup))
{
	audio_stop_sound(Cleanser_Startup);
}
