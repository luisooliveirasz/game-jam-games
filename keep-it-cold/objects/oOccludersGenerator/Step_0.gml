// Inherit the parent event
event_inherited();

if (global.houseTimer >= global.totalTime - 4 SECONDS)
{
	instance_destroy();
}