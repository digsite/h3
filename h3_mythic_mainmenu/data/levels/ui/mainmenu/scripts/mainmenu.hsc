;*
mainmenu.hsc
copyright (c) microsoft corporation, 2007. all rights reserved.
saturday february 10, 2007 3:30pm stefan s.

sleep in sweat, the mirror's cold. seen my face, it's growing old.
*;

;---------- variables

;* ui location
	0 == main menu
	1 == campaign lobby
	2 == matchmaking lobby
	3 == custom games lobby
	4 == editor lobby
	5 == theater lobby
*;
(global short ui_location -1)
(global real mainmenu_offset 0)

;---------- local scripts

; sleep - use this everywhere you would normally call sleep in this script file
; based on dmiller's clock script, sleep works just
; like sleep, but is interrupted on a change in ui_location
; call w/ # of ticks to count-down
(global long wait_ticks 0)
(global short ui_location_clock_start -1)

;*
(script static void sleep (long timer_ticks)
    (print "sleep ui script")
    (set ui_location_clock_start ui_location)
    (set wait_ticks 0)
    (sleep_until 
        (begin
            (set wait_ticks (+ wait_ticks 1.0))
            (if (!= ui_location ui_location_clock_start) 
                (set wait_ticks timer_ticks))
            (>= wait_ticks timer_ticks)
        ) 
    1)
)
*;

(script static void (set_ui_location (short location))
	(set ui_location location)
	; we now need to sleep 1 tick to allow sleep_ui to detect the location change so that its timer will be interrupted
	(sleep 1)
)

(script static void kill_camera_scripts
    (print "kill camera scripts")
    (kill_active_scripts)
    (if (!= ui_location 0) 
        (sleep_forever mainmenu_cam))
    (if (!= ui_location 1) 
        (sleep_forever campaign_cam))
    (if (!= ui_location 2) 
        (sleep_forever matchmaking_cam))
    (if (!= ui_location 3) 
        (sleep_forever custom_cam))
    (if (!= ui_location 4) 
        (sleep_forever editor_cam))
    (if (!= ui_location 5) 
        (sleep_forever theater_cam))
)

(script startup mainmenu
    (print "mainmenu statup script")
    (wake appearance_characters)
    (campaign_characters)
    (fade_out 0.0 0.0 0.0 0)
    (set ui_location -1)
    (sleep 8)
    (texture_camera_set_aspect_ratio 0.676)
    (fade_in 0.0 0.0 0.0 22)
    (camera_control true)
)

(script dormant appearance_characters
    (print "appearance characters [static script]")
    (pvs_set_object "chief")
    (pvs_set_object "elite")
    (sleep 1)
    (objects_attach "chief" "right_hand" "appearance_ar" "")
    (objects_attach "elite" "right_hand_elite" "apperance_pr" "")
    (sleep 1)
    (custom_animation_loop "chief" "objects\characters\masterchief\masterchief" "ui:rifle:idle:var1" false)
    (custom_animation_loop "elite" "objects\characters\elite\elite" "combat:pistol:idle:var0" false)
    (texture_camera_enable_dynamic_lights true)
)

(script static void campaign_characters
    (print "campaign characters [static script]")
    (object_create_containing "campaign_")
    (sleep 1)
    (pvs_set_object mainmenu_chief)
    (sleep 1)
    (objects_attach mainmenu_chief "right_hand" "campaign_ar" "")
    (sleep 1)
    (custom_animation_loop mainmenu_chief "objects\characters\masterchief\masterchief" "ui:rifle:idle:var2" false)
    (texture_camera_enable_dynamic_lights true)
)

(script static void custom_characters
    (print "campaign characters [static script]")
    (object_create_containing "custom_")
    (sleep 1)
    (pvs_set_object "custom_chief_01")
    (pvs_set_object "custom_elite_01")
    (sleep 1)
    (objects_attach "custom_chief_01" "right_hand" "custom_ar_01" "")
    (objects_attach "custom_elite_01" "right_hand_elite" "custom_pr_01" "")
    (objects_attach "custom_elite_01" "left_hand_elite" "custom_pr_02" "")
    (sleep 1)
    (custom_animation_loop "custom_chief_01" "objects\characters\masterchief\masterchief" "ui:rifle:idle:var3" false)
    (custom_animation_loop "custom_elite_01" "objects\characters\elite\elite" "ui:dual:idle:var1" false)
    (texture_camera_enable_dynamic_lights true)
)

