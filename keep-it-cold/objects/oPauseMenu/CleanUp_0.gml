//audio_group_set_gain(agMusic, global.settings.musicVolume, 0);
//audio_group_set_gain(agSfx, global.settings.sfxVolume, 0);
audio_group_set_gain(audiogroup_default, global.settings.volume, 0);
if (audio_is_paused(mFinal))
{
	audio_resume_sound(mFinal);
}
if (audio_is_paused(snSister))
{
	audio_resume_sound(snSister);
}