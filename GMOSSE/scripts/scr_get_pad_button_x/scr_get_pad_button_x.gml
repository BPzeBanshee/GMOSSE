// ==========================================================
// scr_get_pad_button(gamepad_id)
// by BPze
// ==========================================================
///@desc Gets sane gamepad return values aligned with GM's constants.
///@param {Real} gamepad_id
///@returns {real}
function scr_get_pad_button(gamepad_id)
	{
	var buttons = [gp_face1,gp_face2,gp_face3,gp_face4,
	gp_shoulderl,gp_shoulderr,gp_shoulderlb,gp_shoulderrb,
	gp_start,gp_select,gp_stickl,gp_stickr,gp_home,
	gp_touchpadbutton,gp_paddlel,gp_paddler,gp_paddlerb,gp_paddlelb,
	gp_extra1,gp_extra2,gp_extra3,gp_extra4,gp_extra5,gp_extra6];
	var result = -1;
	
	if !gamepad_is_connected(gamepad_id) return -1;
	for (var i=0;i<gamepad_button_count(global.joy_id);i++)
		{
		if gamepad_button_check(global.joy_id,buttons[i]) result = buttons[i];
		}
	return result;
	}

// ============================================================
// scr_get_pad_button_name(btn)
// by EddyMRA
// ============================================================
///@desc Display name for a gamepad button index.
///@param {String} btn
///@returns {String}
function scr_get_pad_button_name(btn)
    {
    switch btn
        {
        case gp_face1:      return "A/CROSS";
        case gp_face2:      return "B/CIRCLE";
        case gp_face3:      return "X/SQUARE";
        case gp_face4:      return "Y/TRIANGLE";
        case gp_shoulderl:  return "LB";
        case gp_shoulderr:  return "RB";
        case gp_shoulderlb: return "LT";
        case gp_shoulderrb: return "RT";
        case gp_select:     return "SELECT";
        case gp_start:      return "START";
        case gp_stickl:     return "L3";
        case gp_stickr:     return "R3";
        case gp_padu:       return "D-UP";
        case gp_padd:       return "D-DOWN";
        case gp_padl:       return "D-LEFT";
        case gp_padr:       return "D-RIGHT";
		case gp_paddlel:	return "L4";
		case gp_paddler:	return "R4";
		case gp_paddlelb:	return "L5";
		case gp_paddlerb:	return "R5";
        default:
            if btn < 0 then return "---";
            return "BTN" + string(btn);
        }
    }
	
///@desc Returns an index number based on the project's sprite subimages for showing button glyphs (WIP)
///@param btn
///@returns {Real}
function scr_get_pad_button_spr(btn)
	{
	// TODO: console button sprite itself, determining xbox/ps4/ninty
	switch btn
		{
		case gp_face1:      return 0;
	    case gp_face2:      return 1;
	    case gp_face3:      return 2;
	    case gp_face4:      return 3;
	    case gp_shoulderl:  return 4;
	    case gp_shoulderr:  return 5;
	    case gp_shoulderlb: return 6;
	    case gp_shoulderrb: return 7;
	    case gp_select:     return 8;
	    case gp_start:      return 9;
	    case gp_stickl:     return 10;
	    case gp_stickr:     return 11;
	    case gp_padu:       return 12;
	    case gp_padd:       return 13;
	    case gp_padl:       return 14;
	    case gp_padr:       return 15;
		case gp_paddlel:	return 16;
		case gp_paddler:	return 17;
		case gp_paddlelb:	return 18;
		case gp_paddlerb:	return 19;
		/*case gp_extra1: return 20;
		case gp_extra2: return 21;
		case gp_extra3: return 22;
		case gp_extra4: return 23;
		case gp_extra5: return 24;
		case gp_extra6: return 25;*/
        default: return -1;
        }
	}