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

(ns GDGameWithSensorTouchButtonsBuilder)

(JR/register 'GDGameWithSensorTouchButtonsBuilder 'BaseTouchInput '[])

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
  (let [o (JR/alloc 'GDGameWithSensorTouchButtonsBuilder)] (jinit_0 o) o))

    
(defn jm_getList_0 [this]
  (let [ l_list (volatile! nil) l_touchButtonLocationHelper (volatile! nil) l_basicTouchButtonCellPositionFactory (volatile! nil) l_commonButtons (volatile! nil) l_animationInterface (volatile! nil) l_hintAnimationInterface (volatile! nil) l_basicTouchInputFactory (volatile! nil) l_LEFT (volatile! nil) l_LEFT2 (volatile! nil) l_LEFT3 (volatile! nil) l_LEFT4 (volatile! nil) l_RIGHT (volatile! nil) l_RIGHT2 (volatile! nil) l_RIGHT3 (volatile! nil) l_RIGHT4 (volatile! nil) l_WEAPON (volatile! nil) l_SPECIAL3 (volatile! nil) l_SPECIAL4 (volatile! nil) l_e (volatile! nil)](JR/method
        (try (do
            (JR/invoke (JR/fget this :logUtil) :jm_putF_3 (JR/fget (JR/fget this :commonStrings) :START) this (JR/fget (JR/fget this :commonStrings) :CONSTRUCTOR))
            (vreset! l_list (BasicArrayListD/jnew_0))
            (vreset! l_touchButtonLocationHelper (TouchButtonLocationHelper/jnew_0))
            (vreset! l_basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory/jnew_0))
            (vreset! l_commonButtons (JR/scall 'CommonButtons :jm_getInstance_0))
            (vreset! l_animationInterface (JR/invoke (JR/scall 'NullAnimationFactory :jm_getFactoryInstance_0) :jm_getInstance_1 0))
            (vreset! l_hintAnimationInterface @l_animationInterface)
            (vreset! l_basicTouchInputFactory (JR/scall 'BasicTouchInputFactory :jm_getInstance_0))
            (vreset! l_LEFT (JR/scall 'FullTouchButton :jm_createButton_6 (JR/fget @l_basicTouchInputFactory :LEFT) (JR/scall 'TouchButtonTurnLeftResource :jm_getInstance_0) (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :BOTTOM_LEFT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_LEFT2 (FullTouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :LEFT) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :BOTTOM_SECOND_FROM_LEFT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_LEFT3 (FullTouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :LEFT) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :SECOND_FROM_BOTTOM_LEFT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_LEFT4 (FullTouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :LEFT) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :SECOND_FROM_BOTTOM_SECOND_FROM_LEFT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_RIGHT (JR/scall 'FullTouchButton :jm_createButton_6 (JR/fget @l_basicTouchInputFactory :RIGHT) (JR/scall 'TouchButtonTurnRightResource :jm_getInstance_0) (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :BOTTOM_RIGHT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_RIGHT2 (FullTouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :RIGHT) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :BOTTOM_SECOND_FROM_RIGHT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_RIGHT3 (FullTouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :RIGHT) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :SECOND_FROM_BOTTOM_RIGHT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_RIGHT4 (FullTouchButton/jnew_7 (JR/fget @l_basicTouchInputFactory :RIGHT) @l_animationInterface @l_hintAnimationInterface (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (JR/invoke @l_list :jm_add_1 @l_LEFT)
            (JR/invoke @l_list :jm_add_1 @l_LEFT2)
            (JR/invoke @l_list :jm_add_1 @l_LEFT3)
            (JR/invoke @l_list :jm_add_1 @l_LEFT4)
            (JR/invoke @l_list :jm_add_1 @l_RIGHT)
            (JR/invoke @l_list :jm_add_1 @l_RIGHT2)
            (JR/invoke @l_list :jm_add_1 @l_RIGHT3)
            (JR/invoke @l_list :jm_add_1 @l_RIGHT4)
            (if (not (JR/eq (JR/fget @l_basicTouchButtonCellPositionFactory :THIRD_FROM_BOTTOM_RIGHT) (JR/fget (JR/scall 'CellPositionFactory :jm_getInstance_0) :NONE)))
                (do
                (vreset! l_WEAPON (JR/scall 'TouchButton :jm_createButton_6 (JR/fget @l_basicTouchInputFactory :SPECIAL_BUTTON_FIVE) (JR/scall 'TouchButtonGenericActionResource :jm_getInstance_0) (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :THIRD_FROM_BOTTOM_RIGHT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
                (JR/invoke @l_list :jm_add_1 @l_WEAPON)))
            (vreset! l_SPECIAL3 (JR/scall 'TouchButton :jm_createButton_6 (JR/fget @l_basicTouchInputFactory :SPECIAL_BUTTON_SIX) (JR/scall 'TouchButtonGenericActionResource :jm_getInstance_0) (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :TOP_LEFT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (vreset! l_SPECIAL4 (JR/scall 'TouchButton :jm_createButton_6 (JR/fget @l_basicTouchInputFactory :SPECIAL_BUTTON_SEVEN_TESTING_ONLY) (JR/scall 'TouchButtonGenericActionResource :jm_getInstance_0) (JR/fget @l_commonButtons :NORMAL_BUTTON) (JR/fget @l_basicTouchButtonCellPositionFactory :TOP_SECOND_FROM_LEFT) (JR/invoke @l_touchButtonLocationHelper :jm_getColumnsRemainderHalf_0) (JR/invoke @l_touchButtonLocationHelper :jm_getRowsRemainderHalf_0)))
            (JR/invoke @l_list :jm_add_1 @l_SPECIAL3)
            (JR/invoke @l_list :jm_add_1 @l_SPECIAL4)
            (JR/jreturn @l_list))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this (JR/fget (JR/fget this :commonStrings) :GET_LIST) @l_e)
            (JR/jreturn (JR/invoke (JR/scall 'BasicArrayListUtil :jm_getInstance_0) :jm_getImmutableInstance_0))) :else (throw jt))))))))



