if (instance_exists(shadow))
{
	instance_destroy(shadow);
}

if (instance_exists(oBossRotatingBullets))
{
	instance_destroy(oBossRotatingBullets);
}

global.gameFinished = true;
global.speedrunTimerXScale = 1.5;
global.speedrunTimerYScale = 1.5;