enemy_put_on_layer(); // passa por baixo de portas e batentes
VEL_MODIFIER = 1;
FINAL_VEL = 1;

can_hear_alert = function() { return false; }
hear_alert = function(_x, _y) { return false; }

// Indica se o inimigo está sendo iluminado pela lanterna.
in_flashlight_cone = false;

// Transformação em objeto normal (Pílula e Lanterna)
normal_obj  = noone;   // cada filho diz qual é sua versão "normal"
normal_inst = noone;
FLASHLIGHT_TIME = 3 * game_get_speed(gamespeed_fps);   // quanto tempo a lanterna transforma
was_lit = false;   // estava na luz no frame anterior?

transform = function(_time) {
    if (normal_obj == noone) return;
    if (instance_exists(normal_inst)) {   // já transformado: renova o tempo
        with (normal_inst) {
            alarm[0] = _time;
            FRAME_INTEVAL = 1;
            image_alpha = 1;
            alarm[1] = tps;
        }
        return;
    }
    instance_create_layer(x, y, "Instances", obj_enemy_poof);
    normal_inst = instance_create_layer(x, y, "Instances", normal_obj, { owner: id, time: _time });
    image_alpha = 0;
}

is_transformed = function() { return instance_exists(normal_inst); }
