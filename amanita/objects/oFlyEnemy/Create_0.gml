rad = 64;
collided = false;
waitTimer = room_speed;
waitTime = 0;
xScale = 1;
yScale = 1;
facing = FACING_RIGHT;

ac = acFlyEnemy;

progress = 0;
acChannel = animcurve_get_channel(ac, "y");
side = 0;
yy = -1;

ySpd = 0.125;
xSpd = 0.125;