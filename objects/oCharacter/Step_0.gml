ysp += 0.1

xsp = 0

if keyboard_check(vk_left) || global.move_left
{
	xsp = -1
}

if keyboard_check(vk_right)  || global.move_right
{
	xsp = 1
}


// =========================
// SALTO
// =========================

if place_meeting(x, y + 1, oSolid)
{
	ysp = 0
	
	if keyboard_check(vk_up) || global.jump_pressed
	{
		ysp = -3
	}
}


// =========================
// MOVIMIENTO
// =========================

// DESPEGAR DE PAREDES

if place_meeting(x + 1, y, oSolid)
{
	x -= 1
}

if place_meeting(x - 1, y, oSolid)
{
	x += 1
}

move_and_collide(xsp, ysp, oSolid)


// =========================
// DIRECCION DEL SPRITE
// =========================

if xsp != 0
{
	image_xscale = sign(xsp)
}


// =========================
// ANIMACIONES
// =========================

if !place_meeting(x, y + 1, oSolid)
{
	sprite_index = character_jump
}
else
{
	if xsp != 0
	{
		sprite_index = character_walk
	}
	else
	{
		sprite_index = character_idle
	}
}


// =========================
// BANDERA
// =========================
if place_meeting(x, y, oFlag)
{
    // 1. REVISAR QUÉ NIVEL ESTAMOS GANANDO PARA DESBLOQUEAR EL SIGUIENTE
    if (room == Room1 && global.nivel_maximo_desbloqueado == 1) 
    {
        global.nivel_maximo_desbloqueado = 2;
        scr_save_game(); 
    }
    else if (room == Room2 && global.nivel_maximo_desbloqueado == 2) 
    {
        global.nivel_maximo_desbloqueado = 3;
        scr_save_game(); 
    }
    else if (room == Room3 && global.nivel_maximo_desbloqueado == 3) 
    {
        global.nivel_maximo_desbloqueado = 4;
        scr_save_game(); 
    }
    else if (room == Room4 && global.nivel_maximo_desbloqueado == 4) 
    {
        global.nivel_maximo_desbloqueado = 5;
        scr_save_game(); 
    }
    
    // 2. CONTROL DE MONETIZACIÓN: INTERSTICIAL NATURAL
    if (instance_exists(objGame) && objGame.intersticial_cargado == true) 
    {
        AdMob_Interstitial_Show(); // Detona el anuncio a pantalla completa suavemente
    }
    else 
    {
        // Si no hay anuncio listo o se está reseteando, avanza directo sin trabar nada
        room_goto_next();
    }
}


// =========================
// PICOS
// =========================

if place_meeting(x, y, oSpikes)
{
	room_restart()
}

show_debug_message(string(global.move_right) + " " + string(global.jump_pressed));