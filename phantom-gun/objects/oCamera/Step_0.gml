realYBuff = lerp(realYBuff, yBuff, 0.15);

if (instance_exists(target))
{
	xTo = target.x;
	yTo = target.y + realYBuff;
}

x += (xTo - x) / spd;
y += (yTo - y) / spd;

x = clamp(x, wHalf, room_width - wHalf);
y = clamp(y, hHalf, room_height - hHalf);

// Blocker collision
//var collision = collision_rectangle(x - wHalf, y - hHalf, x + wHalf, y + hHalf, oCameraBlocker, false, false);
//if (collision != noone)
//{
//	if (collision.x >= x)
//	{
//		x = collision.bbox_left - wHalf;
//	}
//	else
//	{
//		x = collision.bbox_right + wHalf;
//	}
	
//	if (collision.y >= y)
//	{
//		y = collision.bbox_top - hHalf;
//	}
//	else
//	{
//		y = collision.bbox_bottom + hHalf;
//	}
//}

//var collision = collision_rectangle(x - wHalf, y - hHalf, x + wHalf, y + hHalf, oCameraBlocker, false, false);
//if (collision != noone)
//{
//	if (collision.y >= y)
//	{
//		y = collision.bbox_top - hHalf;
//	}
//	else
//	{
//		y = collision.bbox_bottom + hHalf;
//	}
//}

x += random_range(-shakeRemain, shakeRemain);
y += random_range(-shakeRemain, shakeRemain);
shakeRemain = max(0, shakeRemain - ((1.0 / shakeLength) * shakeMagnitude));

camera_set_view_pos(cam, x - wHalf, y - hHalf);
