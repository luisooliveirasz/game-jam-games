#macro SAVE_FILE "savefile.sav"

function SaveDataAdd(name, defaultValue)
{
	SAVE_DATA[$ name] = defaultValue;
}

function SaveDataSet(name, value)
{
	variable_struct_set(SAVE_DATA, name, value);
}

function SaveDataGet(name)
{
	return variable_struct_get(SAVE_DATA, name);
}

function GameSave()
{
	var map = ds_map_create();
	var data = variable_struct_get_names(SAVE_DATA);
	var i = 0;
		
	//Add all the data to the ds map
	repeat (array_length(data))
	{
		var dataName = data[i++],
		dataValue = SAVE_DATA[$ dataName];
		map[? dataName] = dataValue;
	}
		
	//Save all to a string
	var mapToJSON = json_encode(map);
	SaveStringToFile(SAVE_FILE, mapToJSON);
	ds_map_destroy(map);
	show_debug_message("Game saved");
} 

function GameLoad()
{
	if (file_exists(SAVE_FILE))
	{
		var json = LoadJSONFromFile(SAVE_FILE),
		array = ds_map_keys_to_array(json),
		i = 0;
		
		//Add all the data to the save data struct
		repeat (ds_map_size(json))
		{
			var dataName = array[i++],
			dataValue = json[? dataName];
			if (!is_undefined(SAVE_DATA[$ dataName]))
			{
				SAVE_DATA[$ dataName] = dataValue;
			}
		}
		
		ds_map_destroy(json);
		show_debug_message("Game loaded");
	}
}

function SaveStringToFile(_filename, str)
{
	var _string = base64_encode(str);
	var _buffer = buffer_create(string_byte_length(_string) + 1, buffer_fixed, 1);
	buffer_write(_buffer, buffer_string, _string);
	buffer_save(_buffer, _filename);
	buffer_delete(_buffer);
}

function LoadJSONFromFile(_filename)
{
	var _buffer = buffer_load(_filename);
	var _string = base64_decode(buffer_read(_buffer, buffer_string));
	buffer_delete(_buffer);
	var _json = json_decode(_string);
	return _json;
}
