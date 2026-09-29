/// @description Control de eventos AdMob (Original)
var _type = ds_map_find_value(async_load, "type");

if (_type == "AdMob_Interstitial_OnLoaded")
{
    intersticial_cargado = true; // ¡El anuncio está listo en memoria!
}
else if (_type == "AdMob_Interstitial_OnDismissed")
{
    // Este evento se detona cuando el jugador le da clic a la "X" para cerrar el anuncio
    intersticial_cargado = false;
    AdMob_Interstitial_Load(); // Se carga otro en segundo plano
    
    // Ejecutamos el viaje al siguiente nivel que quedó pausado
    room_goto_next();
}