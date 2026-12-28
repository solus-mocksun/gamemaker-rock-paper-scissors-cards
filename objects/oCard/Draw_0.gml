/// @description Insert description here
// You can write your code in this editor

/// @description Insert description here
// You can write your code in this editor
//if the card is farther than 1 from its target
if(abs(x - target_x) > 1) {
	depth = -200;
	x = lerp(x, target_x, .2);
} else {
	//set its x to the target as well as the depth
	x = target_x;
	depth = target_depth;
}

//if the card is farther than 1 from its target
if(abs(y - target_y) > 1) {
	depth = -200;
	y = lerp(y, target_y, .2);
	if (moveSound and !hover){
		audio_play_sound(sSlide,10,false);
		moveSound = false;
	}
} else {
	//set the y to the target as well as the depth
	y = target_y;
	depth = target_depth;
	moveSound=true;
}

//draw the card to the target depth (this is for staggered effects)
//depth = target_depth;

//show the card's face based on its index
if(face_index == 0) sprite_index = sPap;
if(face_index == 1) sprite_index = sRock;
if(face_index == 2) sprite_index = sS;

//BUT if the card is face up, just show the card back
if(!face_up) sprite_index = sCard;

//draw the card
draw_sprite(sprite_index, image_index, x, y);









