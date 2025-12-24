// Inherit the parent event
event_inherited();

if (global.houseTimer >= global.totalTime - 15 SECONDS)
{
	instance_destroy();
}