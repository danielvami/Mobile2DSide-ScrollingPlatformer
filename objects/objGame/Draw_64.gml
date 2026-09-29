if (room != Menu && room != characters && room != Pause && room != theEnd && room != levels) 
{
    var _ancho = display_get_gui_width();
    var _alto = display_get_gui_height();
    
    // ==========================================
    // 1. DIBUJAR INTERFAZ SUPERIOR (Monedas y Vidas)
    // ==========================================
    var draw_x = 8;
    var draw_y = 8;
    var h_dist = 20;

    // Dibujar Corazones
    for(var i = 0; i < lives; i++){
        draw_sprite(spr_heart, 0, draw_x + (i * h_dist), draw_y);
    }

    // Configurar fuente para las Monedas
    draw_set_font(Font1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    // Dibujar Monedas
    draw_sprite(sprCoin, 0, _ancho - 160, draw_y + 7);
    draw_text(_ancho - 210, draw_y, string(global.coins));
    
    // ==========================================
    // BOTÓN DE PAUSA AUTOMATIZADO CON TEXTO "II" 
    // ==========================================
    var _tam_pausa = 70; // CRECIDO A 70X70
    var draw_pause_x = _ancho - _tam_pausa - 15; // Ajustamos el margen derecho
    var draw_pause_y = 15;

    // Asegurar que las variables de color de pausa existan en el objeto
    if (!variable_global_exists("color_btn_pause")) global.color_btn_pause = c_white;
    if (!variable_global_exists("alpha_btn_pause")) global.alpha_btn_pause = 1.0;

    // 1. Dibujamos el fondo del botón (Crecido a 70x70)
    draw_sprite_stretched_ext(sprButton, 0, draw_pause_x, draw_pause_y, _tam_pausa, _tam_pausa, global.color_btn_pause, global.alpha_btn_pause);

    // 2. Dibujamos el texto "II" centrado y encogido para que quepa perfecto
    draw_set_font(Font1);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    
    var _centro_pausa_x = draw_pause_x + (_tam_pausa / 2);
    var _centro_pausa_y = draw_pause_y + (_tam_pausa / 2);
    
    // TEXTO INTELIGENTE: Se aplica una escala de 0.6 (60% de su tamaño original) 
    // para que las dos líneas queden finas y estéticas dentro del cuadro.
    // Parámetros: (x, y, string, escala_x, escala_y, angulo)
    draw_text_transformed(_centro_pausa_x, _centro_pausa_y, "II", 0.6, 0.6, 0);
    // ==========================================
    // 2. DIBUJAR CONTROLES INFERIORES
    // ==========================================
    var _tam = 70;
    var _margen_inferior = 20;
    
    var draw_left_x = 40;
    var draw_left_y = _alto - _margen_inferior - _tam;
    
    var draw_right_x = draw_left_x + _tam + 30;
    var draw_right_y = _alto - _margen_inferior - _tam;
    
    var draw_jump_x = _ancho - 40 - _tam;
    var draw_jump_y = _alto - _margen_inferior - _tam;
    
    // Verificar que existan las variables de las flechas por seguridad
    if (!variable_global_exists("color_btn_left")) exit; 

    // Dibujar las flechas (Usa sprites reales sprBtnLeft, sprBtnRight, sprBtnJump)
    draw_sprite_stretched_ext(sprBtnLeft, 0, draw_left_x, draw_left_y, _tam, _tam, global.color_btn_left, global.alpha_btn_left);
    draw_sprite_stretched_ext(sprBtnRight, 0, draw_right_x, draw_right_y, _tam, _tam, global.color_btn_right, global.alpha_btn_right);
    draw_sprite_stretched_ext(sprBtnJump, 0, draw_jump_x, draw_jump_y, _tam, _tam, global.color_btn_jump, global.alpha_btn_jump);
    
    // Resetear alineación por buena práctica
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}