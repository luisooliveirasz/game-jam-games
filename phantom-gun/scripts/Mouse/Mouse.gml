function MouseIsDragging()
{
	var mouseX = device_mouse_x_to_gui(0);
	var mouseY = device_mouse_y_to_gui(0);
	var dragging = (global.lastMouseX != mouseX || global.lastMouseY != mouseY);
	
	global.lastMouseX = mouseX;
	global.lastMouseY = mouseY;
	
	return dragging;
}