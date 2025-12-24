#macro DEBUG_CONFIG false
#macro Debug:DEBUG_CONFIG true

#macro ROOM_START rLevel01
#macro Debug:ROOM_START rLevel01

#macro VIEW view_camera[0]
#macro WIDTH camera_get_view_width(VIEW)
#macro HEIGHT camera_get_view_height(VIEW)

#macro WIDTH_HALF (WIDTH * 0.5)
#macro HEIGHT_HALF (HEIGHT * 0.5)

#macro DISP_WIDTH (WIDTH * 1.5)
#macro DISP_HEIGHT (HEIGHT * 1.5)

#macro SURF_WIDTH WIDTH * 3
#macro SURF_HEIGHT HEIGHT * 3

#macro DEBUG_TEXT_FONT fSus12
#macro DEBUG_TEXT_COLOR c_white
#macro DEBUG_TEXT_SEP 20

#macro DEBUG global.debug
#macro DEBUG_MODE global.debugMode
#macro DEBUG_OBJ_SPAWN_TEST oRock

#macro SAVE_DATA global.saveData
#macro PUBSUB_MANAGER global.pubsubManager

#macro FACING_LEFT -1
#macro FACING_RIGHT 1

#macro SECONDS * room_speed

#macro DEPTH_TOP -100
