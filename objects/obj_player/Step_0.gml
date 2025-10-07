
claw.x = x + claw_x ;
claw.y = y + claw_y;



//============MOVEMENTS=======================

var move_speeds = move_speed;


var hsp = 0;

// Keyboard
if (keyboard_check(ord("A"))) {
    hsp = -move_speeds;
	sprite_index = player_left
}else if (keyboard_check(ord("D"))) {
    hsp = move_speeds;
	sprite_index = player_right
}else{
	sprite_index = player_idle
}

if (keyboard_check(vk_shift) || keyboard_check(vk_shift) || gamepad_button_check(0, gp_shoulderl)) {
    move_speed = 8;
	image_speed = 8;
} else {
    move_speed = 4;
	image_speed = 4;
}

//Control

var axis_x = gamepad_axis_value(0, gp_axislh); 

if (abs(axis_x) > 0.2) {
    hsp = axis_x * move_speeds;
	
	if (axis_x > 0) {
        sprite_index = player_right
    } else {
        sprite_index = player_left
    }
	
}


x += hsp;
x = clamp(x, 0, room_width - sprite_width);

if keyboard_check_pressed(vk_space){
	claw.image_speed = 1

}

