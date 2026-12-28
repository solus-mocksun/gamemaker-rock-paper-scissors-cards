/// @description Insert description here
// You can write your code in this editor


/// @description Insert description here
// You can write your code in this editor

//switch statement is funcationally similar to a long if/else
//this allows us to make it so our states run mutually exclusively

//show_debug_message("deck: "+string(ds_list_size(deck)));
//show_debug_message("player_hand: "+string(ds_list_size(player_hand)));
//show_debug_message("player_select: "+string(ds_list_size(player_selected)));
//show_debug_message("opp_hand: "+string(ds_list_size(opp_hand)));
//show_debug_message("opp_sel: "+string(ds_list_size(opp_selected)));
//show_debug_message("discard: "+string(ds_list_size(discard)));
//show_debug_message("TOTAL: "+string(ds_list_size(deck)+
//							ds_list_size(player_hand)+
//							ds_list_size(player_selected)+
//							ds_list_size(opp_hand)+
//							ds_list_size(opp_selected)+
//							ds_list_size(discard))+"\n");

switch(state) {
	case STATES.DEAL:
		//if the move timer has reset
		if(move_timer == 0) {
			//how many cards the player has
			var _player_num = ds_list_size(player_hand)+ds_list_size(opp_hand);
			//if the player has less than 4 cards
			if(_player_num < 6) {
				
				// do opp first:
				
				if (ds_list_size(opp_hand)<3){
					//grab the top card of the deck
					var _dealt_card = ds_list_find_value(deck, ds_list_size(deck) - 1);
					//remove the card's index from the deck
					ds_list_delete(deck, ds_list_size(deck) - 1);
					//add that card to the player's hand
					ds_list_add(opp_hand, _dealt_card);
		
					//set the card's target position to the hand area
					_dealt_card.target_x = room_width*.5 -(hand_x_offset*2) + ds_list_size(opp_hand) * hand_x_offset;
					_dealt_card.target_y = room_height * 0.2;
					//_dealt_card.x = room_width/4 + _player_num * hand_x_offset;
					//_dealt_card.y = room_height * 0.8;
					//let the card know it's in the player's hand
					//_dealt_card.in_player_hand = true;
				}else{
				//grab the top card of the deck
				var _dealt_card = ds_list_find_value(deck, ds_list_size(deck) - 1);
				//remove the card's index from the deck
				ds_list_delete(deck, ds_list_size(deck) - 1);
				//add that card to the player's hand
				ds_list_add(player_hand, _dealt_card);
		
				//set the card's target position to the hand area
				_dealt_card.target_x = room_width*.5 -( hand_x_offset*2)  + ds_list_size(player_hand) * hand_x_offset;
				_dealt_card.target_y = room_height * 0.8;
				//_dealt_card.x = room_width/4 + _player_num * hand_x_offset;
				//_dealt_card.y = room_height * 0.8;
				//let the card know it's in the player's hand
				_dealt_card.in_player_hand = true;
				_dealt_card.face_up=true;
				}
			} else {
				randomize();
				var _temp =irandom_range(0,2);
				var _opPick = ds_list_find_value(opp_hand,_temp);
				ds_list_add(opp_selected,_opPick);
				ds_list_delete(opp_hand,_temp);
				_opPick.target_x = room_width*0.5;
				_opPick.target_y = room_height*0.4;
				state = STATES.PICK;
			}
		}
		break;
	case STATES.PICK:
		//show_debug_message("pick state");
		//if the player has selected two cards
		if(ds_list_size(player_selected) == 1) {
			//start resolving
			state = STATES.COMPARE;
		}
		//if we're resolving but not cleaning up
		break;
	case STATES.COMPARE:
		//if the two selected cards match or do not match, tell the player in a
		//debug message
		var player_val = ds_list_find_value(player_selected, 0).face_index;
		var opp_val = ds_list_find_value(opp_selected, 0).face_index;
		
		if (opp_val-player_val == -1 or opp_val-player_val ==2){
			show_debug_message("opp");
			target_opp_score=true;
		}else if(opp_val-player_val == 0){
			show_debug_message("no");
		} else{
			show_debug_message("player");
			target_player_score=true;
		}
		//start cleaning up
		state = STATES.CLEANUP;
		move_timer=1;
		//if we're resolving and cleaning up
		break;
	case STATES.CLEANUP:
	//show_debug_message( ds_list_size(discard));
	if (clean_up_counter > 40){
	if (ds_list_size(opp_selected)>0){
		var _hand_card = ds_list_find_value(opp_selected, ds_list_size(opp_selected) - 1);
		_hand_card.face_up=true;
	}
	
	if (target_player_score = true){
		audio_play_sound(sWin,10,false);
		player_score++;
		target_player_score=false;
	}
	if (target_opp_score = true){
		audio_play_sound(sLose,10,false);
		opp_score++;
		target_opp_score=false;
	}
	}
	if (clean_up_counter>60){
	if (move_timer==0){
		if (ds_list_size(opp_selected)>0){
			//get the last card
			var _hand_card = ds_list_find_value(opp_selected, ds_list_size(opp_selected) - 1);
			
			//remove its index from the player's hand and add it to the discard list
			ds_list_delete(opp_selected, ds_list_size(opp_selected) - 1);
			ds_list_add(discard, _hand_card);
			
			//set the card's target position to the discard area
			_hand_card.target_x = room_width * 0.8;
			_hand_card.target_y = y-ds_list_size(discard)*2;
			_hand_card.target_depth=-ds_list_size(discard);
			_hand_card.face_up=true;
		}
		else if (ds_list_size(player_selected)>0){
			//get the last card
			var _hand_card = ds_list_find_value(player_selected, ds_list_size(player_selected) - 1);
			
			//remove its index from the player's hand and add it to the discard list
			ds_list_delete(player_selected, ds_list_size(player_selected) - 1);
			ds_list_add(discard, _hand_card);
			
			//set the card's target position to the discard area
			_hand_card.target_x = room_width * 0.8;
			_hand_card.target_y = y-ds_list_size(discard)*2;
			_hand_card.target_depth=-ds_list_size(discard);
			_hand_card.face_up=true;
		}
		else if (ds_list_size(opp_hand)>0){
			//get the last card
			var _hand_card = ds_list_find_value(opp_hand, ds_list_size(opp_hand) - 1);
			
			//remove its index from the player's hand and add it to the discard list
			ds_list_delete(opp_hand, ds_list_size(opp_hand) - 1);
			ds_list_add(discard, _hand_card);
			
			//set the card's target position to the discard area
			_hand_card.target_x = room_width * 0.8;
			_hand_card.target_y = y-ds_list_size(discard)*2;
			_hand_card.target_depth=-ds_list_size(discard);
			_hand_card.face_up=true;
		}
		else if (ds_list_size(player_hand)>0){
			//get the last card
			var _hand_card = ds_list_find_value(player_hand, ds_list_size(player_hand) - 1);
			
			//remove its index from the player's hand and add it to the discard list
			ds_list_delete(player_hand, ds_list_size(player_hand) - 1);
			ds_list_add(discard, _hand_card);
			
			//set the card's target position to the discard area
			_hand_card.hover = false;
			_hand_card.target_x = room_width * 0.8;
			_hand_card.target_y = y-ds_list_size(discard)*2;
			_hand_card.target_depth=-ds_list_size(discard);
			_hand_card.in_player_hand = false;
			_hand_card.face_up=true;
		}else{
			ds_list_clear(player_selected);
			ds_list_clear(player_hand);
			if (ds_list_size(deck)>0)
			state = STATES.DEAL;
			clean_up_counter=0;
			
		}
	}
	}
		clean_up_counter++;
		break;
	case STATES.SHUFFLE:
		//get the discard size
		//take the last discard and move it to the deck
		//if there's no more cards in the discard, shuffle the deck
		//state = deal
		var _player_dis = ds_list_size(discard);
		if (_player_dis>0){
			show_debug_message("isgonnagotodexk");
			var _hand_card = ds_list_find_value(discard, ds_list_size(discard) - 1);
			//remove its index from the dis and add to deck
			ds_list_delete(discard, ds_list_size(discard) - 1);
			ds_list_add(deck, _hand_card);
			_hand_card.target_x =x;
			_hand_card.target_y =y-60;
			//reset everuthinh in Ocard
			_hand_card.face_up=false;
			
		}else{
			if (shuffle_counter>=50 and shuffle_counter < 160 ){
			randomize();
			if (shuffle_counter=50){
			ds_list_shuffle(deck);
			for(var _i = 0; _i < num_cards; _i++) {
				deck[| _i].target_depth = num_cards - _i;
				//deck[| _i].y = y - (2 * _i);
			}
			}
			//set the depth and y pos of the cards to be staggered
			//to make it look like a real deck
			if (redeck_counter %4==0 and redeck_counter_index < num_cards){
				show_debug_message(redeck_counter_index);
				var temp =num_cards-redeck_counter_index-1;
				deck[|redeck_counter_index].target_y = y - (2 * redeck_counter_index);
				redeck_counter_index++;
			}
			
			}
			else if (shuffle_counter >160){
			state=STATES.DEAL;
			shuffle_counter=0;
			redeck_counter=0;
			redeck_counter_index=0;
			}
			shuffle_counter++;
			redeck_counter++;
			
		}
		break;
}

//increment the move timer every frame
move_timer++;
//if the move timer is 16 or more
if(move_timer > 20) {
	//reset it
	//a card can move on the next frame
	move_timer = 0;
}

if (ds_list_size(deck)==0 and ds_list_size(player_hand)==0 and ds_list_size(player_selected)==0){
	if (discard[|ds_list_size(discard)-1].x==room_width * 0.8)
	state=STATES.SHUFFLE;
}



