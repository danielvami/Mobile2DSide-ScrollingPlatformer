/// @description Dibujar únicamente las vidas del jugador
var draw_x = 8;
var draw_y = 8;
var h_dist = 20;

// Dibujar los corazones de vida en la esquina superior izquierda
for(var i=0; i<lives; i++){
    draw_sprite(spr_heart, 0, draw_x + (i*h_dist), draw_y);
}