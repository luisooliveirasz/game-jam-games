if (global.playerDead)
{
	exit;
}

if (!shootAnim)
{
	playChargeSound = true;
	sprite_index = sEnemy2Idle;
}
else
{
	sprite_index = sEnemy2Shoot;
	if (playChargeSound)
	{
		var snd = choose(Mage_Charge_1, Mage_Charge_2, Mage_Charge_3, Mage_Charge_4, Mage_Charge_5, Mage_Charge_6);
		audio_play_sound(snd, 0, false);
		playChargeSound = false;
	}
}

if (purifyTimer < 0)
{
	shadow.fade = true;
	purified = true;
}

if (invincibleTimer > 0)
{
	invincible = true;
	invincibleTimer--;
}
else
{
	invincible = false;
}

if (!purified)
{
	if (point_distance(x, y, oPlayer.x, oPlayer.y) < areaRadius)
	{
		areaOverlapping = true;
		OnAreaOverlap();
	}
	else
	{
		areaOverlapping = false;
		OnAreaNotOverlap();
	}

	if (global.purifiedEnemy == noone)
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
	else
	{
		var bboxLeft = bbox_left;
		var bboxTop = bbox_top;
		var bboxRight = bbox_right;
		var bboxBottom = bbox_bottom;
		with (oGun)
		{
			if (attacking)
			{
				if (rectangle_in_triangle(bboxLeft, bboxTop, bboxRight, bboxBottom, x0, y0, x1, y1, x2, y2, ) == 0 ||
					rectangle_in_triangle(bboxLeft, bboxTop, bboxRight, bboxBottom, x1, y1, x2, y2, x3, y3, ) == 0)
					{
						//if (global.purifiedEnemy.object_index == oEnemy2)
						//{
						//	if (global.purifiedEnemy.shootAnim)
						//	{
						//		global.purifiedEnemy.image_index = 0;
						//	}
						//}
						
						global.purifiedEnemy = noone;
					}
			}
		}
	}
	maxXScale = 1;
	if (teleportTimer > 0)
	{
		maxXScale = 1;
		scaleLerpAmount = 0.25;
		teleportTimer--;
	}
	else
	{
		maxXScale = 0;
		scaleLerpAmount = 0.25;
			
		if (xScale <= 0.01 && !onPlasma && global.purifiedEnemy != id)
		{
			Teleport();
			teleportTimer = room_speed * random_range(10, 14);
		}
	}
		
	if (!onPlasma)
	{
		z = 6 + (sin(siner * 0.03) * 2);
		spriteY = y - z + 4;
		siner++;
		siner %= 360;
	}
	
	if (global.purifiedEnemy == id)
	{
		purifyTimer--;
		tryingToEscape = true;
		Onpurified();
		
		// Try to escape
		var dir = point_direction(x, y, oPlayer.x, oPlayer.y);
		xSpeed = lengthdir_x(escapeSpeed * random(1), dir - 180);
		ySpeed = lengthdir_y(escapeSpeed * random(1), dir - 180);
	
		var rand = random_range(0.25, 0.5);
		xSpeed += lengthdir_x(rand, dir);
		ySpeed += lengthdir_y(rand, dir);
		
		if (alarm_get(2) == -1)
		{
			alarm[2] = 3;
		}
		
		if (alarm_get(0) == -1)
		{
			alarm[0] = 1;
		}
	}
	else
	{
		purifyTimer = min(purifyTimer + 2, global.purifyTime);
		tryingToEscape = false;
		xSpeed = Approach(xSpeed, 0, .1);
		ySpeed = Approach(ySpeed, 0, .1);
	}
}
else
{
	xSpeed = 0;
	ySpeed = 0;
	
	lerpScale = false;
	xScale = lerp(xScale, 1.4, .15);
	yScale = lerp(yScale, 0, .2);
	
	if (yScale == 0.001)
	{
		if (global.purifiedEnemy == id)
		{
			global.purifiedEnemy = noone;
		}
		
		instance_destroy();
	}
}

//if (global.purifiedEnemy == id)
//{
//	sprite_index = sEnemy2Idle;
//}

var face = sign(oPlayer.x - x);
if (face != 0)
{
	facing = face;
}
