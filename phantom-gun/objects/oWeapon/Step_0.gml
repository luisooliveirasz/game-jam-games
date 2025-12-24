if (global.playerDead)
{
	exit;
}

var keyShoot = mouse_check_button_pressed(mb_left) || mouse_check_button_pressed(mb_right) || keyboard_check_pressed(ord("Z")) || gamepad_button_check_pressed(global.device, gp_shoulderlb) || gamepad_button_check_pressed(global.device, gp_shoulderrb);

if (delay > 0)
{
	delay--;
}
else
{
	if (keyShoot)
	{
		var snd = choose(Bat_1, Bat_2, Bat_3, Bat_4, Bat_5, Bat_6);
		audio_play_sound(snd, 0, false);
		
		var hitbox = instance_create_depth(x, y, depth + 1, oWeaponHitbox);
		hitbox.image_angle = image_angle;
		hitbox.owner = id;
	
		// Reverse the side of the gun
		if (side == 1)
		{
			side = -1;
		}
		else
		{
			side = 1;
		}
		delay = delayTime;
		
		with (oHUD)
		{
			weaponXScale = 1.5;
			weaponYScale = 1.5;
			weaponAngleApproach = weaponAngleStart + 45;
		}
	}
}

scale = Approach(scale, side, 1);
