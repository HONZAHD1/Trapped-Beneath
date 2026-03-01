// --- 1. SPOLEČNÉ (Děje se vždycky) ---
if (global.casomira > 0) global.casomira -= 1;

// Zjišťování směru (jen když neútočíme, aby se krumpáč uprostřed švihu neotočil)
if (stav == "IDLE") {
    if (keyboard_check(vk_right)) side = "right";
    if (keyboard_check(vk_left))  side = "left";
}

// Pozice u hráče (vždycky)
y = global.y_player + 77;
if (side == "right") x = global.x_player + 77;
else                 x = global.x_player + 18;


// --- 2. STAVOVÁ LOGIKA ---

if (stav == "IDLE") 
{
    // Nastavení klidového spritu
    if (side == "right") sprite_index = sPickaxe_right;
    else                 sprite_index = sPickaxe_left;
    
    image_index = 0; // V klidu se nehýbe
    image_speed = 0;

    // Kontrola stisku mezerníku pro ÚTOK
    if (global.casomira == 0 and keyboard_check_pressed(vk_space)) 
    {
        stav = "ATTACK";
        image_index = 0;    // Začít útok od prvního snímku
        image_speed = 0.4;  // Rychlost švihu (3 snímky budou hezky vidět)
        global.casomira = 40;      // Jak rychle můžeš sekat znovu
    }
}

if (stav == "ATTACK") 
{
    // Nastavení útočného spritu
    if (side == "right") sprite_index = sPickaxe_attack_right;
    else                 sprite_index = sPickaxe_attack_left;

    // KONTROLA KONCE ANIMACE (aby se vrátil do IDLE)
    // Používáme -0.2, aby se stihl vykreslit i ten 3. snímek
    if (image_index >= image_number - 0.2) 
    {
        stav = "IDLE";
    }
}