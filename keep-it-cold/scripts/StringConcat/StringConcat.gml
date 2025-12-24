///@param str1
///@param str2
///@param str3
function StringConcat(){
	var str = "";
	
	for (var i = 0; i < argument_count; i++)
	{
		if (!is_string(argument[i]))
		{
			str += string(argument[i]);
		}
		else
		{
			str += argument[i];
		}
	}
	
	return str;
}