/// @desc key_value(key)
/// @param key

function InputString(input, inputMethod) {
	if (inputMethod == KEYBOARD)
	{
		if (input >= 48 && input <= 57) || (input >= 65 && input <= 90) return chr(input);
		switch(input) 
		{
			case vk_left:		return "LEFT";				break;
		    case vk_right:		return "RIGHT";				break;
		    case vk_up:			return "UP";				break;
		    case vk_down:		return "DOWN";  			break;
		    case vk_enter:		return "Enter";				break;
		    case vk_lshift:		return "Left Shift";		break;
		    case vk_rshift:		return "Right Shift";  		break;
		    case vk_lalt:		return "Left alt";			break;
		    case vk_ralt:		return "Right alt";			break;
		    case vk_lcontrol:	return "Left Control";	    break;
		    case vk_rcontrol:	return "Right Control";		break;
		    case vk_backspace:	return "Backspace";		    break;
		    case vk_decimal:	return "Decimal";			break;
		    case vk_delete:		return "Delete";			break;
		    case vk_add:		return "Add";				break;
		    case vk_divide:		return "Divide";			break;
		    case vk_end:		return "End";				break;
		    case vk_home:		return "Home";				break;
		    case vk_insert:		return "Insert";			break;
		    case vk_multiply:	return "Multiply";		    break;
		    case vk_numpad0:	return "Numpad 0";  		break;
		    case vk_numpad1:	return "Numpad 1"; 		    break;
		    case vk_numpad2:	return "Numpad 2"; 		    break;
		    case vk_numpad3:	return "Numpad 3"; 		    break;
		    case vk_numpad4:	return "Numpad 4"; 		    break;
		    case vk_numpad5:	return "Numpad 5"; 		    break;
		    case vk_numpad6:	return "Numpad 6"; 		    break;
		    case vk_numpad7:	return "Numpad 7"; 		    break;
		    case vk_numpad8:	return "Numpad 8"; 		    break;
		    case vk_numpad9:	return "Numpad 9"; 		    break;
		    case vk_pagedown:	return "Page Down";  		break;
		    case vk_pageup:		return "Page Up";			break;
		    case vk_pause:		return "Pause";				break;
		    case vk_space:		return "Space Bar";			break;
		    case vk_subtract:	return "Subtract";		    break;
		    case vk_tab:		return "Tab"; 				break;
		    case 186:			return ";"; 				break;
		    case 188:			return "."; 				break;
		    case 190:			return ",";					break;
		    case 191:			return "/";					break;
		    case 192:			return "Tilde";				break;
		    case 219:			return "[";					break;
		    case 220:			return "\\";				break;
		    case 221:			return "]";					break;
		    case 222:			return "'";					break;
		    default:			return "INVALID"; 			break;
		}
	}
	else if (inputMethod == GAMEPAD)
	{
		switch (input)
		{
			case gp_face1:		return "Button 1";			break;
		    case gp_face2:		return "Button 2";			break;
		    case gp_face3:		return "Button 3";			break;
		    case gp_face4:		return "Button 4";			break;
		    case gp_shoulderl:	return "L1";				break;
		    case gp_shoulderr:	return "R1";				break;
		    case gp_shoulderlb: return "L2";				break;
		    case gp_shoulderrb: return "R2";				break;
		    case gp_start:		return "Start";				break;
		    case gp_select:		return "Select";			break;
		    case gp_stickl:		return "Button 5";			break;
		    case gp_stickr:		return "Button 6";			break;
		    case gp_padu:		return "Up";				break;
		    case gp_padd:		return "Down";				break;
		    case gp_padl:		return "Left";				break;
		    case gp_padr:		return "Right";				break;
			default:			return "INVALID";
		}
	}
}
