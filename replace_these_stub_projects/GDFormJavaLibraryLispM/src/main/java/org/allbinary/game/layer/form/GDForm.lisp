;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDForm (JObject)
  ())

(JR.registerInterfaces (quote GDForm) (quote (RawKeyEventListener DownKeyEventListenerInterface )))

    
(defun GDForm.jnew_0 ()
  (let ((this (make-instance 'GDForm)))
    (GDForm.jinit_0 this)
    this))

(defun GDForm.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_onEventRaw_3) (defgeneric jm_onEventRaw_3 (this p1 p2 p3)))
(defmethod jm_onEventRaw_3 ((this GDForm) _keyCode _deviceId _repeated)
  (declare (ignorable this _keyCode _deviceId _repeated))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_submit_0) (defgeneric jm_submit_0 (this)))
(defmethod jm_submit_0 ((this GDForm))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_open_0) (defgeneric jm_open_0 (this)))
(defmethod jm_open_0 ((this GDForm))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_close_0) (defgeneric jm_close_0 (this)))
(defmethod jm_close_0 ((this GDForm))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (defgeneric jm_onMotionGestureEvent_1 (this p1)))
(defmethod jm_onMotionGestureEvent_1 ((this GDForm) _motionGestureEvent)
  (declare (ignorable this _motionGestureEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onPressGameKeyEvent_1) (defgeneric jm_onPressGameKeyEvent_1 (this p1)))
(defmethod jm_onPressGameKeyEvent_1 ((this GDForm) _gameKeyEvent)
  (declare (ignorable this _gameKeyEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onDownGameKeyEvent_1) (defgeneric jm_onDownGameKeyEvent_1 (this p1)))
(defmethod jm_onDownGameKeyEvent_1 ((this GDForm) _gameKeyEvent)
  (declare (ignorable this _gameKeyEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onDownKeyEvent_1) (defgeneric jm_onDownKeyEvent_1 (this p1)))
(defmethod jm_onDownKeyEvent_1 ((this GDForm) _keyInteger)
  (declare (ignorable this _keyInteger))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onDownKey_1) (defgeneric jm_onDownKey_1 (this p1)))
(defmethod jm_onDownKey_1 ((this GDForm) _keyInteger)
  (declare (ignorable this _keyInteger))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onUpGameKeyEvent_1) (defgeneric jm_onUpGameKeyEvent_1 (this p1)))
(defmethod jm_onUpGameKeyEvent_1 ((this GDForm) _gameKeyEvent)
  (declare (ignorable this _gameKeyEvent))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_onEvent_1) (defgeneric jm_onEvent_1 (this p1)))
(defmethod jm_onEvent_1 ((this GDForm) _eventObject)
  (declare (ignorable this _eventObject))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_append_1) (defgeneric jm_append_1 (this p1)))
(defmethod jm_append_1 ((this GDForm) _gameLayerAsItem)
  (declare (ignorable this _gameLayerAsItem))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_delete_1) (defgeneric jm_delete_1 (this p1)))
(defmethod jm_delete_1 ((this GDForm) _itemNum)
  (declare (ignorable this _itemNum))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_deleteAll_0) (defgeneric jm_deleteAll_0 (this)))
(defmethod jm_deleteAll_0 ((this GDForm))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_get_1) (defgeneric jm_get_1 (this p1)))
(defmethod jm_get_1 ((this GDForm) _itemNum)
  (declare (ignorable this _itemNum))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getHeight_0) (defgeneric jm_getHeight_0 (this)))
(defmethod jm_getHeight_0 ((this GDForm))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getWidth_0) (defgeneric jm_getWidth_0 (this)))
(defmethod jm_getWidth_0 ((this GDForm))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_insert_2) (defgeneric jm_insert_2 (this p1 p2)))
(defmethod jm_insert_2 ((this GDForm) _itemNum _gameLayerAsItem)
  (declare (ignorable this _itemNum _gameLayerAsItem))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_set_2) (defgeneric jm_set_2 (this p1 p2)))
(defmethod jm_set_2 ((this GDForm) _itemNum _gameLayerAsItem)
  (declare (ignorable this _itemNum _gameLayerAsItem))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_setItemStateListener_1) (defgeneric jm_setItemStateListener_1 (this p1)))
(defmethod jm_setItemStateListener_1 ((this GDForm) _iListener)
  (declare (ignorable this _iListener))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_size_0) (defgeneric jm_size_0 (this)))
(defmethod jm_size_0 ((this GDForm))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn 0))))

    
(unless (fboundp 'jm_fireItemStateListener_1) (defgeneric jm_fireItemStateListener_1 (this p1)))
(defmethod jm_fireItemStateListener_1 ((this GDForm) _gameLayerAsItem)
  (declare (ignorable this _gameLayerAsItem))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_fireItemStateListener_0) (defgeneric jm_fireItemStateListener_0 (this)))
(defmethod jm_fireItemStateListener_0 ((this GDForm))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_hideNotify_0) (defgeneric jm_hideNotify_0 (this)))
(defmethod jm_hideNotify_0 ((this GDForm))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_keyPressed_1) (defgeneric jm_keyPressed_1 (this p1)))
(defmethod jm_keyPressed_1 ((this GDForm) _keyCode)
  (declare (ignorable this _keyCode))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_keyReleased_1) (defgeneric jm_keyReleased_1 (this p1)))
(defmethod jm_keyReleased_1 ((this GDForm) _keyCode)
  (declare (ignorable this _keyCode))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_keyRepeated_1) (defgeneric jm_keyRepeated_1 (this p1)))
(defmethod jm_keyRepeated_1 ((this GDForm) _keyCode)
  (declare (ignorable this _keyCode))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_keyPressedByDevice_2) (defgeneric jm_keyPressedByDevice_2 (this p1 p2)))
(defmethod jm_keyPressedByDevice_2 ((this GDForm) _keyCode _deviceId)
  (declare (ignorable this _keyCode _deviceId))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_keyReleasedByDevice_2) (defgeneric jm_keyReleasedByDevice_2 (this p1 p2)))
(defmethod jm_keyReleasedByDevice_2 ((this GDForm) _keyCode _deviceId)
  (declare (ignorable this _keyCode _deviceId))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_showNotify_0) (defgeneric jm_showNotify_0 (this)))
(defmethod jm_showNotify_0 ((this GDForm))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_traverse_3) (defgeneric jm_traverse_3 (this p1 p2 p3)))
(defmethod jm_traverse_3 ((this GDForm) _keyCode _top _bottom)
  (declare (ignorable this _keyCode _top _bottom))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getTopVisibleIndex_1) (defgeneric jm_getTopVisibleIndex_1 (this p1)))
(defmethod jm_getTopVisibleIndex_1 ((this GDForm) _top)
  (declare (ignorable this _top))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getBottomVisibleIndex_1) (defgeneric jm_getBottomVisibleIndex_1 (this p1)))
(defmethod jm_getBottomVisibleIndex_1 ((this GDForm) _bottom)
  (declare (ignorable this _bottom))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getHeightToItem_1) (defgeneric jm_getHeightToItem_1 (this p1)))
(defmethod jm_getHeightToItem_1 ((this GDForm) _itemIndex)
  (declare (ignorable this _itemIndex))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDForm))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "GDForm" "RawKeyEventListener")
(JR.inheritStatics "GDForm" "DownKeyEventListenerInterface")


(JR.classPackage "GDForm" "org.allbinary.game.layer.form")

