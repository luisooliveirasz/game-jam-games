///@param [obj=oWall]
function Collision(obj = oWall){
	if (place_meeting(x + hspd, y, obj))
	{
		while (!place_meeting(x + sign(hspd), y, obj))
		{
			x += sign(hspd);
		}
		hspd = 0;
	}
	x += hspd;

	if (place_meeting(x, y + vspd, obj))
	{
		while (!place_meeting(x, y + sign(vspd), obj))
		{
			y += sign(vspd);
		}
		vspd = 0;
	}
	y += vspd;
	
	//repeat (abs(hspd))
	//{
	//	if (!place_meeting(x + sign(hspd), y, obj))
	//	{
	//		x += sign(hspd);
	//	}
	//	else
	//	{
	//		hspd = 0;
	//		break;
	//	}
	//}
	
	//repeat (abs(vspd))
	//{
	//	if (!place_meeting(x, y + sign(vspd), obj))
	//	{
	//		y += sign(vspd);
	//	}
	//	else
	//	{
	//		vspd = 0;
	//		break;
	//	}
	//}
}