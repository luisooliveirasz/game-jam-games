x += hspd;
y += vspd;

x  = clamp(x, x - bbox_left, room_width - (bbox_right - x));
y  = clamp(y, y - bbox_top, room_height - (bbox_bottom - y));

xScale = lerp(xScale, xScaleMax, .15);
yScale = lerp(yScale, yScaleMax, .15);