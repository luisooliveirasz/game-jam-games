if (instance_exists(shadow))
{
	instance_destroy(shadow);
}

audio_play_sound(Enemy_Sucked, 0, false);

if (global.ectoplasmSkill)
{
	if (global.ectoplasm < global.maxEctoplasm)
	{
		global.ectoplasm++;
	}
}

array_push(global.roomsDeadInstances, id);
