if (!instance_exists(plant) && !alarmed)
{
	alarm[0] = room_speed * 0.5;
	alarmed = true;
	CameraSetTarget(id);
}