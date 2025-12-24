function CameraSetTarget(newTarget)
{
	if (!instance_exists(newTarget))
	{
		return;
	}
	
	with (oCamera)
	{
		target = newTarget;
	}
}

function ScreenShake(magnitude, frames)
{
	with (oCamera)
	{
		if (magnitude > shakeRemain)
		{
			shakeMagnitude = magnitude;
			shakeRemain = magnitude;
			shakeLength = frames;
		}
	}
}

function CameraSetZoom(_zoom)
{
	with (oCamera)
	{
		zoom = _zoom;
		zooming = true;
	}
}