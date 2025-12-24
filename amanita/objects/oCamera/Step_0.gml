finalZoom = Approach(finalZoom, zoom, .02);
var width = WIDTH;
var height = HEIGHT;
var wHalf = width * 0.5;
var hHalf = height * 0.5;

if (instance_exists(target))
{
	if (target == oPlayer)
	{
		if (oPlayer.stMachine.State == PLAYER_STATES.FINAL && oPlayer.sprite_index == sPlayerFall)
		{
			xTo = target.x;
			yTo = target.y + 48;
		}
		else
		{
			xTo = target.x;
			yTo = target.y;
		}
	}
	else
	{
		xTo = target.x;
		yTo = target.y;
	}
}

x += (xTo - x) / spd;
y += (yTo - y) / spd;

x = clamp(x, wHalf, room_width - wHalf);
y = clamp(y, hHalf, room_height - hHalf);

x += random_range(-shakeRemain, shakeRemain);
y += random_range(-shakeRemain, shakeRemain);
shakeRemain = max(0, shakeRemain - ((1.0 / shakeLength) * shakeMagnitude));

camera_set_view_pos(cam, x - wHalf, y - hHalf);

if (layer_exists(background))
{
	layer_x(background, x * 0.75);
	layer_y(background, camera_get_view_y(VIEW));
	layer_background_sprite(background, Background);
}