/// @description Detectar toque en base al tamaño elástico real multilínea

// =========================================================================
// 1. CALCULAR TAMAÑO REAL DEL BOTÓN CON LETRA ESCALADA
// =========================================================================
draw_set_font(Font1);
var _escala_letra = 0.8; // <--- ¡TIENE QUE SER EL MISMO NÚMERO QUE EN EL DRAW!

var _txt_medir = button_text;

if (action == 3) {
    if (global.selected_character == 0) _txt_medir = "SELECCIONADO"; else _txt_medir = "SELECCIONAR";
} else if (action == 4) {
    if (global.char2_unlocked == true) {
        if (global.selected_character == 1) _txt_medir = "SELECCIONADO"; else _txt_medir = "SELECCIONAR";
    } else {
        _txt_medir = "DESBLOQUEAR\n10 COINS";
    }
} 
// =========================================================================
// NUEVA MEDICIÓN DINÁMICA PARA LOS BOTONES DE NIVELES (Ampliación a 5 niveles)
// =========================================================================
else if (action == 9) {
    _txt_medir = "NIVEL 1";
} else if (action == 10) {
    if (global.nivel_maximo_desbloqueado >= 2) _txt_medir = "NIVEL 2"; else _txt_medir = "BLOQUEADO";
} else if (action == 11) {
    if (global.nivel_maximo_desbloqueado >= 3) _txt_medir = "NIVEL 3"; else _txt_medir = "BLOQUEADO";
} else if (action == 13) { // <-- NUEVO: Medición Nivel 4
    if (global.nivel_maximo_desbloqueado >= 4) _txt_medir = "NIVEL 4"; else _txt_medir = "BLOQUEADO";
} else if (action == 14) { // <-- NUEVO: Medición Nivel 5
    if (global.nivel_maximo_desbloqueado >= 5) _txt_medir = "NIVEL 5"; else _txt_medir = "BLOQUEADO";
}

var _ancho_maximo_permitido = 280;
var _separacion_lineas = 25 * _escala_letra;
var _padding_horizontal = 45;
var _padding_vertical = 30;

var _ancho_real_texto = string_width(_txt_medir) * _escala_letra;
if (string_count("\n", _txt_medir) > 0) {
    _ancho_real_texto = string_width("DESBLOQUEAR") * _escala_letra;
}

var _ancho_final = max(180, min(_ancho_maximo_permitido, _ancho_real_texto + _padding_horizontal));
var _alto_real_texto = string_height_ext(_txt_medir, 25, _ancho_final - _padding_horizontal) * _escala_letra;
var _alto_final = max(60, _alto_real_texto + _padding_vertical);

// Límites matemáticos exactos basados en el tamaño de la letra chica
var x1 = x;
var y1 = y;
var x2 = x + _ancho_final;
var y2 = y + _alto_final;


// =========================================================================
// 2. REVISAR INTERACCIÓN TÁCTIL EN EL DISPOSITIVO
// =========================================================================
var _dedo_encima = false; 

for (var i = 0; i < 4; i++) {
    if (device_mouse_check_button(i, mb_left)) {
        // Coordenadas del dedo en el menú (Coordenadas de la Room)
        var touch_x = device_mouse_x(i);
        var touch_y = device_mouse_y(i);
        
        // ¿El dedo está dentro del rectángulo calculado arriba?
        if (touch_x >= x1 && touch_x <= x2 && touch_y >= y1 && touch_y <= y2) {
            _dedo_encima = true;
            
            // Feedback visual de hundido
            btn_color = c_dkgray;
            btn_alpha = 0.8;
            
            // Si es el primer instante en que se toca, ejecuta la acción
            if (device_mouse_check_button_pressed(i, mb_left)) {
                switch(action)
                {
                    case 1: // Botón Jugar (Lleva al nivel actual salvado)
                        room_goto(global.current_level);
                    break;
                    
                    case 2: // Botón para ir a Selección de Personajes
                        room_goto(characters);
                    break;
                
                    case 3: // Seleccionar Personaje 1
                        global.selected_character = 0;
                        scr_save_game();
                    break;
        
                    case 4: // Mecánica de Compra y Selección del Personaje 2 (Blanco)
                        if (global.char2_unlocked == true) 
                        {
                            global.selected_character = 1;
                            scr_save_game();
                        } 
                        else if (global.coins >= 10) 
                        {
                            global.coins -= 10;
                            global.char2_unlocked = true;
                            scr_save_game();
                        } 
                        else 
                        {
                            show_debug_message("¡Monedas insuficientes! Necesitas 10 monedas.");
                        }
                    break;
                
                    case 5: // Botón "Reanudar" (Menú de Pausa)
                        room_goto(global.current_level);
                    break;
                
                    case 6: // Botón "Volver al Menú"
                        room_goto(Menu);
                    break;
                    
                    case 7: // Botón Reiniciar Todo
                        if (file_exists("save.sav")) file_delete("save.sav");
                        game_restart();
                    break;
                    
                    case 8: // Botón Salir del Juego por completo
                        game_end();
                    break;
                    
                    // =========================================================================
                    // NUEVOS CASOS: SELECCIÓN DE NIVELES (9, 10 y 11)
                    // =========================================================================
                    case 9: // Botón Nivel 1 (Siempre abierto)
                        room_goto(Room1); // <-- Asegúrate de que se llame exactamente igual a tu Room del Nivel 1
                    break;
                    
                    case 10: // Botón Nivel 2 (Requiere haber pasado el Nivel 1)
                        if (global.nivel_maximo_desbloqueado >= 2) {
                            room_goto(Room2); // <-- Tu Room de nivel 2
                        }
                    break;
                    
                    case 11: // Botón Nivel 3 (Requiere haber pasado el Nivel 2)
                        if (global.nivel_maximo_desbloqueado >= 3) {
                            room_goto(Room3); // <-- Tu Room de nivel 3
                        }
                    break;
					case 12: // Botón Niveles 
                        
                            room_goto(levels); // 
                    break;
					case 13: // Botón Nivel 4 (Requiere haber pasado el Nivel 3)
                        if (global.nivel_maximo_desbloqueado >= 4) {
                            room_goto(Room4); // <-- Tu Room de nivel 4
                        }
                    break;
					case 14: // Botón Nivel 5 (Requiere haber pasado el Nivel 4)
                        if (global.nivel_maximo_desbloqueado >= 5) {
                            room_goto(Room5); // <-- Tu Room de nivel 5
                        }
                    break;
					
                }
            }
        }
    }
}

// 3. Si en este frame ningún dedo está en el botón, recupera su color original
if (!_dedo_encima) {
    btn_color = c_white;
    btn_alpha = 1.0;
}