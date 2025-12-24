//var actorChose = choose(oHydrant, oBall, oDog, oBird, oSkateboarder);
var chance = Chance();

/*
oHydrant
oSkateboarder
oDog
oBird
oBall

oHydrant
oSkateboarder
oDog
oBall
oBird
*/

if (chance < 15)
{
	var obj = oBird;
	var posX = 304;
	var posY = -8;
}
else if (chance < 30)
{
	var obj = oBall;
	var posX = 336;
	var posY = 32;
}
else if (chance < 50)
{
	var obj = oDog;
	var posX = 352;
	var posY = 128;
}
else if (chance < 75)
{
	var obj = oSkateboarder;
	var posX = 352;
	var posY = 128;
}
else if (chance < 100)
{
	var obj = oHydrant;
	var posX = 335;
	var posY = 142;
}

instance_create_layer(posX, posY, "Enemies", obj);

if (global.houseTimer >= 2 MINUTES)
{
	var minTime = 3.5;
	var maxTime = 5;
}
else if (global.houseTimer >= 1 MINUTES)
{
	var minTime = 3.75;
	var maxTime = 5.25;
}
else
{
	var minTime = 4;
	var maxTime = 5.5;
}
alarm[0] = room_speed * random_range(minTime, maxTime);