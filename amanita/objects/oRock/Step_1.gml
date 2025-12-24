var _onGround = place_meeting(x, y + 1, oWall);

if (_onGround && !onGround)
{
	if (holded)
	{
		var s = audio_play_sound(Rock_landing, 0, false);
		audio_sound_gain(s, audio_sound_get_gain(Rock_landing) * 2, 0);
	}
	_onGround = false;
}