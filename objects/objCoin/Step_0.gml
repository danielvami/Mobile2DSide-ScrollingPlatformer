// =========================
// SI YA FUE RECOGIDA
// =========================

if variable_instance_exists(id, "coin_id")
{
    var _search = "|" + coin_id + "|";

    if string_pos(_search, global.coins_collected) > 0
    {
        instance_destroy();
    }
}


// =========================
// RECOGER MONEDA
// =========================

if (place_meeting(x, y, oCharacter) && !collected)
{
    global.coins++;

    global.coins_collected += "|" + coin_id + "|";

    scr_save_game();

    image_index = 0;

    collected = true;
}


// =========================
// ANIMACION
// =========================

if (collected)
{
    sprite_index = sprCoin;

    if (floor(image_index) >= image_number - 1)
    {
        instance_destroy();
    }
}