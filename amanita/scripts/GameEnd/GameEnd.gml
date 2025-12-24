function GameEnd()
{
	PubsubUnsubscribeAll();
	
	part_system_destroy(global.partSys);
	ds_list_destroy(global.inventory);
	
	delete DEBUG;
	delete SAVE_DATA;
	delete PUBSUB_MANAGER;
	delete global.input;
}