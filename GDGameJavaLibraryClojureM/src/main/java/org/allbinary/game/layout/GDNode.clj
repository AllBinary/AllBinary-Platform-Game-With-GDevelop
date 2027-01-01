;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;;   
;; Generated Code Do Not Modify
;; package org.allbinary.game.layout

(ns GDNode)

(JR/register 'GDNode nil '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :nodeStatsFactory nil)
  (JR/fdefault this :currentRunnable nil)
  (JR/fdefault this :matchedForElse false)
  (JR/fdefault this :name 0)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :nodeStatsFactory (JR/scall 'GDNodeStatsFactory :jm_getInstance_0))
    (JR/fset this :currentRunnable (JR/scall 'NullRunnable :jm_getInstance_0))
  this)

    
(defn jinit_1 [this p_name]
  (let [ l_name p_name]
    nil (jinitfields this)
        (JR/fset this :name l_name)
        (JR/invoke this :jm_init_0))
  this)

(defn jnew_1 [p_name ]
  (let [o (JR/alloc 'GDNode)] (jinit_1 o p_name) o))

    
(defn jm_init_0 [this]
  (let []
        nil))

    
(defn jm_reset_0 [this]
  (let []
        (JR/fset this :currentRunnable (JR/scall 'NullRunnable :jm_getInstance_0))))

    
(defn jm_process_0 [this]
  (let []
        true))

    
(defn jm_processExtensionParams_4 [this p_objecArray p_intArray p_longArray p_floatArray]
  (let [ l_objecArray p_objecArray l_intArray p_intArray l_longArray p_longArray l_floatArray p_floatArray]
        true))
(JR/signature 'GDNode :jm_processExtensionParams_4 "[Ljava/lang/Object;[I[J[F" 'jm_processExtensionParams_4)

    
(defn jm_processStats_0 [this]
  (let []
        (JR/invoke (JR/fget this :nodeStatsFactory) :jm_push_2 2 (JR/fget this :name))))

    
(defn jm_processStatsE_0 [this]
  (let []
        (JR/invoke (JR/fget this :nodeStatsFactory) :jm_push_2 3 (JR/fget this :name))))

    
(defn jm_processReleased_0 [this]
  (let []
        (JR/invoke this :jm_processReleasedStats_0)
        true))

    
(defn jm_processReleasedStats_0 [this]
  (let []
        (JR/invoke (JR/fget this :nodeStatsFactory) :jm_push_2 4 (JR/fget this :name))))

    
(defn jm_processGameKey_1 [this p_gameKeyEvent]
  (let [ l_gameKeyEvent p_gameKeyEvent]
        false))
(JR/signature 'GDNode :jm_processGameKey_1 "Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_processGameKey_1)

    
(defn jm_processReleased_1_oLorg_allbinary_game_input_event_GameKeyEvent_ [this p_gameKeyEvent]
  (let [ l_gameKeyEvent p_gameKeyEvent]
        false))
(JR/signature 'GDNode :jm_processReleased_1 "Lorg/allbinary/game/input/event/GameKeyEvent;" 'jm_processReleased_1_oLorg_allbinary_game_input_event_GameKeyEvent_)

(declare jm_processReleased_1_oLorg_allbinary_game_input_event_GameKeyEvent_ jm_processReleased_1_oLjava_lang_Integer_)
(defn jm_processReleased_1 [& jargs]
  (JR/overload "jm_processReleased_1" [["Lorg/allbinary/game/input/event/GameKeyEvent;" jm_processReleased_1_oLorg_allbinary_game_input_event_GameKeyEvent_]["Ljava/lang/Integer;" jm_processReleased_1_oLjava_lang_Integer_]] (rest jargs) jargs))

    
(defn jm_processKeyAsInteger_1 [this p_keyAsInteger]
  (let [ l_keyAsInteger p_keyAsInteger]
        false))
(JR/signature 'GDNode :jm_processKeyAsInteger_1 "Ljava/lang/Integer;" 'jm_processKeyAsInteger_1)

    
(defn jm_processReleased_1_oLjava_lang_Integer_ [this p_keyAsInteger]
  (let [ l_keyAsInteger p_keyAsInteger]
        false))
(JR/signature 'GDNode :jm_processReleased_1 "Ljava/lang/Integer;" 'jm_processReleased_1_oLjava_lang_Integer_)

    
(defn jm_processMotion_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
        false))
(JR/signature 'GDNode :jm_processMotion_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotion_2)

    
(defn jm_processScrolling_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
        false))
(JR/signature 'GDNode :jm_processScrolling_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processScrolling_2)

    
(defn jm_processMotionStats_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent]
        (JR/invoke (JR/fget this :nodeStatsFactory) :jm_push_2 5 (JR/fget this :name))))
(JR/signature 'GDNode :jm_processMotionStats_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_processMotionStats_1)

    
(defn jm_processIndex_1 [this p_index]
  (let [ l_index p_index]
        false))
(JR/signature 'GDNode :jm_processIndex_1 "I" 'jm_processIndex_1)

    
(defn jm_processIndexStats_1 [this p_index]
  (let [ l_index p_index]
        (JR/invoke (JR/fget this :nodeStatsFactory) :jm_push_2 6 (JR/fget this :name))))
(JR/signature 'GDNode :jm_processIndexStats_1 "I" 'jm_processIndexStats_1)

    
(defn jm_processEnd_0 [this]
  (let []
        nil))

    
(defn jm_processIndexEnd_2 [this p_index p_createIndex]
  (let [ l_index p_index l_createIndex p_createIndex]
        nil))
(JR/signature 'GDNode :jm_processIndexEnd_2 "II" 'jm_processIndexEnd_2)

    
(defn jm_processEndStats_0 [this]
  (let []
        (JR/invoke (JR/fget this :nodeStatsFactory) :jm_push_2 7 (JR/fget this :name))))

    
(defn jm_processCreate_0 [this]
  (let []
        (if true
            (do
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
        true))

    
(defn jm_processCreateWithGDObject_1 [this p_gdObject]
  (let [ l_gdObject p_gdObject]
        (if true
            (do
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
        true))
(JR/signature 'GDNode :jm_processCreateWithGDObject_1 "Lorg/allbinary/game/layout/GDObject;" 'jm_processCreateWithGDObject_1)

    
(defn jm_processCreateByName_3 [this p_gdObject p_createString p_createIndex]
  (let [ l_gdObject p_gdObject l_createString p_createString l_createIndex p_createIndex]
        (if true
            (do
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
        true))
(JR/signature 'GDNode :jm_processCreateByName_3 "Lorg/allbinary/game/layout/GDObject;Ljava/lang/String;I" 'jm_processCreateByName_3)

    
(defn jm_processCreateGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
        (if true
            (do
            (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
        true))
(JR/signature 'GDNode :jm_processCreateGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processCreateGD_1)

    
(defn jm_processCreateStats_1 [this p_gdObject]
  (let [ l_gdObject p_gdObject]
        (JR/invoke (JR/fget this :nodeStatsFactory) :jm_push_2 10 (JR/fget this :name))))
(JR/signature 'GDNode :jm_processCreateStats_1 "Lorg/allbinary/game/layout/GDObject;" 'jm_processCreateStats_1)

    
(defn jm_processReleasedStats_1 [this p_gdObject]
  (let [ l_gdObject p_gdObject]
        (JR/invoke (JR/fget this :nodeStatsFactory) :jm_push_2 11 (JR/fget this :name))))
(JR/signature 'GDNode :jm_processReleasedStats_1 "Lorg/allbinary/game/layout/GDObject;" 'jm_processReleasedStats_1)

    
(defn jm_processGD_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
        (JR/invoke this :jm_processGDStats_1 l_gameLayerArray)
        false))
(JR/signature 'GDNode :jm_processGD_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGD_1)

    
(defn jm_processGDStats_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
        (JR/invoke (JR/fget this :nodeStatsFactory) :jm_push_2 14 (JR/fget this :name))))
(JR/signature 'GDNode :jm_processGDStats_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processGDStats_1)

    
(defn jm_processGDGameLayer_3 [this p_gameLayer p_x p_y]
  (let [ l_gameLayer p_gameLayer l_x p_x l_y p_y]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'GDNode :jm_processGDGameLayer_3 "Lorg/allbinary/game/layer/GDGameLayer;II" 'jm_processGDGameLayer_3)

    
(defn jm_processGDObject_3 [this p_gdObject p_x p_y]
  (let [ l_gdObject p_gdObject l_x p_x l_y p_y]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'GDNode :jm_processGDObject_3 "Lorg/allbinary/game/layout/GDObject;II" 'jm_processGDObject_3)

    
(defn jm_processSub_0 [this]
  (let []
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))

    
(defn jm_processMotionSub_2 [this p_motionGestureEvent p_lastMotionGestureInput]
  (let [ l_motionGestureEvent p_motionGestureEvent l_lastMotionGestureInput p_lastMotionGestureInput]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'GDNode :jm_processMotionSub_2 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;Lorg/allbinary/input/motion/gesture/MotionGestureInput;" 'jm_processMotionSub_2)

    
(defn jm_processArraySub_1 [this p_gameLayerArray]
  (let [ l_gameLayerArray p_gameLayerArray]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'GDNode :jm_processArraySub_1 "[Lorg/allbinary/game/layer/GDGameLayer;" 'jm_processArraySub_1)

    
(defn jm_processC_0 [this]
  (let []
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))

    
(defn jm_getReturnValue_0 [this]
  (let []
        (JR/fget (JR/scall 'NullUtil :jm_getInstance_0) :NULL_OBJECT)))

    
(defn jm_getName_0 [this]
  (let []
        (JR/fget this :name)))



