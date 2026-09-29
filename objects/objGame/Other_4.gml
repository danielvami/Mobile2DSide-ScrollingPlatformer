
/// @description


// Validamos que NO sea el menú principal ni la selección de personajes
if (room != Menu && room != characters && room != Pause && room != theEnd && room != levels) 
{
    view_enabled = true;
    view_set_visible(0, true);
    
    // El zoom (480x270)
    camera_set_view_size(view_camera[0], 480, 270);
    
    if (instance_exists(oCharacter)) 
    {
        camera_set_view_target(view_camera[0], oCharacter);
        
        // Reducir los bordes para que el personaje se pueda mover un poco libremente
        // antes de que la cámara decida seguirlo. 
        camera_set_view_border(view_camera[0], 150, 80);
        
        // ¡CAMBIO CLAVE!: En lugar de -1 (velocidad infinita), hay una velocidad máxima.
        // Al ponerle 4 píxeles por frame, la cámara se moverá de forma suave y fluida.
        camera_set_view_speed(view_camera[0], 4, 4);
    }
}