function InputKeysSetup(){
	var input = new Input();
	input.AddArray("keyEnter", [vk_enter, ord("Z")], [gp_face1]);
	input.AddArray("keyRight", [vk_right, ord("D")], [gp_padr, GP_AXIS_LR]);
	input.AddArray("keyUp", [vk_up, ord("W")], [gp_padu, GP_AXIS_LU]);
	input.AddArray("keyLeft", [vk_left, ord("A")], [gp_padl, GP_AXIS_LL]);
	input.AddArray("keyDown", [vk_down, ord("S")], [gp_padd, GP_AXIS_LD]);
	input.AddArray("keyJump", [vk_space, ord("X")], [gp_face1]);
	input.AddArray("keyPause", [vk_escape], [gp_start]);
	input.AddArray("keyUse", [ord("E"), ord("Z")], [gp_face2]);
	return input;
}