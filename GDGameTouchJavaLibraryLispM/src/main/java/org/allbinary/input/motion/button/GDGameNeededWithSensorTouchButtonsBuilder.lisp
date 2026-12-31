;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.input.motion.button

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameNeededWithSensorTouchButtonsBuilder (BaseTouchInput)
  ((f_logUtil :initform nil)))

(defun GDGameNeededWithSensorTouchButtonsBuilder.jnew_0 ()
  (let ((this (make-instance 'GDGameNeededWithSensorTouchButtonsBuilder)))
    (GDGameNeededWithSensorTouchButtonsBuilder.jinit_0 this)
    this))

(defun GDGameNeededWithSensorTouchButtonsBuilder.jinit_0 (this)
  (JR.superInit "BaseTouchInput" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getList_0) (defgeneric jm_getList_0 (this)))
(defmethod jm_getList_0 ((this GDGameNeededWithSensorTouchButtonsBuilder))
  (declare (ignorable this))
  (let (_list _touchButtonLocationHelper _basicTouchButtonCellPositionFactory _commonButtons _animationInterface _hintAnimationInterface _basicTouchInputFactory _LEFT _LEFT2 _LEFT3 _LEFT4 _RIGHT _RIGHT2 _RIGHT3 _RIGHT4 _WEAPON _SPECIAL3 _SPECIAL4)
  (declare (ignorable _list _touchButtonLocationHelper _basicTouchButtonCellPositionFactory _commonButtons _animationInterface _hintAnimationInterface _basicTouchInputFactory _LEFT _LEFT2 _LEFT3 _LEFT4 _RIGHT _RIGHT2 _RIGHT3 _RIGHT4 _WEAPON _SPECIAL3 _SPECIAL4))
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _list (BasicArrayListD.jnew_0))
            (setf _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
            (setf _basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory.jnew_0))
            (setf _commonButtons (CommonButtons.jm_getInstance_0))
            (setf _animationInterface (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
            (setf _hintAnimationInterface _animationInterface)
            (setf _basicTouchInputFactory (BasicTouchInputFactory.jm_getInstance_0))
            (setf _LEFT (FullTouchButton.jnew_7 (slot-value _basicTouchInputFactory 'f_LEFT) _animationInterface _hintAnimationInterface (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_BOTTOM_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _LEFT2 (FullTouchButton.jnew_7 (slot-value _basicTouchInputFactory 'f_LEFT) _animationInterface _hintAnimationInterface (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_BOTTOM_SECOND_FROM_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _LEFT3 (FullTouchButton.jnew_7 (slot-value _basicTouchInputFactory 'f_LEFT) _animationInterface _hintAnimationInterface (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_SECOND_FROM_BOTTOM_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _LEFT4 (FullTouchButton.jnew_7 (slot-value _basicTouchInputFactory 'f_LEFT) _animationInterface _hintAnimationInterface (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _RIGHT (FullTouchButton.jnew_7 (slot-value _basicTouchInputFactory 'f_RIGHT) _animationInterface _hintAnimationInterface (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_BOTTOM_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _RIGHT2 (FullTouchButton.jnew_7 (slot-value _basicTouchInputFactory 'f_RIGHT) _animationInterface _hintAnimationInterface (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_BOTTOM_SECOND_FROM_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _RIGHT3 (FullTouchButton.jnew_7 (slot-value _basicTouchInputFactory 'f_RIGHT) _animationInterface _hintAnimationInterface (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_SECOND_FROM_BOTTOM_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _RIGHT4 (FullTouchButton.jnew_7 (slot-value _basicTouchInputFactory 'f_RIGHT) _animationInterface _hintAnimationInterface (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (jm_add_1 _list _LEFT)
            (jm_add_1 _list _LEFT2)
            (jm_add_1 _list _LEFT3)
            (jm_add_1 _list _LEFT4)
            (jm_add_1 _list _RIGHT)
            (jm_add_1 _list _RIGHT2)
            (jm_add_1 _list _RIGHT3)
            (jm_add_1 _list _RIGHT4)
            (if (not (eq (slot-value _basicTouchButtonCellPositionFactory 'f_THIRD_FROM_BOTTOM_RIGHT) (slot-value (CellPositionFactory.jm_getInstance_0) 'f_NONE)))
                (progn
                (setf _WEAPON (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_SPECIAL_BUTTON_FIVE) (TouchButtonGenericActionResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_THIRD_FROM_BOTTOM_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
                (jm_add_1 _list _WEAPON)))
            (setf _SPECIAL3 (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_SPECIAL_BUTTON_SIX) (TouchButtonGenericActionResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_TOP_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _SPECIAL4 (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY) (TouchButtonGenericActionResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_TOP_SECOND_FROM_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (jm_add_1 _list _SPECIAL3)
            (jm_add_1 _list _SPECIAL4)
            (return-from jreturn _list)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_LIST) _e)
            (return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))))) (t (error jcaught))))))))
(JR.inheritStatics "GDGameNeededWithSensorTouchButtonsBuilder" "BaseTouchInput")


(JR.classPackage "GDGameNeededWithSensorTouchButtonsBuilder" "org.allbinary.input.motion.button")

