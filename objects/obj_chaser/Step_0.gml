// Lanterna: transforma só no momento em que a luz encosta (precisa sair da luz para pegar de novo)
if (in_flashlight_cone && !was_lit) transform(FLASHLIGHT_TIME);
was_lit = in_flashlight_cone;

// Volta a aparecer aos poucos depois da transformação
if (!is_transformed() && image_alpha < 1) image_alpha = min(1, image_alpha + 1 / 25);

// Congela iminigo caso necessário (ex: Pílula, troca de sala)
if (global.frozen || is_transformed()) {
    image_speed = 0; // para a animação
    for (var i = 0; i < 8; i++) { // pausa todos os alarms
        if (alarm[i] > 0) alarm[i] += 1;
    }
    exit;
}

//web slow
FINAL_VEL = VEL * VEL_MODIFIER;

image_speed = 1;

rng = irandom(100);

state_behavior();
enemy_separation(5, 2, 4, true, obj_chaser);
enemy_separation(12, 2, 4, true, obj_spider);
enemy_separation(16, 2, 4, true, Clown);

if (on_path){
	path_move();
}