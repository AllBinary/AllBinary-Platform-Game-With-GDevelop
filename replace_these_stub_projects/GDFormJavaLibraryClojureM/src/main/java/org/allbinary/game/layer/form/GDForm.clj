;; Generated Code Do Not Modify
;; package org.allbinary.game.layer.form

(ns GDForm)

(JR/register 'GDForm nil '[RawKeyEventListener DownKeyEventListenerInterface])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        nil)
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDForm)] (jinit_0 o) o))

    
(defn jm_onEventRaw_3 [this p_keyCode p_deviceId p_repeated]
  (let [ l_keyCode p_keyCode l_deviceId p_deviceId l_repeated p_repeated]
        nil))
(JR/signature 'GDForm :jm_onEventRaw_3 "IIZ" 'jm_onEventRaw_3)

    
(defn jm_submit_0 [this]
  (let []
        nil))

    
(defn jm_open_0 [this]
  (let []
        nil))

    
(defn jm_close_0 [this]
  (let []
        nil))

    
(defn jm_onMotionGestureEvent_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent]
        nil))
(JR/signature 'GDForm :jm_onMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onMotionGestureEvent_1)

    
(defn jm_onPressGameKeyEvent_1 [this p_gameKeyEvent]
  (let [ l_gameKeyEvent p_gameKeyEvent]
        nil))
(JR/signature 'GDForm :jm_onPressGameKeyEvent_1 "Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_onPressGameKeyEvent_1)

    
(defn jm_onDownGameKeyEvent_1 [this p_gameKeyEvent]
  (let [ l_gameKeyEvent p_gameKeyEvent]
        nil))
(JR/signature 'GDForm :jm_onDownGameKeyEvent_1 "Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_onDownGameKeyEvent_1)

    
(defn jm_onDownKeyEvent_1 [this p_keyInteger]
  (let [ l_keyInteger p_keyInteger]
        nil))
(JR/signature 'GDForm :jm_onDownKeyEvent_1 "Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_onDownKeyEvent_1)

    
(defn jm_onDownKey_1 [this p_keyInteger]
  (let [ l_keyInteger p_keyInteger]
        nil))
(JR/signature 'GDForm :jm_onDownKey_1 "Ljava/lang/Integer;" 'jm_onDownKey_1)

    
(defn jm_onUpGameKeyEvent_1 [this p_gameKeyEvent]
  (let [ l_gameKeyEvent p_gameKeyEvent]
        nil))
(JR/signature 'GDForm :jm_onUpGameKeyEvent_1 "Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_onUpGameKeyEvent_1)

    
(defn jm_onEvent_1 [this p_eventObject]
  (let [ l_eventObject p_eventObject]
        nil))
(JR/signature 'GDForm :jm_onEvent_1 "Lorg/allbinary/logic/util/event/AllBinaryEventObject;" 'jm_onEvent_1)

    
(defn jm_append_1 [this p_gameLayerAsItem]
  (let [ l_gameLayerAsItem p_gameLayerAsItem]
        (unchecked-int (unchecked-negate (JR/c2i 1)))))
(JR/signature 'GDForm :jm_append_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_append_1)

    
(defn jm_delete_1 [this p_itemNum]
  (let [ l_itemNum p_itemNum]
        nil))
(JR/signature 'GDForm :jm_delete_1 "I" 'jm_delete_1)

    
(defn jm_deleteAll_0 [this]
  (let []
        nil))

    
(defn jm_get_1 [this p_itemNum]
  (let [ l_itemNum p_itemNum]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'GDForm :jm_get_1 "I" 'jm_get_1)

    
(defn jm_getHeight_0 [this]
  (let []
        (unchecked-int (unchecked-negate (JR/c2i 1)))))

    
(defn jm_getWidth_0 [this]
  (let []
        (unchecked-int (unchecked-negate (JR/c2i 1)))))

    
(defn jm_insert_2 [this p_itemNum p_gameLayerAsItem]
  (let [ l_itemNum p_itemNum l_gameLayerAsItem p_gameLayerAsItem]
        nil))
(JR/signature 'GDForm :jm_insert_2 "ILorg/allbinary/game/layer/GDGameLayer;" 'jm_insert_2)

    
(defn jm_set_2 [this p_itemNum p_gameLayerAsItem]
  (let [ l_itemNum p_itemNum l_gameLayerAsItem p_gameLayerAsItem]
        nil))
(JR/signature 'GDForm :jm_set_2 "ILorg/allbinary/game/layer/GDGameLayer;" 'jm_set_2)

    
(defn jm_setItemStateListener_1 [this p_iListener]
  (let [ l_iListener p_iListener]
        nil))
(JR/signature 'GDForm :jm_setItemStateListener_1 "Lorg/allbinary/game/layer/form/GDGameLayerItemStateListener;" 'jm_setItemStateListener_1)

    
(defn jm_size_0 [this]
  (let []
        0))

    
(defn jm_fireItemStateListener_1 [this p_gameLayerAsItem]
  (let [ l_gameLayerAsItem p_gameLayerAsItem]
        nil))
(JR/signature 'GDForm :jm_fireItemStateListener_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_fireItemStateListener_1)

    
(defn jm_fireItemStateListener_0 [this]
  (let []
        nil))

    
(defn jm_hideNotify_0 [this]
  (let []
        nil))

    
(defn jm_keyPressed_1 [this p_keyCode]
  (let [ l_keyCode p_keyCode]
        nil))
(JR/signature 'GDForm :jm_keyPressed_1 "I" 'jm_keyPressed_1)

    
(defn jm_keyReleased_1 [this p_keyCode]
  (let [ l_keyCode p_keyCode]
        nil))
(JR/signature 'GDForm :jm_keyReleased_1 "I" 'jm_keyReleased_1)

    
(defn jm_keyRepeated_1 [this p_keyCode]
  (let [ l_keyCode p_keyCode]
        nil))
(JR/signature 'GDForm :jm_keyRepeated_1 "I" 'jm_keyRepeated_1)

    
(defn jm_keyPressedByDevice_2 [this p_keyCode p_deviceId]
  (let [ l_keyCode p_keyCode l_deviceId p_deviceId]
        nil))
(JR/signature 'GDForm :jm_keyPressedByDevice_2 "II" 'jm_keyPressedByDevice_2)

    
(defn jm_keyReleasedByDevice_2 [this p_keyCode p_deviceId]
  (let [ l_keyCode p_keyCode l_deviceId p_deviceId]
        nil))
(JR/signature 'GDForm :jm_keyReleasedByDevice_2 "II" 'jm_keyReleasedByDevice_2)

    
(defn jm_showNotify_0 [this]
  (let []
        nil))

    
(defn jm_traverse_3 [this p_keyCode p_top p_bottom]
  (let [ l_keyCode p_keyCode l_top p_top l_bottom p_bottom]
        (unchecked-int (unchecked-negate (JR/c2i 1)))))
(JR/signature 'GDForm :jm_traverse_3 "III" 'jm_traverse_3)

    
(defn jm_getTopVisibleIndex_1 [this p_top]
  (let [ l_top p_top]
        (unchecked-int (unchecked-negate (JR/c2i 1)))))
(JR/signature 'GDForm :jm_getTopVisibleIndex_1 "I" 'jm_getTopVisibleIndex_1)

    
(defn jm_getBottomVisibleIndex_1 [this p_bottom]
  (let [ l_bottom p_bottom]
        (unchecked-int (unchecked-negate (JR/c2i 1)))))
(JR/signature 'GDForm :jm_getBottomVisibleIndex_1 "I" 'jm_getBottomVisibleIndex_1)

    
(defn jm_getHeightToItem_1 [this p_itemIndex]
  (let [ l_itemIndex p_itemIndex]
        (unchecked-int (unchecked-negate (JR/c2i 1)))))
(JR/signature 'GDForm :jm_getHeightToItem_1 "I" 'jm_getHeightToItem_1)

    
(defn jm_reset_0 [this]
  (let []
        nil))



