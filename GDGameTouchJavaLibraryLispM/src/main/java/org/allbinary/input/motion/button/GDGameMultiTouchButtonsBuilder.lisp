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

(defclass GDGameMultiTouchButtonsBuilder (BaseTouchInput)
  ((f_logUtil :initform nil)))

(defun GDGameMultiTouchButtonsBuilder.jnew_0 ()
  (let ((this (make-instance 'GDGameMultiTouchButtonsBuilder)))
    (GDGameMultiTouchButtonsBuilder.jinit_0 this)
    this))

(defun GDGameMultiTouchButtonsBuilder.jinit_0 (this)
  (JR.superInit "BaseTouchInput" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getList_0) (defgeneric jm_getList_0 (this)))
(defmethod jm_getList_0 ((this GDGameMultiTouchButtonsBuilder))
  (declare (ignorable this))
  (let (_list _touchButtonLocationHelper _basicTouchButtonCellPositionFactory _featuredAnimationInterfaceFactoryInterfaceFactory _commonButtons _basicTouchInputFactory _UP _DOWN _LEFT _RIGHT _LEFT_STRAFE _RIGHT_STRAFE _WEAPON _ZOOM_IN _ZOOM_OUT _SPECIAL3 _SPECIAL4)
  (declare (ignorable _list _touchButtonLocationHelper _basicTouchButtonCellPositionFactory _featuredAnimationInterfaceFactoryInterfaceFactory _commonButtons _basicTouchInputFactory _UP _DOWN _LEFT _RIGHT _LEFT_STRAFE _RIGHT_STRAFE _WEAPON _ZOOM_IN _ZOOM_OUT _SPECIAL3 _SPECIAL4))
    (block jreturn
        (handler-case (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf _list (BasicArrayListD.jnew_0))
            (setf _touchButtonLocationHelper (TouchButtonLocationHelper.jnew_0))
            (setf _basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory.jnew_0))
            (setf _featuredAnimationInterfaceFactoryInterfaceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0))
            (setf _commonButtons (CommonButtons.jm_getInstance_0))
            (setf _basicTouchInputFactory (BasicTouchInputFactory.jm_getInstance_0))
            (setf _UP (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_UP) (TouchButtonUpResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_SECOND_FROM_BOTTOM_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _DOWN (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_DOWN) (TouchButtonDownResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_BOTTOM_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _LEFT (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_LEFT) (TouchButtonTurnLeftResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_BOTTOM_SECOND_FROM_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _RIGHT (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_RIGHT) (TouchButtonTurnRightResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_BOTTOM_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _LEFT_STRAFE (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_SPECIAL_BUTTON_FOUR) (TouchButtonStrafeLeftResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _RIGHT_STRAFE (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_SPECIAL_BUTTON_THREE) (TouchButtonStrafeRightResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_SECOND_FROM_BOTTOM_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (jm_add_1 _list _UP)
            (jm_add_1 _list _DOWN)
            (jm_add_1 _list _LEFT)
            (jm_add_1 _list _RIGHT)
            (jm_add_1 _list _LEFT_STRAFE)
            (jm_add_1 _list _RIGHT_STRAFE)
            (if (not (eq (slot-value _basicTouchButtonCellPositionFactory 'f_THIRD_FROM_BOTTOM_RIGHT) (slot-value (CellPositionFactory.jm_getInstance_0) 'f_NONE)))
                (progn
                (setf _WEAPON (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_SPECIAL_BUTTON_TWO) (TouchButtonGenericActionResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_THIRD_FROM_BOTTOM_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
                (jm_add_1 _list _WEAPON)))
            (setf _ZOOM_IN (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_SPECIAL_BUTTON_ONE) (TouchButtonGenericActionResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_TOP_RIGHT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _ZOOM_OUT (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_SPECIAL_BUTTON_FIVE) (TouchButtonGenericActionResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_TOP_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _SPECIAL3 (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_SPECIAL_BUTTON_SIX) (TouchButtonGenericActionResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_TOP_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (setf _SPECIAL4 (TouchButton.jm_createButton_6 (slot-value _basicTouchInputFactory 'f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY) (TouchButtonGenericActionResource.jm_getInstance_0) (slot-value _commonButtons 'f_NORMAL_BUTTON) (slot-value _basicTouchButtonCellPositionFactory 'f_TOP_SECOND_FROM_LEFT) (jm_getColumnsRemainderHalf_0 _touchButtonLocationHelper) (jm_getRowsRemainderHalf_0 _touchButtonLocationHelper)))
            (jm_add_1 _list _ZOOM_IN)
            (jm_add_1 _list _ZOOM_OUT)
            (jm_add_1 _list _SPECIAL3)
            (jm_add_1 _list _SPECIAL4)
            (return-from jreturn _list)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_LIST) _e)
            (return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))))) (t (error jcaught))))))))
(JR.inheritStatics "GDGameMultiTouchButtonsBuilder" "BaseTouchInput")


(JR.classPackage "GDGameMultiTouchButtonsBuilder" "org.allbinary.input.motion.button")

