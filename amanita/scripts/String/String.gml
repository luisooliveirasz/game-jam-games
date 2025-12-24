function StringConcat()
{
	var i = 0, str = "";
	
	repeat (argument_count)
	{
		var value = argument[i++];
		str += (!is_string(value) ? string(value) : value);
	}
	
	return str;
}