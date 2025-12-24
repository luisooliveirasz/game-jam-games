if (!global.final)
{
	audio_stop_all();
	audio_play_sound(snTransition, 0, 0);
}
else
{
	audio_play_sound(snTransitionInit, 0, 0);
}
rad = room_width;
surf = surface_create(960, 540);
go = 0;
alarmed = 0;
alarmed2 = 0;
change = 0;
restart = 1;
changeTime = room_speed;
posX = 0;
posY = 0;
posEnd = 0;
playCredits = 0;
playEnd = 0;