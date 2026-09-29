/// @description Dibujar botón elástico con texto escalado

// 1. Configurar la fuente y la escala de la letra
draw_set_font(Font1);
var _escala_letra = 0.8; // <--- ¡CÁMBIALO A 0.8 para que coincida EXACTAMENTE con el tamaño calculado en el Step!

// ==========================================
// LÓGICA DE TEXTO DINÁMICA
// ==========================================
var _texto_a_dibujar = button_text;

if (action == 3) {
    if (global.selected_character == 0) _texto_a_dibujar = "SELECCIONADO";
    else _texto_a_dibujar = "SELECCIONAR";
}
else if (action == 4) {
    if (global.char2_unlocked == true) {
        if (global.selected_character == 1) _texto_a_dibujar = "SELECCIONADO";
        else _texto_a_dibujar = "SELECCIONAR";
    } else {
        _texto_a_dibujar = "DESBLOQUEAR\n10 COINS"; 
    }
}
// =========================================================================
// NUEVOS CASOS: ASIGNAR TEXTO DE NIVELES (Ampliación a 5 niveles)
// =========================================================================
else if (action == 9) {
    _texto_a_dibujar = "NIVEL 1";
}
else if (action == 10) {
    if (global.nivel_maximo_desbloqueado >= 2) _texto_a_dibujar = "NIVEL 2"; 
    else _texto_a_dibujar = "BLOQUEADO";
}
else if (action == 11) {
    if (global.nivel_maximo_desbloqueado >= 3) _texto_a_dibujar = "NIVEL 3"; 
    else _texto_a_dibujar = "BLOQUEADO";
}
else if (action == 12) {
    _texto_a_dibujar = "NIVELES"; 
}
else if (action == 13) { // <-- NUEVO: Dibujar Nivel 4
    if (global.nivel_maximo_desbloqueado >= 4) _texto_a_dibujar = "NIVEL 4"; 
    else _texto_a_dibujar = "BLOQUEADO";
}
else if (action == 14) { // <-- NUEVO: Dibujar Nivel 5
    if (global.nivel_maximo_desbloqueado >= 5) _texto_a_dibujar = "NIVEL 5"; 
    else _texto_a_dibujar = "BLOQUEADO";
}

// 2. CONFIGURAR MÁRGENES (Se quedan fijos, la letra es la que se encoge)
var _ancho_maximo_permitido = 280; 
var _separacion_lineas = 25; // Separación base para textos multilínea
var _padding_horizontal = 45;      
var _padding_vertical = 30;        

// 3. CALCULAR ANCHO Y ALTO DINÁMICO EN BASE A LA NUEVA LETRA
var _ancho_real_texto = string_width(_texto_a_dibujar) * _escala_letra;
if (string_count("\n", _texto_a_dibujar) > 0) {
    _ancho_real_texto = string_width("DESBLOQUEAR") * _escala_letra; 
}

var _ancho_final = max(180, min(_ancho_maximo_permitido, _ancho_real_texto + _padding_horizontal));
var _alto_real_texto = string_height_ext(_texto_a_dibujar, _separacion_lineas, (_ancho_final - _padding_horizontal) / _escala_letra) * _escala_letra;
var _alto_final = max(60, _alto_real_texto + _padding_vertical); 

// 4. COORDENADAS DE ORIGEN
var _draw_x = x;
var _draw_y = y;

// 5. DIBUJAR SPRITE (Usa las variables de color y alpha del Step para el efecto elástico/hundido)
draw_sprite_stretched_ext(sprite_index, image_index, _draw_x, _draw_y, _ancho_final, _alto_final, btn_color, btn_alpha);

// 6. CONFIGURAR ALINEACIÓN PARA EL CENTRADO PERFECTO DEL TEXTO
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);

var _centro_x = _draw_x + (_ancho_final / 2);
var _centro_y = _draw_y + (_alto_final / 2);


// 7. DIBUJAR EL TEXTO TRANSFORMADO (Soporta saltos de línea perfectos)
// Parámetros: x, y, string, sep, w_max, escala_x, escala_y, ángulo
draw_text_ext_transformed(_centro_x, _centro_y, _texto_a_dibujar, _separacion_lineas, (_ancho_final - _padding_horizontal) / _escala_letra, _escala_letra, _escala_letra, 0);

// 8. Resetear alineación y color por buena práctica
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);