
//definir nivel actual
global.current_level = room;

scr_save_game();




switch(global.selected_character)
{
    case 0:
        character_idle = blue_idle;
        character_walk = blue_walk;
        character_jump = blue_jump;
    break;

    case 1:
        character_idle = whiteIdle;
        character_walk = whiteWalk;
        character_jump = whiteJump;
    break;

   
}


window_set_size(1280,720)
xsp=0
ysp=0


if !variable_global_exists("coins")
{
	global.coins = 0;
}
