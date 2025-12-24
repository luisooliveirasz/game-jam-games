// Inherit the parent event
event_inherited();

if (onPlasma)
{
	fly = false;
	attacking = false;
	attackWaitTimer = attackWaitTime;
}
else
{
	fly = true;
}

if (global.purifiedEnemy != id)
{
	if (!attacking)
	{
		var collision = collision_circle(x, y, attackRadius, oPlayer, false, false);
	
		if (collision != noone)
		{
			xstart = x;
			ystart = y;
			attacking = true;
			attackWaitTimer = attackWaitTime;
			
			if (!global.playerDead)
			{
				chargeSound = choose(Phantom_Charge_1, Phantom_Charge_2, Phantom_Charge_3, Phantom_Charge_4, Phantom_Charge_5, Phantom_Charge_6);
				audio_play_sound(chargeSound, 0, false);
			}
		}
	}
	else
	{
		if (!global.playerDead)
		{
			if (attackWaitTimer > 0)
			{
				ySpeed = 0;
				xSpeed = 0;
				
				attackWaitTimer--;
				if (attackWaitTimer <= 0)
				{
					dashSound = choose(Phantom_dash_1, Phantom_dash_2, Phantom_dash_3, Phantom_dash_4, Phantom_dash_5, Phantom_dash_6);
					audio_play_sound(dashSound, 0, false);
				}
				
				attackDirection = point_direction(x, y, oPlayer.x, oPlayer.y);
				dashTimer = dashTime;
			
				if (alarm_get(0) == -1)
				{
					//alarm[2] = 10;
					//alarm[0] = 1;
				}
			}
			else if (/*point_distance(xstart, ystart, x, y) <= attackDistance*/dashTimer > 0)
			{
				dashTimer--;
				var accel = 0.5;
				xSpeed = Approach(xSpeed, lengthdir_x(attackSpeed, attackDirection), accel);
				ySpeed = Approach(ySpeed, lengthdir_y(attackSpeed, attackDirection), accel);
			
				if (point_distance(xstart, ystart, x, y) <= attackSpeed)
				{
					afterAttackWaitTimer = afterAttackWaitTime;
				}
			
				if (alarm_get(2) == -1)
				{
					alarm[2] = 5;
				}
			}
			else if (afterAttackWaitTimer > 0)
			{
				var deccel = 0.2;
				xSpeed = Approach(xSpeed, 0, deccel);
				ySpeed = Approach(ySpeed, 0, deccel);
				afterAttackWaitTimer--;
			}
			else
			{
				attacking = false;
			}
		}
		else
		{
			attacking = false;
		}
	}
}	
else
{
	attacking = false;
}
