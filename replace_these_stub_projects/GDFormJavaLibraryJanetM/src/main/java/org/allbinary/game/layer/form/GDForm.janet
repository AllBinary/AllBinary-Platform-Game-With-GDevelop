# Generated Code Do Not Modify
# package org.allbinary.game.layer.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../java/lang/Integer :as Integer)

# Java class GDForm
(var jproto nil)
(var jnew_0 nil)
(var jm_onEventRaw nil)
(var jm_submit nil)
(var jm_open nil)
(var jm_close nil)
(var jm_onMotionGestureEvent nil)
(var jm_onPressGameKeyEvent nil)
(var jm_onDownGameKeyEvent nil)
(var jm_onDownKeyEvent nil)
(var jm_onDownKey nil)
(var jm_onUpGameKeyEvent nil)
(var jm_onEvent nil)
(var jm_append nil)
(var jm_delete nil)
(var jm_deleteAll nil)
(var jm_get nil)
(var jm_getHeight nil)
(var jm_getWidth nil)
(var jm_insert nil)
(var jm_set nil)
(var jm_setItemStateListener nil)
(var jm_size nil)
(var jm_fireItemStateListener_1 nil)
(var jm_fireItemStateListener_0 nil)
(var jm_hideNotify nil)
(var jm_keyPressed nil)
(var jm_keyReleased nil)
(var jm_keyRepeated nil)
(var jm_keyPressedByDevice nil)
(var jm_keyReleasedByDevice nil)
(var jm_showNotify nil)
(var jm_traverse nil)
(var jm_getTopVisibleIndex nil)
(var jm_getBottomVisibleIndex nil)
(var jm_getHeightToItem nil)
(var jm_reset nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GDForm" :jname "org.allbinary.game.layer.form.GDForm"} jproto))
    this))
    
(set jm_onEventRaw (fn jm_onEventRaw [this _keyCode _deviceId _repeated]
    nil))
    
(set jm_submit (fn jm_submit [this]
    nil))
    
(set jm_open (fn jm_open [this]
    nil))
    
(set jm_close (fn jm_close [this]
    nil))
    
(set jm_onMotionGestureEvent (fn jm_onMotionGestureEvent [this _motionGestureEvent]
    nil))
    
(set jm_onPressGameKeyEvent (fn jm_onPressGameKeyEvent [this _gameKeyEvent]
    nil))
    
(set jm_onDownGameKeyEvent (fn jm_onDownGameKeyEvent [this _gameKeyEvent]
    nil))
    
(set jm_onDownKeyEvent (fn jm_onDownKeyEvent [this _keyInteger]
    nil))
    
(set jm_onDownKey (fn jm_onDownKey [this _keyInteger]
    nil))
    
(set jm_onUpGameKeyEvent (fn jm_onUpGameKeyEvent [this _gameKeyEvent]
    nil))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
    nil))
    
(set jm_append (fn jm_append [this _gameLayerAsItem]
        (JR/i32 (- 1))))
    
(set jm_delete (fn jm_delete [this _itemNum]
    nil))
    
(set jm_deleteAll (fn jm_deleteAll [this]
    nil))
    
