//Step
var step = .03; //Controla o aumento e redução da transpârencia da transição (quanto maior, mais rápido)

if (!roomChanged)
{
  alpha = min(alpha + step, 1); //Aumenta a transpârencia com o limite de 1
  
  if (alpha == 1) //Totalmente escuro
  {
    if (roomTarget != -1)
    {
      room_goto(roomTarget); //Muda a room
	  alarm[0] = 2;
    }
    roomChanged = true;
  }
}
else
{
  alpha = max(alpha - step, 0); //Diminui a transpârencia depois da room ser trocada
  if (alpha == 0)
  {
	  instance_destroy();
  }
}