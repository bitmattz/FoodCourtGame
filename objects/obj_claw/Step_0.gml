// Pressed
if (keyboard_check_pressed(vk_space)) {
    sprite_index = claw_clawing;
    image_index = 0;
    image_speed = 1;
}

// Stop at end
if (image_speed > 0 && image_index >= image_number - 1) {
    image_index = image_number - 1;
    image_speed = 0;
}

// Released
if (keyboard_check_released(vk_space)) {
    image_speed = -1;
}

// Stop at beginning
if (image_speed < 0 && image_index <= 0) {
    image_index = 0;
    image_speed = 0;
}
