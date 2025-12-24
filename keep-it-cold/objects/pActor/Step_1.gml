if (updateSpd)
{
	spd = global.layerHspd < 0 ? baseSpd : baseSpd * .5;
}

if (x <= -32)
{
	instance_destroy();
}