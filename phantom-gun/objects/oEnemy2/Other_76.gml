if (event_data[? "message"] == "shoot")
{
	var snd = choose(Mage_Shot_1, Mage_Shot_2, Mage_Shot_3, Mage_Shot_4, Mage_Shot_5, Mage_Shot_6);
	audio_play_sound(snd, 0, false);
	event_user(0);
}
