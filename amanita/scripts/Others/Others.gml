function PubsubSubscribe(event, func)
{
    with (PUBSUB_MANAGER)
	{
        Subscribe(other.id, event, func);
        return true;
    }
    return false;
}

function PubsubUnsubscribe(event)
{
    with (PUBSUB_MANAGER)
	{
        Unsubscribe(other.id, event);
        return true;
    }
    return false;
}

function PubsubUnsubscribeAll()
{
	with (PUBSUB_MANAGER)
	{
        UnsubscribeAll(other.id);
        return true;
    }
    return false;
}

function PubsubPublish(event, data = undefined)
{
    with (PUBSUB_MANAGER)
	{
        Publish(event, data);
        return true;
    }
    return false;
}

function Approach(a, b, amount)
{
	if (a < b)
	{
	    a += amount;
	    if (a > b)
	        return a;
	}
	else
	{
	    a -= amount;
	    if (a < b)
	        return b;
	}
	return a;
}

function HurtPlayer()
{
	with (oPlayer)
	{
		global.playerLife--;
		if (global.playerLife <= 0)
		{
			dead = true;
		}
		else
		{
			hurted = true;
			flash = 3;
			PubsubPublish("Player hit");
		}
		global.playerInvincibleTimer = global.playerInvincibleTime;
	}
}

function KillPlayer()
{
	with (oPlayer)
	{
		dead = true;
	}
}

function LerpDirection(start, final, vel)
{
    var _max, _da, _result;
    _max = 360;
    _da = (final - start) % _max;
    _result = 2 * _da % _max - _da;

    return start + _result * vel;
}

function CreateTransition(rTarget)
{
	with (instance_create_depth(0, 0, 0, oTransition))
	{
		roomTarget = rTarget;
		return id;
	}
}

function GameRestart()
{
	global.started = false;
	global.final = false;
	game_restart();
}