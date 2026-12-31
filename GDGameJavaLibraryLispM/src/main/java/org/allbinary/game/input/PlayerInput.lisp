;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.input

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PlayerInput (PlayerGameInput)
  ((f_keyEventList :initform nil)
   (f_removalKeyEventList :initform nil)))

(JR.registerInterfaces (quote PlayerInput) (quote (DownKeyEventListenerInterface UpKeyEventListenerInterface )))

    
(defun PlayerInput.jnew_5 (_keyEventList _removalKeyEventList _gameKeyEventList _removalGameKeyEventList _playerInputId)
  (declare (ignorable _keyEventList _removalKeyEventList _gameKeyEventList _removalGameKeyEventList _playerInputId))
  (let ((this (make-instance 'PlayerInput)))
    (PlayerInput.jinit_5 this _keyEventList _removalKeyEventList _gameKeyEventList _removalGameKeyEventList _playerInputId)
    this))

(defun PlayerInput.jinit_5 (this _keyEventList _removalKeyEventList _gameKeyEventList _removalGameKeyEventList _playerInputId)
  (declare (ignorable this _keyEventList _removalKeyEventList _gameKeyEventList _removalGameKeyEventList _playerInputId))
  (let ()
    (block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this _gameKeyEventList _removalGameKeyEventList _playerInputId)
    
     nil)
        (setf (JR.lexicalField this 'f_keyEventList) _keyEventList)
        (setf (JR.lexicalField this 'f_removalKeyEventList) _removalKeyEventList)))
  this)

    
(unless (fboundp 'jm_onDownKey_1) (defgeneric jm_onDownKey_1 (this p1)))
(defmethod jm_onDownKey_1 ((this PlayerInput) _keyInteger)
  (declare (ignorable this _keyInteger))
  (let ()
    (block jreturn
        (if (> (jm_intValue_0 _keyInteger) 0)
            (progn
            (jm_addKey_1 this _keyInteger))
            (progn
            nil)))))

    
(unless (fboundp 'jm_onUpKeyEvent_1) (defgeneric jm_onUpKeyEvent_1 (this p1)))
(defmethod jm_onUpKeyEvent_1 ((this PlayerInput) _keyInteger)
  (declare (ignorable this _keyInteger))
  (let ()
    (block jreturn
        (if (> (jm_intValue_0 _keyInteger) 0)
            (progn
            (jm_addKeyForRemoval_1 this _keyInteger))
            (progn
            nil)))))

    
(unless (fboundp 'jm_addKey_1) (defgeneric jm_addKey_1 (this p1)))
(defmethod jm_addKey_1 ((this PlayerInput) _keyInteger)
  (declare (ignorable this _keyInteger))
  (let ()
    (block jreturn
        (if (and (JR.lexicalField this 'f_isRemoveDuplicateKeyPresses) (jm_contains_1 (JR.lexicalField this 'f_keyEventList) _keyInteger))
            (progn
            (return-from jreturn)))
        (if (not (null _keyInteger))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_keyEventList) _keyInteger))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Danger Passed Null KeyEvent" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD)))))))

    
(unless (fboundp 'jm_addKeyForRemoval_1) (defgeneric jm_addKeyForRemoval_1 (this p1)))
(defmethod jm_addKeyForRemoval_1 ((this PlayerInput) _keyInteger)
  (declare (ignorable this _keyInteger))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_removalKeyEventList) _keyInteger))))

    
(unless (fboundp 'jm_isKeyForRemoval_1) (defgeneric jm_isKeyForRemoval_1 (this p1)))
(defmethod jm_isKeyForRemoval_1 ((this PlayerInput) _keyInteger)
  (declare (ignorable this _keyInteger))
  (let ()
    (block jreturn
        (return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_removalKeyEventList) _keyInteger)))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this PlayerInput))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.superCall (quote PlayerGameInput) (function jm_clear_0) this)
        (jm_clear_0 (JR.lexicalField this 'f_keyEventList)))))

    
(unless (fboundp 'jm_removeNonAIInputGameKeyEvents_0) (defgeneric jm_removeNonAIInputGameKeyEvents_0 (this)))
(defmethod jm_removeNonAIInputGameKeyEvents_0 ((this PlayerInput))
  (declare (ignorable this))
  (let (_list _index)
  (declare (ignorable _list _index))
    (block jreturn
        (JR.superCall (quote PlayerGameInput) (function jm_removeNonAIInputGameKeyEvents_0) this)
        (setf _list (JR.lexicalField this 'f_keyEventList))
        (progn
            (setf _index (jm_size_0 _list))
            (block jbreak (loop while (>= (setf _index (JR.i32 (- _index 1))) 0) do
                (block jcontinue
            (jm_removeAt_1 _list _index))))))))

    
(unless (fboundp 'jm_update_0) (defgeneric jm_update_0 (this)))
(defmethod jm_update_0 ((this PlayerInput))
  (declare (ignorable this))
  (let (_removeList _list _size _anyType _index2 _index)
  (declare (ignorable _removeList _list _size _anyType _index2 _index))
    (block jreturn
        (JR.superCall (quote PlayerGameInput) (function jm_update_0) this)
        (setf _removeList (JR.lexicalField this 'f_removalKeyEventList))
        (setf _list (JR.lexicalField this 'f_keyEventList))
        (setf _size (jm_size_0 _removeList))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _anyType (aref (slot-value _removeList 'f_objectArray) _index))
            (progn
                (setf _index2 (jm_size_0 _list))
                (block jbreak (loop while (>= (setf _index2 (JR.i32 (- _index2 1))) 0) do
                    (block jcontinue
                (if (eq (aref (slot-value _list 'f_objectArray) _index2) _anyType)
                    (progn
                    (jm_removeAt_1 _list _index2))))))))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_clear_0 _removeList))))
(JR.inheritStatics "PlayerInput" "PlayerGameInput")
(JR.inheritStatics "PlayerInput" "DownKeyEventListenerInterface")
(JR.inheritStatics "PlayerInput" "UpKeyEventListenerInterface")


(JR.classPackage "PlayerInput" "org.allbinary.game.input")

