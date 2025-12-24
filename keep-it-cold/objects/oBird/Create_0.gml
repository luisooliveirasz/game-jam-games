// Inherit the parent event
event_inherited();

lostType = LOST_TYPE.BIRD;
sound = snBirdLost;

ac = acBird;
acChannel = animcurve_get_channel(ac, "y");
pos = 1;
timer = 0;

flyer = 1;

range = random_range(room_width / 1.75, room_width - 32);
play = 1;