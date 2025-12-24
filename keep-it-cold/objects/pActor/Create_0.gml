event_inherited();

//Speed vars
hspd = 0;
vspd = 0;
hspdFrac = 0;
vspdFrac = 0;

//Physics
baseSpd = global.scenerySpeed;
spd = global.layerHspd < 0 ? baseSpd : baseSpd * .5;
mass = 1;

//Player chase vars
target = oPlayer;
rad = 0;

//Bools
flyer = 0;
walk = 0;
drawSelf = 1;
applyStep = 1;
updateSpd = 1;
colliding = 0;