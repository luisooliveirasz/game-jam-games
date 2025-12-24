if (sprite_index == sIceCreamTentStart)
{
	global.started = 1;
	image_index = 0;
	sprite_index = sIceCreamTentIdle;
	audio_play_sound(mGameplay, 1, 1);
	instance_create_layer(0, 0, "Generators", oOccludersGenerator);
	instance_create_layer(0, 0, "Generators", oActorsGenerator);
}