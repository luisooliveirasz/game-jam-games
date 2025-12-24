if (knockbackResistence <= 0)
{
	knockbackResistence = knockbackMaxResistence;
	knockbackTimer = knockbackTime;
	audio_play_sound(Frozen_Enemy, 0, false);
	xstart = x;
	ystart = y;
}

if (knockbackTimer > 0)
{
	onPlasma = true;
	stunned = true;
	canShoot = false;
	x = xstart;
	y = ystart;
	xSpeed = 0;
	ySpeed = 0;
	knockbackTimer--;
}
else
{
	canShoot = true;
	onPlasma = false;
}

// Inherit the parent event
event_inherited();
