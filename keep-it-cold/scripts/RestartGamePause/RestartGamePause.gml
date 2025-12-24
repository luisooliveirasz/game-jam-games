function RestartGamePause(){
	if (!restarted)
	{
		var transition = instance_create_depth(0, 0, -9999, oTransition);
		if (global.final)
		{
			instance_activate_object(oFinalHouse);
			transition.posX = oFinalHouse.x;
			transition.posY = oFinalHouse.y;
			instance_deactivate_object(oFinalHouse);
		}
		restarted = 1;
		menuControl = 0;
	}
}