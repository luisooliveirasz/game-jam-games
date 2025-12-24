function GamepadInput() constructor {
	keyEnter   = [gp_face1];
	keyRight   = [gp_padr, [gp_axislh,  global.gpDeadzone]];
	keyUp      = [gp_padu, [gp_axislv, -global.gpDeadzone]];
	keyLeft    = [gp_padl, [gp_axislh, -global.gpDeadzone]];
	keyDown    = [gp_padd, [gp_axislv,  global.gpDeadzone]];
	keyJump    = [gp_face1];
	keyPause   = [gp_start];
}