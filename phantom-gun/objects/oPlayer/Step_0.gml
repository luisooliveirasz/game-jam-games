keyRight = InputCheck("keyRight");
keyLeft = InputCheck("keyLeft");
keyDown = InputCheck("keyDown");
keyUp = InputCheck("keyUp");

var bossCutscene;
if (instance_exists(oBoss))
{
	if (oBoss.stMachine.State != BOSS_STATES.START)
	{
		bossCutscene = false;
	}
	else
	{
		bossCutscene = true;
	}
}
else
{
	bossCutscene = false;
}

if (!instance_exists(oTransition) && !bossCutscene)
{
	stMachine.Update();
}
else
{
	xSpeed = 0;
	ySpeed = 0;
	
	
	if (stMachine.State != PLAYER_STATES.DEAD)
	{
		sprite_index = sPlayerIdle;
	}
	else
	{
		DeadUpdate();
	}
}

if (stMachine.State = PLAYER_STATES.DEAD)
{
	if (deadTimer > 0)
	{
		deadTimer--;
	}
	else
	{
		deadAccel += 0.01;
		yBuff += -deadAccel;
		image_alpha -= 0.01;
		depth = -room_height;
	}
}
else
{
	deadTimer = deadTime;
}

// Changing weapon slot

var keyChangeLeft = keyboard_check_pressed(ord("Q")) || mouse_wheel_up() || gamepad_button_check_pressed(global.device, gp_shoulderl);
var keyChangeRight = keyboard_check_pressed(ord("E")) || keyboard_check_pressed(ord("X")) || mouse_wheel_down() || gamepad_button_check_pressed(global.device, gp_shoulderr);

if (keyChangeLeft)
{
	var snd = choose(Weapon_Change_1, Weapon_Change_2);
	audio_play_sound(snd, 0, false);
	
	global.weaponSlot++;
	if (global.weaponSlot > 1)
	{
		global.weaponSlot = 0;
	}
	ChangeWeapon();
}
else if (keyChangeRight)
{
	var snd = choose(Weapon_Change_1, Weapon_Change_2);
	audio_play_sound(snd, 0, false);
	
	global.weaponSlot--;
	if (global.weaponSlot < 0)
	{
		global.weaponSlot = 1;
	}
	ChangeWeapon();
}
