if (invincibleTimer > 0)
{
	invincible = true;
	invincibleTimer--;
}
else
{
	invincible = false;
}

stMachine.Update();

if (stMachine.State != BOSS_STATES.ATTACK_03)
{
	sprite_index = sBossWithHat;
}
else
{
	sprite_index = sBossNoHat;
}

z = 5;

if (canPurify)
{
	if (global.purifiedEnemy == id)
	{
		if (global.playerDead)
		{
			global.purifiedEnemy = noone;
		}
		
		life = max(0, life - 1);
		
		var bboxLeft = bbox_left;
		var bboxTop = bbox_top;
		var bboxRight = bbox_right;
		var bboxBottom = bbox_bottom;
		with (oGun)
		{
			if (attacking)
			{
				if (rectangle_in_triangle(bboxLeft, bboxTop, bboxRight, bboxBottom, x0, y0, x1, y1, x2, y2, ) == 0 &&
					rectangle_in_triangle(bboxLeft, bboxTop, bboxRight, bboxBottom, x1, y1, x2, y2, x3, y3, ) == 0)
					{
						global.purifiedEnemy = noone;
					}
			}
		}
		
		purifyTimer--;
		if (alarm_get(0) == -1)
		{
			alarm[0] = 2;
		}
	}
	else
	{
		if (stMachine.State != BOSS_STATES.ATTACK_03)
		{
			var bboxLeft = bbox_left;
			var bboxTop = bbox_top;
			var bboxRight = bbox_right;
			var bboxBottom = bbox_bottom;
			with (oGun)
			{
				if (attacking)
				{
					if (rectangle_in_triangle(bboxLeft, bboxTop, bboxRight, bboxBottom, x0, y0, x1, y1, x2, y2, ) != 0 ||
						rectangle_in_triangle(bboxLeft, bboxTop, bboxRight, bboxBottom, x1, y1, x2, y2, x3, y3, ) != 0)
						{
							global.purifiedEnemy = other.id;
						}
				}
			}
		}
		
		purifyTimer = min(purifyTimer + 2, purifyTime);
	}
}

if (lerpAlpha)
{
	image_alpha = Approach(image_alpha, 0, 0.1);
	if (instance_exists(hand1))
	{
		hand1.image_alpha = Approach(hand1.image_alpha, 0, 0.1);
	}
	if (instance_exists(hand2))
	{
		hand2.image_alpha = Approach(hand2.image_alpha, 0, 0.1);
	}
}
else
{
	image_alpha = Approach(image_alpha, 1, 0.1);
	hand1.image_alpha = Approach(hand1.image_alpha, 1, 0.1);
	hand2.image_alpha = Approach(hand2.image_alpha, 1, 0.1);
}

// Health bar
if (stMachine.State != BOSS_STATES.START)
{
	barValue = lerp(barValue, life, 0.15);
}

Animation();

with (oHUD)
{
	UpdateBossLifeBar(other.life, other.barValue, other.barAlpha);
}
