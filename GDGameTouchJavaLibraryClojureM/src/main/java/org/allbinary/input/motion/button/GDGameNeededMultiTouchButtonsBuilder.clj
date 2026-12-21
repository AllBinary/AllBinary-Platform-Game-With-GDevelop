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
;; package org.allbinary.input.motion.button

(ns GDGameNeededMultiTouchButtonsBuilder)

(JR/register 'GDGameNeededMultiTouchButtonsBuilder 'BaseTouchInput '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :logUtil nil)
    (JR/fset this :logUtil (JR/scall 'LogUtil :jm_getInstance_0))
  this)

(defn jinit_0 [this]
  (BaseTouchInput/jinit_0 this)
  (jinitfields this))

(defn jnew_0 []
  (let [o (JR/alloc 'GDGameNeededMultiTouchButtonsBuilder)] (jinit_0 o) o))

    
(defn jm_getList_0 [this]
  (let [ l_list (volatile! nil) l_touchButtonLocationHelper (volatile! nil) l_basicTouchButtonCellPositionFactory (volatile! nil) l_animationInterface (volatile! nil) l_hintAnimationInterface (volatile! nil) l_commonButtons (volatile! nil) l_basicTouchInputFactory (volatile! nil) l_UP (volatile! nil) l_DOWN (volatile! nil) l_LEFT (volatile! nil) l_RIGHT (volatile! nil) l_LEFT_STRAFE (volatile! nil) l_RIGHT_STRAFE (volatile! nil) l_WEAPON (volatile! nil) l_ZOOM_IN (volatile! nil) l_ZOOM_OUT (volatile! nil) l_SPECIAL3 (volatile! nil) l_SPECIAL4 (volatile! nil) l_e (volatile! nil)](JR/method
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_list (BasicArrayListD/jnew_0))
            (vreset! l_touchButtonLocationHelper (TouchButtonLocationHelper/jnew_0))
            (vreset! l_basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory/jnew_0))
            (vreset! l_animationInterface (JR/invoke (JR/scall 'NullAnimationFactory :jm_getFactoryInstance_0) :jm_getInstance_1 0))
            (vreset! l_hintAnimationInterface @l_animationInterface)
            (vreset! l_commonButtons (JR/scall 'CommonButtons :jm_getInstance_0))
            (vreset! l_basicTouchInputFactory (JR/scall 'BasicTouchInputFactory :jm_getInstance_0))
            (vreset! l_UP (TouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :UP) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :SECOND_FROM_BOTTOM_LEFT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_DOWN (TouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :DOWN) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :BOTTOM_LEFT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_LEFT (TouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :LEFT) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :BOTTOM_SECOND_FROM_RIGHT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_RIGHT (TouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :RIGHT) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :BOTTOM_RIGHT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_LEFT_STRAFE (TouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :SPECIAL_BUTTON_FOUR) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_RIGHT_STRAFE (TouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :SPECIAL_BUTTON_THREE) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :SECOND_FROM_BOTTOM_RIGHT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (JR/invoke @l_list :jm_add_1 @l_UP)
            (JR/invoke @l_list :jm_add_1 @l_DOWN)
            (JR/invoke @l_list :jm_add_1 @l_LEFT)
            (JR/invoke @l_list :jm_add_1 @l_RIGHT)
            (JR/invoke @l_list :jm_add_1 @l_LEFT_STRAFE)
            (JR/invoke @l_list :jm_add_1 @l_RIGHT_STRAFE)
            (if (not (JR/eq (JR/fget @l_basicTouchButtonCellPositionFactory :THIRD_FROM_BOTTOM_RIGHT) (JR/fget (JR/scall 'CellPositionFactory :jm_getInstance_0) :NONE)))
                (do
                (vreset! l_WEAPON (JR/scall 'TouchButton :jm_createButton_6 (JR/fget @l_basicTouchInputFactory :SPECIAL_BUTTON_TWO) (JR/scall 'TouchButtonGenericActionResource :jm_getInstance_0) (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :THIRD_FROM_BOTTOM_RIGHT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
                (JR/invoke @l_list :jm_add_1 @l_WEAPON)))
            (vreset! l_ZOOM_IN (TouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :SPECIAL_BUTTON_ONE) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :TOP_RIGHT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_ZOOM_OUT (TouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :SPECIAL_BUTTON_FIVE) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :TOP_LEFT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_SPECIAL3 (JR/scall 'TouchButton :jm_createButton_6 (JR/fget @l_basicTouchInputFactory :SPECIAL_BUTTON_SIX) (JR/scall 'TouchButtonGenericActionResource :jm_getInstance_0) (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :TOP_LEFT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_SPECIAL4 (JR/scall 'TouchButton :jm_createButton_6 (JR/fget @l_basicTouchInputFactory :SPECIAL_BUTTON_SEVEN_TESTING_ONLY) (JR/scall 'TouchButtonGenericActionResource :jm_getInstance_0) (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :TOP_SECOND_FROM_LEFT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (JR/invoke @l_list :jm_add_1 @l_ZOOM_IN)
            (JR/invoke @l_list :jm_add_1 @l_ZOOM_OUT)
            (JR/invoke @l_list :jm_add_1 @l_SPECIAL3)
            (JR/invoke @l_list :jm_add_1 @l_SPECIAL4)
            (JR/jreturn @l_list))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :GET_LIST) @l_e)
            (JR/jreturn (JR/invoke (JR/scall 'BasicArrayListUtil :jm_getInstance_0) :jm_getImmutableInstance_0))) :else (throw jt))))))))