(set jm_get (fn jm_get [this _itemNum]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getHeight (fn jm_getHeight [this]
        (JR/i32 (- 1))))
    
(set jm_getWidth (fn jm_getWidth [this]
        (JR/i32 (- 1))))
    
(set jm_insert (fn jm_insert [this _itemNum _gameLayerAsItem]
    nil))
    
(set jm_set (fn jm_set [this _itemNum _gameLayerAsItem]
    nil))
    
(set jm_setItemStateListener (fn jm_setItemStateListener [this _iListener]
    nil))
    
(set jm_size (fn jm_size [this]
        0))
    
(set jm_fireItemStateListener_1 (fn jm_fireItemStateListener_1 [this _gameLayerAsItem]
    nil))
    
(set jm_fireItemStateListener_0 (fn jm_fireItemStateListener_0 [this]
    nil))
    
(set jm_hideNotify (fn jm_hideNotify [this]
    nil))
    
(set jm_keyPressed (fn jm_keyPressed [this _keyCode]
    nil))
    
(set jm_keyReleased (fn jm_keyReleased [this _keyCode]
    nil))
    
(set jm_keyRepeated (fn jm_keyRepeated [this _keyCode]
    nil))
    
(set jm_keyPressedByDevice (fn jm_keyPressedByDevice [this _keyCode _deviceId]
    nil))
    
(set jm_keyReleasedByDevice (fn jm_keyReleasedByDevice [this _keyCode _deviceId]
    nil))
    
(set jm_showNotify (fn jm_showNotify [this]
    nil))
    
(set jm_traverse (fn jm_traverse [this _keyCode _top _bottom]
        (JR/i32 (- 1))))
    
(set jm_getTopVisibleIndex (fn jm_getTopVisibleIndex [this _top]
        (JR/i32 (- 1))))
    
(set jm_getBottomVisibleIndex (fn jm_getBottomVisibleIndex [this _bottom]
        (JR/i32 (- 1))))
    
(set jm_getHeightToItem (fn jm_getHeightToItem [this _itemIndex]
        (JR/i32 (- 1))))
    
(set jm_reset (fn jm_reset [this]
    nil))

(set jproto @{:java-type "GDForm" :java-interfaces ["RawKeyEventListener" "DownKeyEventListenerInterface" ] :jm_onEventRaw jm_onEventRaw :jm_onEventRaw_3 jm_onEventRaw :jm_submit jm_submit :jm_submit_0 jm_submit :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close :jm_onMotionGestureEvent jm_onMotionGestureEvent :types_jm_onMotionGestureEvent_1 ["Any" "MotionGestureEvent" ]  :jm_onMotionGestureEvent_1 jm_onMotionGestureEvent :jm_onPressGameKeyEvent jm_onPressGameKeyEvent :types_jm_onPressGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onPressGameKeyEvent_1 jm_onPressGameKeyEvent :jm_onDownGameKeyEvent jm_onDownGameKeyEvent :types_jm_onDownGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onDownGameKeyEvent_1 jm_onDownGameKeyEvent :jm_onDownKeyEvent jm_onDownKeyEvent :types_jm_onDownKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onDownKeyEvent_1 jm_onDownKeyEvent :jm_onDownKey jm_onDownKey :types_jm_onDownKey_1 ["Any" "Integer" ]  :jm_onDownKey_1 jm_onDownKey :jm_onUpGameKeyEvent jm_onUpGameKeyEvent :types_jm_onUpGameKeyEvent_1 ["Any" "GameKeyEvent" ]  :jm_onUpGameKeyEvent_1 jm_onUpGameKeyEvent :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_append jm_append :types_jm_append_1 ["Any" "GDGameLayer" ]  :jm_append_1 jm_append :jm_delete jm_delete :jm_delete_1 jm_delete :jm_deleteAll jm_deleteAll :jm_deleteAll_0 jm_deleteAll :jm_get jm_get :jm_get_1 jm_get :jm_getHeight jm_getHeight :jm_getHeight_0 jm_getHeight :jm_getWidth jm_getWidth :jm_getWidth_0 jm_getWidth :jm_insert jm_insert :types_jm_insert_2 ["Any" "INT" "GDGameLayer" ]  :jm_insert_2 jm_insert :jm_set jm_set :types_jm_set_2 ["Any" "INT" "GDGameLayer" ]  :jm_set_2 jm_set :jm_setItemStateListener jm_setItemStateListener :types_jm_setItemStateListener_1 ["Any" "GDGameLayerItemStateListener" ]  :jm_setItemStateListener_1 jm_setItemStateListener :jm_size jm_size :jm_size_0 jm_size :jm_fireItemStateListener_1 jm_fireItemStateListener_1 :types_jm_fireItemStateListener_1 ["Any" "GDGameLayer" ]  :jm_fireItemStateListener_0 jm_fireItemStateListener_0 :jm_hideNotify jm_hideNotify :jm_hideNotify_0 jm_hideNotify :jm_keyPressed jm_keyPressed :jm_keyPressed_1 jm_keyPressed :jm_keyReleased jm_keyReleased :jm_keyReleased_1 jm_keyReleased :jm_keyRepeated jm_keyRepeated :jm_keyRepeated_1 jm_keyRepeated :jm_keyPressedByDevice jm_keyPressedByDevice :jm_keyPressedByDevice_2 jm_keyPressedByDevice :jm_keyReleasedByDevice jm_keyReleasedByDevice :jm_keyReleasedByDevice_2 jm_keyReleasedByDevice :jm_showNotify jm_showNotify :jm_showNotify_0 jm_showNotify :jm_traverse jm_traverse :jm_traverse_3 jm_traverse :jm_getTopVisibleIndex jm_getTopVisibleIndex :jm_getTopVisibleIndex_1 jm_getTopVisibleIndex :jm_getBottomVisibleIndex jm_getBottomVisibleIndex :jm_getBottomVisibleIndex_1 jm_getBottomVisibleIndex :jm_getHeightToItem jm_getHeightToItem :jm_getHeightToItem_1 jm_getHeightToItem :jm_reset jm_reset :jm_reset_0 jm_reset})


