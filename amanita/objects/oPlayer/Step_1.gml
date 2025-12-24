var _onGround = place_meeting(x, y + 1, oWall);

if (_onGround && !onGround)
{
	if (!global.final)
	{
		var s = audio_play_sound(Landing_sound, 0, false);
		audio_sound_gain(s, audio_sound_get_gain(Landing_sound) * 1.5, 0);
	}
	part_particles_create(global.partSys, x, y, part, 3);
	_onGround = false;
}