cost = 5;
nearby = false;
distance = 1;
done = false;
image_speed = 0;
type = image_index;

if (type == ITEM.HEART)
{
	cost = 3;
}

desc[ITEM.HEART] = ["Heart", "Coração"];
desc2[ITEM.HEART] = ["+1 life", "+1 de vida"];
desc[ITEM.PLASMA_BULLET] = ["Plasma bullet", "Bala de plasma"];
desc2[ITEM.PLASMA_BULLET] = ["pins enemies\nto the ground", "Prende inimigos\nno chão"];
desc[ITEM.PURIFICATOR_RANGE] = ["Extensor", "Extensor"];
desc2[ITEM.PURIFICATOR_RANGE] = ["Increase the\npurificator's\nrange", "Aumenta o alcance\ndo purificador"];
