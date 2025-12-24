var buffGain = 12;

var keyShoot = mouse_check_button(mb_left) || keyboard_check(ord("Z")) || gamepad_button_check(global.device, gp_shoulderlb) || gamepad_button_check(global.device, gp_shoulderrb);
if (keyShoot)
{
	if (!attacking)
	{
		var snd = audio_play_sound(Cleanser_Startup, 0, false);
		audio_sound_gain(snd, ((SAVE_DATA.sfxVolume * SAVE_DATA.masterVolume) * 1.1) * buffGain, 0);
		attacking = true;
		
		// Knockback
		//with (owner)
		//{
		//	xSpeed -= lengthdir_x(_knockback, global.inputDirection);
		//	ySpeed -= lengthdir_y(_knockback, global.inputDirection);
		//}
		
		currentRecoil = recoil;
	}
	AttackUpdate();
	sprite_index = sGunPurifing;
	with (oHUD)
	{
		gunXScale = lerp(gunXScale, 1.5, .15);
		gunYScale = lerp(gunYScale, 1.5, .15);
	}
}
else
{
	if (audio_is_playing(Cleanser_Startup))
	{
		audio_stop_sound(Cleanser_Startup);
	}
	
	if (audio_is_playing(Cleanser_Loop))
	{
		audio_stop_sound(Cleanser_Loop);
		var snd = audio_play_sound(Cleanser_Off, 0, false);
		audio_sound_gain(snd, ((SAVE_DATA.sfxVolume * SAVE_DATA.masterVolume) * 1.1) * buffGain, 0);
	}
	
	sprite_index = sGun;
	attacking = false;
	global.purifiedEnemy = noone;
}

if (global.playerDead)
{
	exit;
}

if (!attacking)
{
	attackWidth = lerp(attackWidth, 0, .3);
}

if (!attacking)
{
	// Ectoplasm attack
	if (global.ectoplasm >= ectoplasmAttackCost)
	{
		if (currentCooldown == 0)
		{
			var keyShoot2 = mouse_check_button_pressed(mb_right) || gamepad_button_check_pressed(global.device, gp_face2);
			
			
			
			if (keyShoot2)
			{
				var snd = choose(Player_Shot_1, Player_Shot_2, Player_Shot_2, Player_Shot_3);
				audio_play_sound(snd, 0, false);
			
				global.ectoplasm -= ectoplasmAttackCost;
				currentRecoil = recoil;
		
				var dir = global.inputDirection;
				with (instance_create_depth(bulletX, bulletY, depth + 1, oEctoplasmBullet))
				{
					speed = 4.0;
					direction = dir;
					image_angle = dir;
				}
				currentCooldown = cooldown;
				xScale = 1.5;
				yScale = 1.5;
			
				with (oHUD)
				{
					gunXScale = 1.5;
					gunYScale = 1.5;
				}
			}
		}
	}
}

currentDelay = max(currentDelay - 1, -1);

if (currentDelay == -1) currentCooldown = max(currentCooldown - 1, 0);
currentRecoil = max(floor(currentRecoil * .8), 0);

xScale = lerp(xScale, 1, .15);
yScale = lerp(yScale, 1, .15);
