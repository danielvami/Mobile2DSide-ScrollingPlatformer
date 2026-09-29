// Los recursos de Script han cambiado para la v2.3.0 Consulta
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para más información
function scr_save_game()
{
    var _buffer = buffer_create(1024, buffer_fixed, 1);

    buffer_write(_buffer, buffer_u32, global.coins);
	
	buffer_write(_buffer, buffer_u8, global.selected_character);
	
	buffer_write(_buffer, buffer_bool, global.char2_unlocked);
	
	
	// GUARDAR NIVEL ACTUAL
	buffer_write(_buffer, buffer_u16, global.current_level);
	
	//  Guarda el nivel máximo desbloqueado
    // Se usa buffer_u8 (entero pequeño sin signo) porque los niveles no van a pasar de 255.
    buffer_write(_buffer, buffer_u8, global.nivel_maximo_desbloqueado);
	

    buffer_write(_buffer, buffer_string, global.coins_collected);

    buffer_save(_buffer, "save.sav");

    buffer_delete(_buffer);
	
	
}