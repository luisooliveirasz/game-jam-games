if (startTimer > 0)
{
	startTimer--;
}
else
{
	var viewY = camera_get_view_y(cam);
	if (viewY <= HEIGHT * 1.49)
	{
		textAccel = min(textAccel + 0.01, 0.25);
		textY += textAccel;

		// Cutscene
		camSpeed = Approach(camSpeed, 0, camAccel);
		camera_set_view_pos(cam, x, min(room_height, viewY - camSpeed));
			
		if (viewY <= room_height + 5)
		{
			endTimer--;
		}
	}
	else
	{
		// Cutscene
		camSpeed = Approach(camSpeed, camMaxSpeed, camAccel);
		camera_set_view_pos(cam, x, min(room_height, viewY - camSpeed));
	}
}

if (endTimer <= 0 && createTransition)
{
	var t = instance_create_depth(0, 0, 0, oTransition);
	t.timer = 60;
	t.roomTarget = rMenu;
	createTransition = false;
	t.OnChange = function()
	{
		GameEnd();
	}
}
