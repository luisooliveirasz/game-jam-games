for (var i = 0; i < array_length(global.roomsDeadInstances); i++)
{
	if (global.roomsDeadInstances[i] == id)
	{
		instance_destroy(id, false);
	}
}

// Inherit the parent event
event_inherited();

sprite_index = choose(sVase1, sVase2);
