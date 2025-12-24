event_inherited();

enum PLAYER_STATES
{
	FREE,
	DEAD,
	TOTAL
}

xMove = 0;
yMove = 0;

moveMagnitude = 0;
moveDirection = 0;

xInput = 0;
yInput = 0;

runSpeed = 2.0;
runAcceleration = 0.4;

// Player gun
gunXOffset = 4;
gunYOffset = -6;
gunDepth = depth;

if (global.weaponSlot == 0)
{
	weapon = instance_create_depth(x, y + gunYOffset, depth - 1, oGun);
	weapon.owner = id;
}
else
{
	weapon = instance_create_depth(x, y + gunYOffset, depth - 1, oWeapon);
	weapon.owner = id;
}

knockbackForce = runSpeed * 0.5;

deadSprite = sPlayerDead;

yBuff = 0;
deadAccel = 0;
deadTime = room_speed;
deadTimer = room_speed;

Hurt = function()
{
	if (global.playerDead)
	{
		return;
	}
	
	PubsubPublish("Player hurt");
	var force = 1.5;
	var dir = point_direction(x, y, other.x, other.y) - 180;
	knockbackForceX = lengthdir_x(force, dir);
	knockbackForceY = lengthdir_y(force, dir);
}

ChangeWeapon = function()
{
	if (global.playerDead)
	{
		return;
	}
	
	if (global.weaponSlot == 0)
	{
		instance_destroy(weapon);
		
		weapon = instance_create_depth(x, y + gunYOffset, depth - 1, oGun);
		weapon.owner = id;
	}
	else
	{
		instance_destroy(weapon);
		
		weapon = instance_create_depth(x, y + gunYOffset, depth - 1, oWeapon);
		weapon.owner = id;
	}
	
	global.purifiedEnemy = noone;
}

EndStep = function()
{
	if (!global.playerDead)
	{
		var mouseIsDragging = MouseIsDragging();
		UpdateInput(mouseIsDragging);
		// Animating the player
		Animation();
		// Gun's position update
		weapon.UpdatePosition(dir);
	}
}

UpdateInput = function(mouseIsDragging)
{
	if (global.inputMode == KEYBOARD)
	{
		if (gamepad_is_connected(global.device))
		{
			if (abs(gamepad_axis_value(global.device, gp_axisrh)) > GAMEPAD_DEADZONE || abs(gamepad_axis_value(global.device, gp_axisrv)) > GAMEPAD_DEADZONE)
			{
				global.inputMode = GAMEPAD;
			}
		}
	}
	else
	{
		if (mouseIsDragging)
		{
			global.inputMode = KEYBOARD;
		}
	}
}

Animation = function()
{
	if (xSpeed != 0 || ySpeed != 0)
	{
		sprite_index = sPlayerRun;
	}
	else
	{
		sprite_index = sPlayerIdle;
	}
	
	if (global.inputMode == KEYBOARD)
	{
		dir = point_direction(x, y, mouse_x, mouse_y);
	}
	else
	{	
		var axisHValue = gamepad_axis_value(global.device, gp_axisrh);
		var axisVValue = gamepad_axis_value(global.device, gp_axisrv);
		if (abs(axisHValue) > GAMEPAD_DEADZONE || abs(axisVValue) > GAMEPAD_DEADZONE)
		{
			dir = point_direction(0, 0, axisHValue, axisVValue);
		}
	}
	
	facing = dir > 90 && dir < 270 ? -1 : 1;
	
	gunDepth = global.inputDirection <= 135 && global.inputDirection >= 45 ? depth + 1 : depth - 1;
}

FreeUpdate = function()
{
	if (global.playerDead)
	{
		return PLAYER_STATES.DEAD;
	}
	
	xInput = (keyRight - keyLeft);
	yInput = (keyDown - keyUp);
	
	moveMagnitude = (xInput != 0 || yInput != 0);
	moveDirection = point_direction(0, 0, xInput, yInput);
	
	if (xInput != 0)
	{
		facing = xInput;
	}
	
	xMove = lengthdir_x(moveMagnitude * runSpeed, moveDirection);
	yMove = lengthdir_y(moveMagnitude * runSpeed, moveDirection);
	
	// Horizontak movement
	var absSpeed;
	absSpeed = abs(xSpeed);
	if (absSpeed > runSpeed && absSpeed == xInput)
	{
		xSpeed = Approach(xSpeed, xMove, runAcceleration * 0.75);
	}
	else
	{
		xSpeed = Approach(xSpeed, xMove, runAcceleration);
	}
	
	// Vertical movement
	
	absSpeed = abs(ySpeed);
	if (absSpeed > runSpeed && absSpeed == yInput)
	{
		ySpeed = Approach(ySpeed, yMove, runAcceleration * 0.75);
	}
	else
	{
		ySpeed = Approach(ySpeed, yMove, runAcceleration);
	}
}

DeadBegin = function()
{
	audio_play_sound(Death, 0, false);
}

DeadUpdate = function()
{
	xSpeed = 0;
	ySpeed = 0;
	sprite_index = deadSprite;
	drawShadow = false;
	cursor_sprite = -1;
}

stMachine = new StateMachine(PLAYER_STATES.TOTAL, PLAYER_STATES.FREE);
stMachine.AddState(PLAYER_STATES.FREE, FreeUpdate);
stMachine.AddState(PLAYER_STATES.DEAD, DeadUpdate, DeadBegin);

if (global.playerSpawnX != -1)
{
	x = global.playerSpawnX;
	y = global.playerSpawnY;
}

with (oCamera)
{
	x = other.x;
	y = other.y;
}
