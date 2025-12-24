///@param name1
///@param type1 
///@param arg
///@param ...
function CreateMenuPage(){
	var arg, i = 0;
	repeat (argument_count)
	{
		arg[i] = argument[i];
		i++;
	}
	
	var dsGridID = ds_grid_create(6, argument_count);
	
	i = 0;
	
	repeat (argument_count)
	{
		var arr = arg[i];
		var arrLeng = array_length(arr);
		var xx = 0;
		repeat (arrLeng)
		{
			dsGridID[# xx, i] = arr[xx];
			xx++;
		}
		
		i++;
	}
	
	return dsGridID;
}