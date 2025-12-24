#macro ROOM_START rMenu
#macro DEBUG false
#macro Debug:DEBUG true

//#macro WIDTH 320
//#macro HEIGHT 180
#macro WIDTH 320
#macro HEIGHT 180
#macro SURFACE_WIDTH (WIDTH)
#macro SURFACE_HEIGHT (HEIGHT)
#macro DISPLAY_WIDTH (WIDTH)
#macro DISPLAY_HEIGHT (HEIGHT)
#macro SAVE_DATA global.saveData
#macro PUBSUB_MANAGER global.pubsubManager

// Camera
#macro VIEW view_camera[0]
#macro CAM_WIDTH camera_get_view_width(VIEW)
#macro CAM_HEIGHT camera_get_view_height(VIEW)
