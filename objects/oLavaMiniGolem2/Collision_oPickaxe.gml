// "other" v Collision Eventu odkazuje na ten objekt, do kterého jsme narazili (krumpáč)
if (other.stav == "ATTACK") 
{
    global.points += 15;
    instance_destroy(); // Zničí nepřítele
}