(script static void mainmenu_cam
    (print "mainmenu camera")
    (sleep 10)
    (set_ui_location 0)
    (kill_camera_scripts)
    (object_destroy_containing "editor_")
    (object_destroy_containing "custom_")
    (render_depth_of_field_enable true)
    (render_depth_of_field 1.0 2.0 5.0 10.0)
    (camera_set "flythrough_0" 0)
    (sleep 190)
    (camera_set "flythrough_1" 500)
    (sleep 250)
    (camera_set "flythrough_2" 500)
    (sleep 250)
    (camera_set "flythrough_3" 500)
    (sleep 250)
    (camera_set "flythrough_4" 500)
    (sleep 250)
    (camera_set "flythrough_0" 600)
    (sleep 600)
)

(script static void campaign_cam
    (print "campaign camera")
    (sleep 10)
    (set_ui_location 1)
    (kill_camera_scripts)
    (object_destroy_containing "custom_")
    (object_destroy_containing "editor_")
    (campaign_characters)
    (render_depth_of_field_enable false)
    (camera_set "campaign_in" 0)
    (sleep 0)
    (camera_set "campaign" 11)
    (sleep 30)
    (camera_set "campaign_path_02" 700)
    (sleep 250)
    (camera_set "campaign_path_03" 700)
    (sleep 250)
    (camera_set "campaign_path_04" 700)
    (sleep 250)
    (camera_set "campaign" 700)
    (sleep 250)
    (sleep_forever)
)

(script static void matchmaking_cam
    (print "matchmaking camera")
    (sleep 10)
    (set_ui_location 2)
    (kill_camera_scripts)
    (object_destroy_containing "custom_")
    (object_destroy_containing "editor_")
    (render_depth_of_field_enable false)
    (camera_set "matchmaking_in" 0)
    (sleep 0)
    (camera_set "matchmaking" 11)
    (sleep 30)
    (camera_set "mm_path_02" 700)
    (sleep 250)
    (camera_set "mm_path_03" 700)
    (sleep 250)
    (camera_set "mm_path_04" 700)
    (sleep 250)
    (camera_set "matchmaking" 700)
    (sleep 250)
    (sleep_forever)
)

(script static void custom_cam
    (print "custom camera")
    (sleep 10)
    (set_ui_location 3)
    (kill_camera_scripts)
    (object_create_containing "custom_")
    (object_destroy_containing "editor_")
    (custom_characters)
    (render_depth_of_field_enable true)
    (render_depth_of_field 1.0 2.0 5.0 10.0)
    (camera_set "custom_in" 0)
    (sleep 0)
    (camera_set "custom_games" 11)
    (sleep 30)
    (camera_set "custom_path_02" 700)
    (sleep 250)
    (camera_set "custom_path_03" 700)
    (sleep 250)
    (camera_set "custom_path_04" 700)
    (sleep 250)
    (camera_set "custom_games" 700)
    (sleep 250)
    (sleep_forever)
)

(script static void editor_characters
    (object_create_anew_containing "editor_")
    (sleep 1)
    (scenery_animation_start_loop "editor_monitor" "levels\ui\mainmenu\objects\monitor_cheap\monitor_cheap" "ui:idle:var1")
)

(script static void editor_cam
    (print "editor camera")
    (sleep 10)
    (set_ui_location 4)
    (kill_camera_scripts)
    (object_destroy_containing "custom_")
    (editor_characters)
    (render_depth_of_field_enable true)
    (render_depth_of_field 1.0 2.0 5.0 10.0)
    (camera_set "editor_in" 0)
    (sleep 0)
    (camera_set "editor" 11)
    (sleep 30)
    (camera_set "editor_path_02" 500)
    (sleep 250)
    (camera_set "editor_path_03" 700)
    (sleep 250)
    (camera_set "editor_path_04" 700)
    (sleep 250)
    (camera_set "editor" 700)
    (sleep 250)
    (sleep_forever)
)

(script static void theater_cam
    (print "theater camera")
    (sleep 10)
    (set_ui_location 5)
    (kill_camera_scripts)
    (object_destroy_containing "custom_")
    (object_destroy_containing "editor_")
    (render_depth_of_field_enable false)
    (camera_set "theater_in" 0)
    (sleep 0)
    (camera_set "theater" 11)
    (sleep 30)
    (camera_set "theater_path_02" 700)
    (sleep 250)
    (camera_set "theater_path_03" 700)
    (sleep 250)
    (camera_set "theater_path_04" 700)
    (sleep 250)
    (camera_set "theater" 700)
    (sleep 250)
    (sleep_forever)
)

