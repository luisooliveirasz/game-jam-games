var xx = x;
var yy = y - 10;
with (instance_create_depth(0, 0, depth, oTransition))
{
	restart = 0;
	changeTime = 14 SECONDS;
	playCredits = 1;
	playEnd = 1;
	posX = xx;
	posY = yy;
	posEnd = 1;
}