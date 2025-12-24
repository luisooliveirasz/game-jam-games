barX = DISPLAY_WIDTH;
barY = DISPLAY_HEIGHT * 0.5;
barBorder = 8;
ectoplasmPixelsHeight = 4;
barHeight = 39;
barWidth = 8;
barColor = c_aqua;

ectoplasmValue = 0;

slotsXOffset = 15;
slotsXStart = 0;

slot1X = slotsXStart;

slot2X = slotsXStart;

hudAlpha = 0;

// Weapons
weaponsXOffset = -10;

gunXScale = 1;
gunYScale = 1;
gunAngleStart = -21.5;
gunAngle = gunAngleStart;
gunAngleApproach = 0;
gunXStart = 4;
gunX = gunXStart;

weaponXStart = 4;
weaponX = weaponXStart;
weaponXScale = 1;
weaponYScale = 1;
weaponAngleStart = 67.5;
weaponAngle = weaponAngleStart;
weaponAngleApproach = 0;

heartsXPos = 12;
heartsYPos = 12;
heartsSeparation = 22;

heartsScale = array_create(4, 1);
heartsScale[3] = 0;

ectoplasmScaleArray = array_create(global.maxEctoplasm + 1);
yBuff = -5;

drawBossBar = false;

ZerosFill = function(str, num)
{
	// Convert to string
	str = string(str);
	
	while (string_length(str) < num)
	{
		str = string_insert("0", str, 1);
	}
	
	return str;
}

SpeedrunTimerReset = function()
{
	global.speedrunTimerFrames = 0;
	global.speedrunTimerSeconds = 0;
	global.speedrunTimerMinutes = 0;
}

SpeedrunTimerSetScale = function(xscale, yscale)
{
	with (oGame)
	{
		speedrunTimerXScale = xscale;
		speedrunTimerYScale = yscale;
	}
}

GetSpeedrunTimer = function()
{
	var minutes = ZerosFill(global.speedrunTimerMinutes, 2);
	var seconds = ZerosFill(global.speedrunTimerSeconds, 2);
	var frames = ZerosFill(global.speedrunTimerFrames, 2);
	return minutes + ":" + seconds + ":" + frames;
}

CreateBossLifeBar = function(_barYBorder, _barWidth, _barHeight, _life, _maxLife, _alpha, _color)
{
	barYBorder = _barYBorder;
	barWidth = _barWidth;
	barHeight = _barHeight;
	life = _life;
	maxLife = _maxLife;
	barAlpha = _alpha;
	barColor = _color;
	barValue = 0;
}

UpdateBossLifeBar = function(_life, _barValue, _alpha)
{
	life = _life;
	barValue = _barValue;
	barAlpha = _alpha;
}
