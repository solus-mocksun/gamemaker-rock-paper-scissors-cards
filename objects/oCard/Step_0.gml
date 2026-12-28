/// @description Insert description here
// You can write your code in this editor
//in_player_hand = is_undefined(ds_list_find_index(oCardMan.player_hand,id));
//the manager is in the picking state
if(oCardMan.state == STATES.PICK) {
	//if the player has not yet selected two cards
	if(ds_list_size(oCardMan.player_selected) < 1) {
		//and if the card is in the player's hand and is not face up
		if(in_player_hand ) {
			//mouse is over the card and the player pressed the left mouse btn
			if(position_meeting(mouse_x, mouse_y, id) && mouse_check_button_pressed(mb_left)) {
				//flip over the card and add it to the player's selected list
				face_up = true;
				target_y = room_height*0.6;
				target_x = room_width*0.5;
				in_player_hand = false;
				ds_list_add(oCardMan.player_selected, id);
				ds_list_delete(oCardMan.player_hand,ds_list_find_index(oCardMan.player_hand,id));
				hover=false;
			}
			else if (position_meeting(mouse_x, mouse_y, id)){
					target_y = room_height*0.78;
					hover=true;
			}else{
				target_y = room_height*0.8;
				hover=true;
			}
		}

	}
}





