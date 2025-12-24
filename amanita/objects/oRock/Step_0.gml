onGround = place_meeting(x, y + 1, oWall);

vspd += 0.5;

var side = sloper - slopel;

if (slopel)
{
	hspd += slopeSpeed;
}
else if (sloper)
{
	hspd -= slopeSpeed;
}
else if (hspd > .125)
{
	hspd += 0.001 * side;
}