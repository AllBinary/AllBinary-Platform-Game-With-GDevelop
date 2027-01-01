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
;; package org.allbinary.input.motion.gesture.observer

(ns GDGameMotionGestureListener)

(JR/register 'GDGameMotionGestureListener nil '[MotionGestureEventListener])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
  (JR/fdefault this :commonStrings nil)
  (JR/fdefault this :rectangleCollisionUtil nil)
  (JR/fdefault this :gameLayerDraggedList nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
    (JR/fset this :commonStrings (JR/scall 'CommonStrings :jm_getInstance_0))
    (JR/fset this :rectangleCollisionUtil (JR/scall 'RectangleCollisionUtil :jm_getInstance_0))
    (JR/fset this :gameLayerDraggedList (BasicArrayListD/jnew_0))
  this)

    
(defn jinit_0 [this]
  (let []
    nil (jinitfields this)
        (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR)))
  this)

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameMotionGestureListener)] (jinit_0 o) o))

    
(defn jm_onEvent_1 [this p_eventObject]
  (let [ l_eventObject p_eventObject]
        (JR/scall 'ForcedLogUtil :jm_log_2 (JR/fget (JR/fget this :commonStrings) :NOT_IMPLEMENTED) this)))
(JR/signature 'GDGameMotionGestureListener :jm_onEvent_1 "Lorg/allbinary/logic/util/event/AllBinaryEventObject;" 'jm_onEvent_1)

    
(defn jm_onUpMotionGestureEvent_1 [this p_ev]
  (let [ l_ev p_ev]
        (JR/invoke this :jm_onMotionGestureEvent_1 l_ev)))
(JR/signature 'GDGameMotionGestureListener :jm_onUpMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onUpMotionGestureEvent_1)

    
(defn jm_onDownMotionGestureEvent_1 [this p_ev]
  (let [ l_ev p_ev]
        (JR/invoke this :jm_onMotionGestureEvent_1 l_ev)))
(JR/signature 'GDGameMotionGestureListener :jm_onDownMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onDownMotionGestureEvent_1)

    
(defn jm_onLeftMotionGestureEvent_1 [this p_ev]
  (let [ l_ev p_ev]
        (JR/invoke this :jm_onMotionGestureEvent_1 l_ev)))
(JR/signature 'GDGameMotionGestureListener :jm_onLeftMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onLeftMotionGestureEvent_1)

    
(defn jm_onRightMotionGestureEvent_1 [this p_ev]
  (let [ l_ev p_ev]
        (JR/invoke this :jm_onMotionGestureEvent_1 l_ev)))
(JR/signature 'GDGameMotionGestureListener :jm_onRightMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onRightMotionGestureEvent_1)

    
(defn jm_onDiagonalDownRightMotionGestureEvent_1 [this p_ev]
  (let [ l_ev p_ev]
        (JR/invoke this :jm_onMotionGestureEvent_1 l_ev)))
(JR/signature 'GDGameMotionGestureListener :jm_onDiagonalDownRightMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onDiagonalDownRightMotionGestureEvent_1)

    
(defn jm_onDiagonalDownLeftMotionGestureEvent_1 [this p_ev]
  (let [ l_ev p_ev]
        (JR/invoke this :jm_onMotionGestureEvent_1 l_ev)))
(JR/signature 'GDGameMotionGestureListener :jm_onDiagonalDownLeftMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onDiagonalDownLeftMotionGestureEvent_1)

    
(defn jm_onDiagonalUpRightMotionGestureEvent_1 [this p_ev]
  (let [ l_ev p_ev]
        (JR/invoke this :jm_onMotionGestureEvent_1 l_ev)))
(JR/signature 'GDGameMotionGestureListener :jm_onDiagonalUpRightMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onDiagonalUpRightMotionGestureEvent_1)

    
(defn jm_onDiagonalUpLeftMotionGestureEvent_1 [this p_ev]
  (let [ l_ev p_ev]
        (JR/invoke this :jm_onMotionGestureEvent_1 l_ev)))
(JR/signature 'GDGameMotionGestureListener :jm_onDiagonalUpLeftMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onDiagonalUpLeftMotionGestureEvent_1)

    
(defn jm_onScrolledMotionGestureEvent_1 [this p_motionGestureEvent]
  (let [ l_motionGestureEvent p_motionGestureEvent]
        nil))
(JR/signature 'GDGameMotionGestureListener :jm_onScrolledMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onScrolledMotionGestureEvent_1)

    
(defn jm_onPressedMotionGestureEvent_1 [this p_ev]
  (let [ l_ev p_ev l_abToGBUtil (volatile! nil) l_allBinaryGameLayerManager (volatile! nil) l_point (volatile! nil) l_size (volatile! nil) l_draggableGameLayer (volatile! nil) l_index (volatile! nil)]
        (vreset! l_abToGBUtil (JR/scall 'ABToGBUtil :jm_getInstance_0))
        (vreset! l_allBinaryGameLayerManager (JR/fget @l_abToGBUtil :allBinaryGameLayerManager))
        (vreset! l_point (JR/invoke l_ev :jm_getCurrentPoint_0))
        (vreset! l_size (JR/invoke @l_allBinaryGameLayerManager :jm_getSize_0))
        (vreset! l_draggableGameLayer nil)
        (do (vreset! l_index 0)
            (JR/jfor false true (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (if (not (JR/instance-of (JR/invoke @l_allBinaryGameLayerManager :jm_getLayerAt_1 @l_index) 'CollidableDestroyableDamageableLayer))
                (do
                (JR/jcontinue)))
            (vreset! l_draggableGameLayer (JR/invoke @l_allBinaryGameLayerManager :jm_getLayerAt_1 @l_index))
            (if (== (JR/invoke (JR/fget this :gameLayerDraggedList) :jm_size_0) 0)
                (do
                (if (JR/fget @l_draggableGameLayer :isDraggable)
                    (do
                    (if (JR/invoke (JR/fget this :rectangleCollisionUtil) :jm_isInside_6 (JR/invoke @l_draggableGameLayer :jm_getXP_0) (JR/invoke @l_draggableGameLayer :jm_getYP_0) (JR/invoke @l_draggableGameLayer :jm_getX2_0) (JR/invoke @l_draggableGameLayer :jm_getY2_0) (JR/invoke @l_point :jm_getX_0) (JR/invoke @l_point :jm_getY_0))
                        (do
                        (JR/fset @l_draggableGameLayer :isDropped false)
                        (JR/fset @l_draggableGameLayer :isDragged true)
                        (JR/invoke (JR/fget this :gameLayerDraggedList) :jm_add_1 @l_draggableGameLayer)))))))))))
(JR/signature 'GDGameMotionGestureListener :jm_onPressedMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onPressedMotionGestureEvent_1)

    
(defn jm_released_1 [this p_ev]
  (let [ l_ev p_ev l_size (volatile! nil) l_draggableGameLayer (volatile! nil) l_index (volatile! nil) l_stringBuffer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_size (JR/invoke (JR/fget this :gameLayerDraggedList) :jm_size_0))
            (vreset! l_draggableGameLayer nil)
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (vreset! l_draggableGameLayer (JR/invoke (JR/fget this :gameLayerDraggedList) :jm_get_1 @l_index))
                (JR/fset @l_draggableGameLayer :isDragged false)
                (JR/fset @l_draggableGameLayer :isDropped true)))
            (JR/invoke (JR/fget this :gameLayerDraggedList) :jm_clear_0))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (vreset! l_stringBuffer (StringMaker/jnew_0))
            (JR/invoke @l_stringBuffer :jm_append_1 (JR/fget (JR/fget this :commonStrings) :EXCEPTION_LABEL))
            (JR/invoke @l_stringBuffer :jm_append_1 (JR/invoke (JR/scall 'StringUtil :jm_getInstance_0) :jm_toString_1 (JR/invoke l_ev :jm_getMotionGesture_0)))
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of @l_stringBuffer) this "release" @l_e)) :else (throw jt)))))))
(JR/signature 'GDGameMotionGestureListener :jm_released_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_released_1)

    
(defn jm_onMotionGestureEvent_1 [this p_ev]
  (let [ l_ev p_ev l_motionGestureInput (volatile! nil) l_stringBuffer (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_motionGestureInput (JR/invoke l_ev :jm_getMotionGesture_0))
            (if (JR/eq @l_motionGestureInput (JR/fget (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0) :PRESSED))
                (do
                (JR/invoke this :jm_onPressedMotionGestureEvent_1 l_ev))
                (if (JR/eq @l_motionGestureInput (JR/fget (JR/scall 'TouchMotionGestureFactory :jm_getInstance_0) :RELEASED))
                (do
                (JR/invoke this :jm_released_1 l_ev)))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (vreset! l_stringBuffer (StringMaker/jnew_0))
            (JR/invoke @l_stringBuffer :jm_append_1 (JR/fget (JR/fget this :commonStrings) :EXCEPTION_LABEL))
            (JR/invoke @l_stringBuffer :jm_append_1 (JR/invoke (JR/scall 'StringUtil :jm_getInstance_0) :jm_toString_1 (JR/invoke l_ev :jm_getMotionGesture_0)))
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/to-string-of @l_stringBuffer) this "onMotionGestureEvent" @l_e)) :else (throw jt)))))))
(JR/signature 'GDGameMotionGestureListener :jm_onMotionGestureEvent_1 "Lorg/allbinary/input/motion/gesture/observer/MotionGestureEvent;" 'jm_onMotionGestureEvent_1)



