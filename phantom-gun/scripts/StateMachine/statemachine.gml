function StateMachine(_statesNumber, _defaultState) constructor
{
	state = -1;
	lastState = State;
	defaultState = _defaultState;
	
	locked = false;
	
	states[_statesNumber - 1] = 0;
	
	static Update = function()
	{
		if (!locked)
		{
			if (state == -1)
			{
				SetState(defaultState);
			}
			
			//Run the state update script and check for transition
			var func = states[state][1];
			with (other)
			{
				var stateTransition = func();
			}
			if (stateTransition != undefined)
			{
				SetState(stateTransition);
			}
		}
	}
	
	static AddState = function(_stateIndex, _updateScript, _beginScript = undefined, _endScript = undefined)
	{
		states[_stateIndex] = [_beginScript, _updateScript, _endScript]
	}
	
	static SetState = function(newState)
	{
		lastState = state;
		state = newState;
		
		if (lastState != state)
		{
			//Run the state begin script
			if (states[state][0] != undefined)
			{
				var func = states[state][0];
				with (other)
				{
					func();
				}
			}
			
			if (lastState != -1)
			{
				//Run the state end script (if is not undefined)
				if (states[lastState][2] != undefined)
				{
					var func = states[lastState][2];
					with (other)
					{
						func();
					}
				}
			}
		}
	}
}