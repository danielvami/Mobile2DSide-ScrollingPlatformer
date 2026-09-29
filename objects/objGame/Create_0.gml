// ==========================================
// 1. VARIABLES GLOBALES DE CONTROLES TÁCTILES
// ==========================================
global.move_left = false;
global.move_right = false;
global.jump_pressed = false;

// ==========================================
// 2. INICIALIZACIÓN BASE DE ADMOB
// ==========================================
AdMob_Initialize();
intersticial_cargado = false; 

// ==========================================
// 3. INICIALIZACIÓN DE VARIABLES POR DEFECTO
// ==========================================
if !variable_global_exists("coins") { global.coins = 0; }
if !variable_global_exists("selected_character") { global.selected_character = 0; }
if !variable_global_exists("char2_unlocked") { global.char2_unlocked = false; }
if !variable_global_exists("current_level") { global.current_level = Room1; }
if !variable_global_exists("nivel_maximo_desbloqueado") { global.nivel_maximo_desbloqueado = 1; }
if !variable_global_exists("coins_collected") { global.coins_collected = ""; }

// ==========================================

// 4. VINCULACIÓN DEL RESETEO TOTAL (SAVE + ANUNCIOS)

// ==========================================

var _forzar_reseteo_de_fabrica = true; // Dejar en true para  pruebas limpias



if (_forzar_reseteo_de_fabrica == true)

{

    if file_exists("save.sav") { 

        file_delete("save.sav"); 

    }

    

    global.coins = 0;

    global.selected_character = 0;

    global.char2_unlocked = false;

    global.current_level = Room1;

    global.nivel_maximo_desbloqueado = 1;

    global.coins_collected = "";

    

    // Reseteo limpio de AdMob sin saturar el procesador

    intersticial_cargado = false;

    AdMob_Interstitial_Load(); // Una sola petición 

}



// ==========================================

// 5. CARGA REAL DESDE EL ARCHIVO

// ==========================================

if (_forzar_reseteo_de_fabrica == false)

{

    if file_exists("save.sav")

    {

        var _buffer = buffer_load("save.sav");

        

        global.coins = buffer_read(_buffer, buffer_u32);

        global.selected_character = buffer_read(_buffer, buffer_u8);

        global.char2_unlocked = buffer_read(_buffer, buffer_bool);

        global.current_level = buffer_read(_buffer, buffer_u16);

        global.nivel_maximo_desbloqueado = buffer_read(_buffer, buffer_u8);

        global.coins_collected = buffer_read(_buffer, buffer_string);

        

        buffer_delete(_buffer);

    }

    

    AdMob_Interstitial_Load();

} 

