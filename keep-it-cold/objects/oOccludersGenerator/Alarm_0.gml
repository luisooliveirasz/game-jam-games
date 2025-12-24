if (instance_exists(oPlayer))
{
	if (!oPlayer.lost)
	{
		var chance = Chance();
		/*
		oCoconutTree
		oSodaMachine
		oSodaMachineRecolor
		oTrashCans
		oTubarinhoWarn
		oCoconutWaterStand
		*/

		/*
		oCoconutTree
		oTrashCans
		oTubarinhoWarn
		oSodaMachine
		oSodaMachineRecolor
		oCoconutWaterStand
		*/

		if (chance < 5) //10% - barraquinha de água de coco
		{
			var objChose = oCoconutWaterStand;
		}
		else if (chance < 12.5) //7.5% - máquina de refri com cor diferente
		{
			var objChose = oSodaMachineRecolor;
		}
		else if (chance < 20) //7.5% - máquina de refri
		{
			var objChose = oSodaMachine;
		}
		else if (chance < 35) //10$ - placa do tubarinho
		{
			var objChose = oTubarinhoWarn;
		}
		else if (chance < 60) //15% - lixeiras
		{
			var objChose = oTrashCans;
		}
		else if (chance < 100) //40% - coqueiros 
		{
			var objChose = oCoconutTree;
		}

		instance_create_layer(room_width + 96, 128, "Occluders", objChose);

		alarm[0] = room_speed * (random_range(2.5, 4));
	}
}