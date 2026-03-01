if (other.stav == "ATTACK" and zasazen == false) 
{
    hp -= 1;
    zasazen = true;      // Zamkneme další zásahy
    image_blend = c_red; // Zčervená
    alarm[0] = 20;       // Spustíme Alarm 0 (cca 0.3 sekundy)
}

if (hp <= 0) 
{
    global.points += 30;
    instance_destroy();
}