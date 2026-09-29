// 1. Resetear variables de movimiento y estados
global.move_left = false;
global.move_right = false;
global.jump_pressed = false;
global.pause_pressed = false; // Nueva variable global para activar menú de pausa

// Valores por defecto para efectos visuales (blancos y sólidos)
global.alpha_btn_left  = 1.0; global.color_btn_left  = c_white;
global.alpha_btn_right = 1.0; global.color_btn_right = c_white;
global.alpha_btn_jump  = 1.0; global.color_btn_jump  = c_white;
global.alpha_btn_pause = 1.0; global.color_btn_pause = c_white;

if (room != Menu && room != characters && room != Pause && room != theEnd && room != levels) 
{
    var _ancho = display_get_gui_width();
    var _alto = display_get_gui_height();

    // DIMENSIONES DE LOS BOTONES
    var _tam = 70; 
    var _margen_inferior = 20; // Pegados a la nueva franja inferior

    // Coordenadas Flecha Izquierda
    var bl_x1 = 40;
    var bl_y1 = _alto - _margen_inferior - _tam;
    var bl_x2 = bl_x1 + _tam;
    var bl_y2 = bl_y1 + _tam;

    // Coordenadas Flecha Derecha
    var br_x1 = bl_x2 + 30; 
    var br_y1 = _alto - _margen_inferior - _tam;
    var br_x2 = br_x1 + _tam;
    var br_y2 = br_y1 + _tam;

    // Coordenadas Botón Salto
    var bj_x1 = _ancho - 40 - _tam;
    var bj_y1 = _alto - _margen_inferior - _tam;
    var bj_x2 = bj_x1 + _tam;
    var bj_y2 = bj_y1 + _tam;
    
    // Coordenadas Botón Pausa CORREGIDAS (Tamaño 70x70)
    var _tam_pausa = 70;
    var bp_x1 = _ancho - _tam_pausa - 15;
    var bp_y1 = 15;
    var bp_x2 = bp_x1 + _tam_pausa;
    var bp_y2 = bp_y1 + _tam_pausa;

    // 2. Escanear Multitáctil
    for (var i = 0; i < 4; i++) {
        if (device_mouse_check_button(i, mb_left)) {
            var touch_x = device_mouse_x_to_gui(i);
            var touch_y = device_mouse_y_to_gui(i);
            
            // Dedo en Flecha Izquierda
            if (touch_x >= bl_x1 && touch_x <= bl_x2 && touch_y >= bl_y1 && touch_y <= bl_y2) {
                global.move_left = true;
                global.color_btn_left = c_dkgray;
                global.alpha_btn_left = 0.8;
            }
            
            // Dedo en Flecha Derecha
            if (touch_x >= br_x1 && touch_x <= br_x2 && touch_y >= br_y1 && touch_y <= br_y2) {
                global.move_right = true;
                global.color_btn_right = c_dkgray;
                global.alpha_btn_right = 0.8;
            }
            
            // Dedo en Botón de Salto
            if (touch_x >= bj_x1 && touch_x <= bj_x2 && touch_y >= bj_y1 && touch_y <= bj_y2) {
                global.jump_pressed = true;
                global.color_btn_jump = c_dkgray;
                global.alpha_btn_jump = 0.8;
            }
            
            // Dedo en Botón de Pausa (Solo se activa al dar un toque)
            if (device_mouse_check_button_pressed(i, mb_left)) {
                if (touch_x >= bp_x1 && touch_x <= bp_x2 && touch_y >= bp_y1 && touch_y <= bp_y2) {
                    global.pause_pressed = true;
                    global.color_btn_pause = c_dkgray;
                    // Aquí puedes poner tu script o código para abrir el menú de pausa
                    room_goto(Pause); 
                }
            }
        }
    }
}