var oldItemSelected = global.itemSelected;

global.itemSelected = instance_nearest(oPlayer.x, oPlayer.y, oItem);

if (oldItemSelected != global.itemSelected)
{
	itemYBuff = itemYBuffTarget;
	itemAlpha = 0;
}

if (global.itemSelected != noone)
{
	if (global.itemSelected.nearby && !nearby)
	{
		oSpeech.text = oSpeech.options[2][global.lang];
		oSpeech.currentText = "";
		oSpeech.currentTextChars = 0;
		nearby = true;
	}
}
