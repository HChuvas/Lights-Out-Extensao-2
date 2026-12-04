// Pílula: congela todos os inimigos e transforma em objetos normais por 5 segundos
global.frozen = true;
EFFECT_TIME = 5 * game_get_speed(gamespeed_fps);

with (enemy_parent) transform(other.EFFECT_TIME);

alarm[0] = EFFECT_TIME;
