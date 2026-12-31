;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Local queued dialogue and choices. The event sheet owns the results of each choice. 
(defclass GDDialogueBox (JObject)
  ((f_lines :initform nil)
   (f_ids :initform nil)
   (f_labels :initform nil)
   (f_starts :initform nil)
   (f_ends :initform nil)
   (f_initialSpeed :initform 0.0d0)
   (f_openOnAdd :initform nil)
   (f_anywhere :initform nil)
   (f_initialPause :initform nil)
   (f_escape :initform nil)
   (f_initialPortrait :initform nil)
   (f_closeAtEnd :initform nil)
   (f_controls :initform nil)
   (f_widthMode :initform nil)
   (f_spacing :initform 0)
   (f_style :initform nil)
   (f_bounds :initform nil)
   (f_current :initform 0)
   (f_focused :initform 0)
   (f_speed :initform 0.0d0)
   (f_revealed :initform 0.0d0)
   (f_priorScale :initform 0.0d0)
   (f_open :initform nil)
   (f_pause :initform nil)
   (f_portrait :initform nil)
   (f_pendingClose :initform nil)
   (f_layoutDirty :initform nil)
   (f_picked :initform nil)
   (f_inputFrame :initform 0)
   (f_openedFrame :initform 0)
   (f_pickedFrame :initform 0)
   (f_advancedFrame :initform 0)
   (f_typedFrame :initform 0)
   (f_finishedFrame :initform 0)))

(defclass GDDialogueBox_Line (JObject)
  ((f_speaker :initform nil)
   (f_body :initform nil)
   (f_portrait :initform nil)))

        
(defun GDDialogueBox_Line.jnew_3 (_speaker _body _portrait)
  (declare (ignorable _speaker _body _portrait))
  (let ((this (make-instance 'GDDialogueBox_Line)))
    (JR.rememberOuter this)
    (GDDialogueBox_Line.jinit_3 this _speaker _body _portrait)
    this))

(defun GDDialogueBox_Line.jinit_3 (this _speaker _body _portrait)
  (declare (ignorable this _speaker _body _portrait))
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_speaker) _speaker)
            (setf (JR.lexicalField this 'f_body) _body)
            (setf (JR.lexicalField this 'f_portrait) _portrait)))
  this)


(defvar GDDialogueBox.jcell_EMPTY :jnone)
(defun GDDialogueBox.jstatic_EMPTY ()
  (when (eq GDDialogueBox.jcell_EMPTY :jnone) (setf GDDialogueBox.jcell_EMPTY (GDDialogueBox.jnew_11 0 nil nil nil nil nil nil nil "" 0 (JR.tagArray "I" (JR.newArray 0 0)))))
  GDDialogueBox.jcell_EMPTY)
(defun (setf GDDialogueBox.jstatic_EMPTY) (value) (setf GDDialogueBox.jcell_EMPTY value))

(defvar GDDialogueBox.jcell_WIDTH :jnone)
(defun GDDialogueBox.jstatic_WIDTH ()
  (when (eq GDDialogueBox.jcell_WIDTH :jnone) (setf GDDialogueBox.jcell_WIDTH 0))
  GDDialogueBox.jcell_WIDTH)
(defun (setf GDDialogueBox.jstatic_WIDTH) (value) (setf GDDialogueBox.jcell_WIDTH value))

(defvar GDDialogueBox.jcell_HEIGHT :jnone)
(defun GDDialogueBox.jstatic_HEIGHT ()
  (when (eq GDDialogueBox.jcell_HEIGHT :jnone) (setf GDDialogueBox.jcell_HEIGHT 1))
  GDDialogueBox.jcell_HEIGHT)
(defun (setf GDDialogueBox.jstatic_HEIGHT) (value) (setf GDDialogueBox.jcell_HEIGHT value))

(defvar GDDialogueBox.jcell_BODY_LEFT :jnone)
(defun GDDialogueBox.jstatic_BODY_LEFT ()
  (when (eq GDDialogueBox.jcell_BODY_LEFT :jnone) (setf GDDialogueBox.jcell_BODY_LEFT 2))
  GDDialogueBox.jcell_BODY_LEFT)
(defun (setf GDDialogueBox.jstatic_BODY_LEFT) (value) (setf GDDialogueBox.jcell_BODY_LEFT value))

(defvar GDDialogueBox.jcell_BODY_TOP :jnone)
(defun GDDialogueBox.jstatic_BODY_TOP ()
  (when (eq GDDialogueBox.jcell_BODY_TOP :jnone) (setf GDDialogueBox.jcell_BODY_TOP 3))
  GDDialogueBox.jcell_BODY_TOP)
(defun (setf GDDialogueBox.jstatic_BODY_TOP) (value) (setf GDDialogueBox.jcell_BODY_TOP value))

(defvar GDDialogueBox.jcell_BODY_WIDTH :jnone)
(defun GDDialogueBox.jstatic_BODY_WIDTH ()
  (when (eq GDDialogueBox.jcell_BODY_WIDTH :jnone) (setf GDDialogueBox.jcell_BODY_WIDTH 4))
  GDDialogueBox.jcell_BODY_WIDTH)
(defun (setf GDDialogueBox.jstatic_BODY_WIDTH) (value) (setf GDDialogueBox.jcell_BODY_WIDTH value))

(defvar GDDialogueBox.jcell_FULL_LEFT :jnone)
(defun GDDialogueBox.jstatic_FULL_LEFT ()
  (when (eq GDDialogueBox.jcell_FULL_LEFT :jnone) (setf GDDialogueBox.jcell_FULL_LEFT 5))
  GDDialogueBox.jcell_FULL_LEFT)
(defun (setf GDDialogueBox.jstatic_FULL_LEFT) (value) (setf GDDialogueBox.jcell_FULL_LEFT value))

(defvar GDDialogueBox.jcell_BUTTON_WIDTH :jnone)
(defun GDDialogueBox.jstatic_BUTTON_WIDTH ()
  (when (eq GDDialogueBox.jcell_BUTTON_WIDTH :jnone) (setf GDDialogueBox.jcell_BUTTON_WIDTH 6))
  GDDialogueBox.jcell_BUTTON_WIDTH)
(defun (setf GDDialogueBox.jstatic_BUTTON_WIDTH) (value) (setf GDDialogueBox.jcell_BUTTON_WIDTH value))

(defvar GDDialogueBox.jcell_BUTTON_HEIGHT :jnone)
(defun GDDialogueBox.jstatic_BUTTON_HEIGHT ()
  (when (eq GDDialogueBox.jcell_BUTTON_HEIGHT :jnone) (setf GDDialogueBox.jcell_BUTTON_HEIGHT 7))
  GDDialogueBox.jcell_BUTTON_HEIGHT)
(defun (setf GDDialogueBox.jstatic_BUTTON_HEIGHT) (value) (setf GDDialogueBox.jcell_BUTTON_HEIGHT value))

(defvar GDDialogueBox.jcell_SIDE_MARGIN :jnone)
(defun GDDialogueBox.jstatic_SIDE_MARGIN ()
  (when (eq GDDialogueBox.jcell_SIDE_MARGIN :jnone) (setf GDDialogueBox.jcell_SIDE_MARGIN 8))
  GDDialogueBox.jcell_SIDE_MARGIN)
(defun (setf GDDialogueBox.jstatic_SIDE_MARGIN) (value) (setf GDDialogueBox.jcell_SIDE_MARGIN value))

(defvar GDDialogueBox.jcell_MINIMUM_WIDTH :jnone)
(defun GDDialogueBox.jstatic_MINIMUM_WIDTH ()
  (when (eq GDDialogueBox.jcell_MINIMUM_WIDTH :jnone) (setf GDDialogueBox.jcell_MINIMUM_WIDTH 9))
  GDDialogueBox.jcell_MINIMUM_WIDTH)
(defun (setf GDDialogueBox.jstatic_MINIMUM_WIDTH) (value) (setf GDDialogueBox.jcell_MINIMUM_WIDTH value))

(defvar GDDialogueBox.jcell_GAP :jnone)
(defun GDDialogueBox.jstatic_GAP ()
  (when (eq GDDialogueBox.jcell_GAP :jnone) (setf GDDialogueBox.jcell_GAP 10))
  GDDialogueBox.jcell_GAP)
(defun (setf GDDialogueBox.jstatic_GAP) (value) (setf GDDialogueBox.jcell_GAP value))

    
(defun GDDialogueBox.jnew_11 (_speed _openOnAdd _anywhere _pause _escape _portrait _closeAtEnd _controls _widthMode _spacing _style)
  (declare (ignorable _speed _openOnAdd _anywhere _pause _escape _portrait _closeAtEnd _controls _widthMode _spacing _style))
  (let ((this (make-instance 'GDDialogueBox)))
    (GDDialogueBox.jinit_11 this _speed _openOnAdd _anywhere _pause _escape _portrait _closeAtEnd _controls _widthMode _spacing _style)
    this))

(defun GDDialogueBox.jinit_11 (this _speed _openOnAdd _anywhere _pause _escape _portrait _closeAtEnd _controls _widthMode _spacing _style)
  (declare (ignorable this _speed _openOnAdd _anywhere _pause _escape _portrait _closeAtEnd _controls _widthMode _spacing _style))
    (setf (slot-value this 'f_lines) (ArrayList.jnew_0))
    (setf (slot-value this 'f_ids) (ArrayList.jnew_0))
    (setf (slot-value this 'f_labels) (ArrayList.jnew_0))
    (setf (slot-value this 'f_starts) (ArrayList.jnew_0))
    (setf (slot-value this 'f_ends) (ArrayList.jnew_0))
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_bounds) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
    
    (setf (slot-value this 'f_priorScale) 1.0d0)
    
    
    
    
    
    (setf (slot-value this 'f_picked) "")
    (setf (slot-value this 'f_inputFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_openedFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_pickedFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_advancedFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_typedFrame) (JR.i64 (JR.i32 (- 1))))
    (setf (slot-value this 'f_finishedFrame) (JR.i64 (JR.i32 (- 1))))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_initialSpeed) _speed)
        (setf (JR.lexicalField this 'f_openOnAdd) _openOnAdd)
        (setf (JR.lexicalField this 'f_anywhere) _anywhere)
        (setf (JR.lexicalField this 'f_initialPause) _pause)
        (setf (JR.lexicalField this 'f_escape) _escape)
        (setf (JR.lexicalField this 'f_initialPortrait) _portrait)
        (setf (JR.lexicalField this 'f_closeAtEnd) _closeAtEnd)
        (setf (JR.lexicalField this 'f_controls) _controls)
        (setf (JR.lexicalField this 'f_widthMode) _widthMode)
        (setf (JR.lexicalField this 'f_spacing) _spacing)
        (setf (JR.lexicalField this 'f_style) _style)
        (jm_reset_0 this)))
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 this)
        (setf (JR.lexicalField this 'f_open) nil)
        (setf (JR.lexicalField this 'f_pause) (JR.lexicalField this 'f_initialPause))
        (setf (JR.lexicalField this 'f_portrait) (JR.lexicalField this 'f_initialPortrait))
        (setf (JR.lexicalField this 'f_speed) (JR.lexicalField this 'f_initialSpeed))
        (setf (JR.lexicalField this 'f_inputFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_openedFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_pickedFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_finishedFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_advancedFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_typedFrame) (JR.i64 (JR.i32 (- 1))))
        (setf (JR.lexicalField this 'f_picked) ""))))

    
(unless (fboundp 'jm_clear_0) (defgeneric jm_clear_0 (this)))
(defmethod jm_clear_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_lines))
        (jm_clear_0 (JR.lexicalField this 'f_ids))
        (jm_clear_0 (JR.lexicalField this 'f_labels))
        (setf (JR.lexicalField this 'f_current) 0)
        (setf (JR.lexicalField this 'f_focused) 0)
        (setf (JR.lexicalField this 'f_revealed) 0.0d0)
        (setf (JR.lexicalField this 'f_layoutDirty) t)
        (setf (JR.lexicalField this 'f_bounds) (JR.tagArray "I" (JR.newArray 0 0))))))

    
(unless (fboundp 'jm_setPause_2) (defgeneric jm_setPause_2 (this p1 p2)))
(defmethod jm_setPause_2 ((this GDDialogueBox) _state _pause)
  (declare (ignorable this _state _pause))
  (let ()
    (block jreturn
        (if (and (JR.lexicalField this 'f_open) (not (eq (JR.lexicalField this 'f_pause) _pause)))
            (progn
            (if _pause
                (progn
                (setf (JR.lexicalField this 'f_priorScale) (slot-value _state 'f_timeScale))
                (setf (slot-value _state 'f_timeScale) 0.0d0))
                (progn
                (setf (slot-value _state 'f_timeScale) (JR.lexicalField this 'f_priorScale))))))
        (setf (JR.lexicalField this 'f_pause) _pause))))

    
(unless (fboundp 'jm_setPortrait_1) (defgeneric jm_setPortrait_1 (this p1)))
(defmethod jm_setPortrait_1 ((this GDDialogueBox) _portrait)
  (declare (ignorable this _portrait))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_portrait) _portrait)
        (setf (JR.lexicalField this 'f_layoutDirty) t))))

    
(unless (fboundp 'jm_setSpeed_1) (defgeneric jm_setSpeed_1 (this p1)))
(defmethod jm_setSpeed_1 ((this GDDialogueBox) _speed)
  (declare (ignorable this _speed))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_speed) _speed)
        (if (<= _speed 0.0d0)
            (progn
            (jm_skip_0 this))))))

    
(unless (fboundp 'jm_open_1) (defgeneric jm_open_1 (this p1)))
(defmethod jm_open_1 ((this GDDialogueBox) _state)
  (declare (ignorable this _state))
  (let ()
    (block jreturn
        (if (and (not (JR.lexicalField this 'f_open)) (JR.lexicalField this 'f_pause))
            (progn
            (setf (JR.lexicalField this 'f_priorScale) (slot-value _state 'f_timeScale))
            (setf (slot-value _state 'f_timeScale) 0.0d0)))
        (setf (JR.lexicalField this 'f_open) t)
        (setf (JR.lexicalField this 'f_openedFrame) (jm_frameIndex_0 _state))
        (setf (JR.lexicalField this 'f_inputFrame) (JR.lexicalField this 'f_openedFrame))
        (setf (JR.lexicalField this 'f_pendingClose) nil)
        (setf (JR.lexicalField this 'f_current) 0)
        (jm_loadLine_0 this))))

    
(unless (fboundp 'jm_close_1) (defgeneric jm_close_1 (this p1)))
(defmethod jm_close_1 ((this GDDialogueBox) _state)
  (declare (ignorable this _state))
  (let ()
    (block jreturn
        (if (and (JR.lexicalField this 'f_open) (JR.lexicalField this 'f_pause))
            (progn
            (setf (slot-value _state 'f_timeScale) (JR.lexicalField this 'f_priorScale))))
        (setf (JR.lexicalField this 'f_open) nil)
        (setf (JR.lexicalField this 'f_pendingClose) nil))))

    
(unless (fboundp 'jm_addLine_5) (defgeneric jm_addLine_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_addLine_5 ((this GDDialogueBox) _state _speaker _body _portrait _replace)
  (declare (ignorable this _state _speaker _body _portrait _replace))
  (let ()
    (block jreturn
        (if _replace
            (progn
            (jm_clear_0 this)))
        (jm_add_1 (JR.lexicalField this 'f_lines) (let ((*JR.enclosingInstance* this)) (GDDialogueBox_Line.jnew_3 _speaker _body _portrait)))
        (setf (JR.lexicalField this 'f_pendingClose) nil)
        (if (and (not (JR.lexicalField this 'f_open)) (or (JR.lexicalField this 'f_openOnAdd) _replace))
            (progn
            (jm_open_1 this _state))
            (if (= (jm_size_0 (JR.lexicalField this 'f_lines)) 1)
            (progn
            (jm_loadLine_0 this)))))))

    
(unless (fboundp 'jm_addChoice_2) (defgeneric jm_addChoice_2 (this p1 p2)))
(defmethod jm_addChoice_2 ((this GDDialogueBox) _id _label)
  (declare (ignorable this _id _label))
  (let ()
    (block jreturn
        (jm_add_1 (JR.lexicalField this 'f_ids) _id)
        (jm_add_1 (JR.lexicalField this 'f_labels) _label)
        (setf (JR.lexicalField this 'f_layoutDirty) t))))

    
(unless (fboundp 'jm_loadLine_0) (defgeneric jm_loadLine_0 (this)))
(defmethod jm_loadLine_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_focused) 0)
        (setf (JR.lexicalField this 'f_revealed) 0.0d0)
        (setf (JR.lexicalField this 'f_layoutDirty) t)
        (if (<= (JR.lexicalField this 'f_speed) 0.0d0)
            (progn
            (jm_skip_0 this))))))

    
(unless (fboundp 'jm_skip_0) (defgeneric jm_skip_0 (this)))
(defmethod jm_skip_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (< (JR.lexicalField this 'f_current) (jm_size_0 (JR.lexicalField this 'f_lines)))
            (progn
            (setf (JR.lexicalField this 'f_revealed) (coerce (jm_length_0 (slot-value (jm_get_1 (JR.lexicalField this 'f_lines) (JR.lexicalField this 'f_current)) 'f_body)) 'double-float)))))))

    
(unless (fboundp 'jm_typing_0) (defgeneric jm_typing_0 (this)))
(defmethod jm_typing_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (and (and (JR.lexicalField this 'f_open) (< (JR.lexicalField this 'f_current) (jm_size_0 (JR.lexicalField this 'f_lines)))) (< (JR.lexicalField this 'f_revealed) (coerce (jm_length_0 (slot-value (jm_get_1 (JR.lexicalField this 'f_lines) (JR.lexicalField this 'f_current)) 'f_body)) 'double-float)))))))

    
(unless (fboundp 'jm_waiting_0) (defgeneric jm_waiting_0 (this)))
(defmethod jm_waiting_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (and (and (and (JR.lexicalField this 'f_open) (not (jm_typing_0 this))) (= (JR.i32 (+ (JR.lexicalField this 'f_current) 1)) (jm_size_0 (JR.lexicalField this 'f_lines)))) (not (jm_isEmpty_0 (JR.lexicalField this 'f_ids))))))))

    
(unless (fboundp 'jm_isOpen_0) (defgeneric jm_isOpen_0 (this)))
(defmethod jm_isOpen_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_open)))))

    
(unless (fboundp 'jm_finished_1) (defgeneric jm_finished_1 (this p1)))
(defmethod jm_finished_1 ((this GDDialogueBox) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (return-from jreturn (= (JR.lexicalField this 'f_finishedFrame) _frame)))))

    
(unless (fboundp 'jm_advanced_1) (defgeneric jm_advanced_1 (this p1)))
(defmethod jm_advanced_1 ((this GDDialogueBox) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (return-from jreturn (= (JR.lexicalField this 'f_advancedFrame) _frame)))))

    
(unless (fboundp 'jm_typed_1) (defgeneric jm_typed_1 (this p1)))
(defmethod jm_typed_1 ((this GDDialogueBox) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (return-from jreturn (= (JR.lexicalField this 'f_typedFrame) _frame)))))

    
(unless (fboundp 'jm_chose_1) (defgeneric jm_chose_1 (this p1)))
(defmethod jm_chose_1 ((this GDDialogueBox) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (return-from jreturn (= (JR.lexicalField this 'f_pickedFrame) _frame)))))

    
(unless (fboundp 'jm_picked_1) (defgeneric jm_picked_1 (this p1)))
(defmethod jm_picked_1 ((this GDDialogueBox) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (return-from jreturn (if (jm_chose_1 this _frame) (JR.lexicalField this 'f_picked) "")))))

    
(unless (fboundp 'jm_focusedChoice_0) (defgeneric jm_focusedChoice_0 (this)))
(defmethod jm_focusedChoice_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (if (jm_waiting_0 this) (jm_get_1 (JR.lexicalField this 'f_ids) (JR.lexicalField this 'f_focused)) "")))))

    
(unless (fboundp 'jm_speaker_0) (defgeneric jm_speaker_0 (this)))
(defmethod jm_speaker_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (if (jm_isEmpty_0 (JR.lexicalField this 'f_lines)) "" (slot-value (jm_get_1 (JR.lexicalField this 'f_lines) (JR.lexicalField this 'f_current)) 'f_speaker))))))

    
(unless (fboundp 'jm_portrait_0) (defgeneric jm_portrait_0 (this)))
(defmethod jm_portrait_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (if (jm_isEmpty_0 (JR.lexicalField this 'f_lines)) "" (slot-value (jm_get_1 (JR.lexicalField this 'f_lines) (JR.lexicalField this 'f_current)) 'f_portrait))))))

    
(unless (fboundp 'jm_lineIndex_0) (defgeneric jm_lineIndex_0 (this)))
(defmethod jm_lineIndex_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_current)))))

    
(unless (fboundp 'jm_lineCount_0) (defgeneric jm_lineCount_0 (this)))
(defmethod jm_lineCount_0 ((this GDDialogueBox))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_size_0 (JR.lexicalField this 'f_lines))))))

    
(unless (fboundp 'jm_advance_1) (defgeneric jm_advance_1 (this p1)))
(defmethod jm_advance_1 ((this GDDialogueBox) _state)
  (declare (ignorable this _state))
  (let ()
    (block jreturn
        (if (or (not (JR.lexicalField this 'f_open)) (jm_isEmpty_0 (JR.lexicalField this 'f_lines)))
            (progn
            (return-from jreturn)))
        (if (jm_typing_0 this)
            (progn
            (jm_skip_0 this))
            (if (jm_waiting_0 this)
            (progn
            (setf (JR.lexicalField this 'f_picked) (jm_get_1 (JR.lexicalField this 'f_ids) (JR.lexicalField this 'f_focused)))
            (setf (JR.lexicalField this 'f_pickedFrame) (jm_frameIndex_0 _state))
            (jm_clear_0 this)
            (setf (JR.lexicalField this 'f_pendingClose) (JR.lexicalField this 'f_closeAtEnd)))
            (if (< (JR.i32 (+ (JR.lexicalField this 'f_current) 1)) (jm_size_0 (JR.lexicalField this 'f_lines)))
            (progn
            (setf (JR.lexicalField this 'f_current) (JR.i32 (+ (JR.lexicalField this 'f_current) 1)))
            (setf (JR.lexicalField this 'f_advancedFrame) (jm_frameIndex_0 _state))
            (jm_loadLine_0 this))
            (progn
            (setf (JR.lexicalField this 'f_finishedFrame) (jm_frameIndex_0 _state))
            (jm_clear_0 this)
            (if (JR.lexicalField this 'f_closeAtEnd)
                (progn
                (jm_close_1 this _state))))))))))

    
(unless (fboundp 'jm_input_2) (defgeneric jm_input_2 (this p1 p2)))
(defmethod jm_input_2 ((this GDDialogueBox) _state _layer)
  (declare (ignorable this _state _layer))
  (let (_frame _before _hit)
  (declare (ignorable _frame _before _hit))
    (block jreturn
        (setf _frame (jm_frameIndex_0 _state))
        (if (or (not (JR.lexicalField this 'f_open)) (= (JR.lexicalField this 'f_inputFrame) _frame))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_inputFrame) _frame)
        (if (JR.lexicalField this 'f_pendingClose)
            (progn
            (jm_close_1 this _state)
            (return-from jreturn)))
        (if (jm_typing_0 this)
            (progn
            (setf _before (JR.i32 (JR.lexicalField this 'f_revealed)))
            (setf (JR.lexicalField this 'f_revealed) (min (jm_length_0 (slot-value (jm_get_1 (JR.lexicalField this 'f_lines) (JR.lexicalField this 'f_current)) 'f_body)) (+ (JR.lexicalField this 'f_revealed) (* (JR.lexicalField this 'f_speed) (slot-value _state 'f_dialogueDelta)))))
            (if (> (JR.i32 (JR.lexicalField this 'f_revealed)) _before)
                (progn
                (setf (JR.lexicalField this 'f_typedFrame) _frame)))))
        (if (or (or (or (not (JR.lexicalField this 'f_controls)) (not (jm_isVisible_0 _layer))) (not (jm_layerVisible_1 _state (slot-value (slot-value _layer 'f_gdObject) 'f_gdLayerName)))) (< (JR.i64 (- _frame (JR.lexicalField this 'f_openedFrame))) 2))
            (progn
            (return-from jreturn)))
        (if (and (JR.lexicalField this 'f_escape) (jm_justPressed_1 _state "Escape"))
            (progn
            (jm_close_1 this _state)
            (return-from jreturn)))
        (if (jm_waiting_0 this)
            (progn
            (if (/= (length (JR.lexicalField this 'f_bounds)) (JR.i32 (+ 2 (JR.i32 (* 4 (jm_size_0 (JR.lexicalField this 'f_ids)))))))
                (progn
                (jm_choiceBounds_2 this (jm_getYP_0 _layer) (JR.tagArray "I" (JR.newArray 0 0)))))
            (setf _hit (jm_titleHit_2 _state _layer (JR.lexicalField this 'f_bounds)))
            (if (>= _hit 0)
                (progn
                (setf (JR.lexicalField this 'f_focused) _hit)
                (jm_advance_1 this _state)
                (return-from jreturn)))
            (if (or (jm_justPressed_1 _state "Up") (jm_justPressed_1 _state "w"))
                (progn
                (setf (JR.lexicalField this 'f_focused) (rem (JR.i32 (- (JR.i32 (+ (JR.lexicalField this 'f_focused) (jm_size_0 (JR.lexicalField this 'f_ids)))) 1)) (jm_size_0 (JR.lexicalField this 'f_ids)))))
                (if (or (jm_justPressed_1 _state "Down") (jm_justPressed_1 _state "s"))
                (progn
                (setf (JR.lexicalField this 'f_focused) (rem (JR.i32 (+ (JR.lexicalField this 'f_focused) 1)) (jm_size_0 (JR.lexicalField this 'f_ids))))))))
            (if (if (JR.lexicalField this 'f_anywhere) (jm_hasDialogueClick_0 _state) (jm_clicked_1 _state _layer))
            (progn
            (jm_advance_1 this _state)
            (return-from jreturn))))
        (if (or (jm_justPressed_1 _state "Space") (jm_justPressed_1 _state "Return"))
            (progn
            (jm_advance_1 this _state))))))

    
(unless (fboundp 'jm_choiceBounds_2) (defgeneric jm_choiceBounds_2 (this p1 p2)))
(defmethod jm_choiceBounds_2 ((this GDDialogueBox) _originY _measured)
  (declare (ignorable this _originY _measured))
  (let (_width _height _margin _h _stack _gap _top _shape _widest _label _w _text _start _i)
  (declare (ignorable _width _height _margin _h _stack _gap _top _shape _widest _label _w _text _start _i))
    (block jreturn
        (setf _width (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_WIDTH)))
        (setf _height (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_HEIGHT)))
        (setf _margin (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_SIDE_MARGIN)))
        (setf _h (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_BUTTON_HEIGHT)))
        (setf _stack (JR.i32 (- (JR.i32 (* (jm_size_0 (JR.lexicalField this 'f_ids)) (JR.i32 (+ _h (JR.lexicalField this 'f_spacing))))) (JR.lexicalField this 'f_spacing))))
        (setf _gap (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_GAP)))
        (setf _top (if (>= _originY (JR.i32 (+ (JR.i32 (+ _stack _gap)) 8))) (JR.i32 (- (JR.i32 (- _stack)) _gap)) (JR.i32 (+ _height _gap))))
        (setf _shape (JR.tagArray "I" (JR.newArray 0 (JR.i32 (+ 2 (JR.i32 (* 4 (jm_size_0 (JR.lexicalField this 'f_ids)))))))))
        (setf (aref _shape 0) _width)
        (setf (aref _shape 1) _height)
        (setf _widest 0)
        (let* ((jitems _measured) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_label (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (setf _widest (max _widest _label)))))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_ids))) do
                (block jcontinue
            (setf _w (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_BUTTON_WIDTH)))
            (if (and (< _i (length _measured)) (JR.startsWith (JR.lexicalField this 'f_widthMode) "Fit to"))
                (progn
                (setf _text (if (equal (JR.lexicalField this 'f_widthMode) "Fit to each label") (aref _measured _i) _widest))
                (setf _w (min (JR.i32 (- _width (JR.i32 (* 2 _margin)))) (max (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_MINIMUM_WIDTH)) (JR.i32 (+ _text _h)))))))
            (setf _start (JR.i32 (+ 2 (JR.i32 (* _i 4)))))
            (setf (aref _shape _start) (JR.i32 (- (JR.i32 (- _width _margin)) _w)))
            (setf (aref _shape (JR.i32 (+ _start 1))) (JR.i32 (+ _top (JR.i32 (* _i (JR.i32 (+ _h (JR.lexicalField this 'f_spacing))))))))
            (setf (aref _shape (JR.i32 (+ _start 2))) _w)
            (setf (aref _shape (JR.i32 (+ _start 3))) _h))
                (setf _i (JR.i32 (+ _i 1))))))
        (setf (JR.lexicalField this 'f_bounds) _shape))))

    
(unless (fboundp 'jm_layoutBodyText_3) (defgeneric jm_layoutBodyText_3 (this p1 p2 p3)))
(defmethod jm_layoutBodyText_3 ((this GDDialogueBox) _text _font _width)
  (declare (ignorable this _text _font _width))
  (let (_first _end _space)
  (declare (ignorable _first _end _space))
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_starts))
        (jm_clear_0 (JR.lexicalField this 'f_ends))
        (setf _first 0)
        (block jbreak (loop while (< _first (length _text)) do
                (block jcontinue
            (setf _end _first)
            (setf _space (JR.i32 (- 1)))
            (block jbreak (loop while (and (< _end (length _text)) (not (eq (JR.charAt _text _end) 10))) do
                    (block jcontinue
                (if (and (> _end _first) (> (jm_stringWidth_1 _font (JR.substring _text _first (JR.i32 (+ _end 1)))) _width))
                    (progn
                    (return-from jbreak)))
                (if (eq (JR.charAt _text _end) (char-code #\ ))
                    (progn
                    (setf _space _end)))
                (setf _end (JR.i32 (+ _end 1))))))
            (if (and (and (< _end (length _text)) (not (eq (JR.charAt _text _end) 10))) (> _space _first))
                (progn
                (setf _end _space)))
            (jm_add_1 (JR.lexicalField this 'f_starts) _first)
            (jm_add_1 (JR.lexicalField this 'f_ends) _end)
            (setf _first _end)
            (block jbreak (loop while (and (< _first (length _text)) (eq (JR.charAt _text _first) (char-code #\ ))) do
                    (block jcontinue
                (setf _first (JR.i32 (+ _first 1))))))
            (if (and (< _first (length _text)) (eq (JR.charAt _text _first) 10))
                (progn
                (setf _first (JR.i32 (+ _first 1)))))))))))

    
(unless (fboundp 'jm_paint_5) (defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paint_5 ((this GDDialogueBox) _graphics _x _y _width _height)
  (declare (ignorable this _graphics _x _y _width _height))
  (let (_line _previous _color _sx _sy _hasPortrait _left _textWidth _top _accent _normal _bold _widths _i _plate _inset _size _start _end _bx _by _w _h)
  (declare (ignorable _line _previous _color _sx _sy _hasPortrait _left _textWidth _top _accent _normal _bold _widths _i _plate _inset _size _start _end _bx _by _w _h))
    (block jreturn
        (if (or (or (or (not (JR.lexicalField this 'f_open)) (jm_isEmpty_0 (JR.lexicalField this 'f_lines))) (<= _width 0)) (<= _height 0))
            (progn
            (return-from jreturn)))
        (setf _line (jm_get_1 (JR.lexicalField this 'f_lines) (JR.lexicalField this 'f_current)))
        (setf _previous (jm_getFont_0 _graphics))
        (setf _color (jm_getColor_0 _graphics))
        (setf _sx (/ (coerce _width 'double-float) (coerce (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_WIDTH)) 'double-float)))
        (setf _sy (/ (coerce _height 'double-float) (coerce (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_HEIGHT)) 'double-float)))
        (setf _hasPortrait (and (and (JR.lexicalField this 'f_portrait) (not (jm_isEmpty_0 (slot-value _line 'f_portrait)))) (< (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_FULL_LEFT)) (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_BODY_LEFT)))))
        (setf _left (if _hasPortrait (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_BODY_LEFT)) (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_FULL_LEFT))))
        (setf _textWidth (max 1 (JR.i32 (* (coerce (JR.i32 (- (JR.i32 (+ (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_BODY_WIDTH)) (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_BODY_LEFT)))) _left)) 'double-float) _sx))))
        (setf _top (JR.i32 (+ _y (JR.i32 (* (coerce (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_BODY_TOP)) 'double-float) _sy)))))
        (setf _accent (if (> (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_WIDTH)) 800) #x296451 #x246181))
        (unwind-protect (progn
            (setf _normal (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) (max 10 (JR.idiv _height 11))))
            (setf _bold (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_BOLD) (max 10 (JR.idiv _height 11))))
            (if (JR.lexicalField this 'f_layoutDirty)
                (progn
                (jm_layoutBodyText_3 this (slot-value _line 'f_body) _normal _textWidth)
                (setf _widths (JR.tagArray "I" (JR.newArray 0 (jm_size_0 (JR.lexicalField this 'f_labels)))))
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (length _widths)) do
                        (block jcontinue
                    (setf (aref _widths _i) (JR.i32 (fceiling (/ (coerce (jm_stringWidth_1 _bold (jm_get_1 (JR.lexicalField this 'f_labels) _i)) 'double-float) _sx)))))
                        (setf _i (JR.i32 (+ _i 1))))))
                (jm_choiceBounds_2 this (JR.i32 (/ (coerce _y 'double-float) _sy)) _widths)
                (setf (JR.lexicalField this 'f_layoutDirty) nil)))
            (GDSettingsDialog.jm_box_6 _graphics _x (JR.i32 (+ _y (JR.idiv _height 8))) _width (JR.idiv (JR.i32 (* _height 7)) 8) _accent)
            (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x 4)) (JR.i32 (+ (JR.i32 (+ _y (JR.idiv _height 8))) 4)) (JR.i32 (- _width 8)) (JR.i32 (- (JR.idiv (JR.i32 (* _height 7)) 8) 8)) #x162338)
            (jm_setFont_1 _graphics _bold)
            (if (not (jm_isEmpty_0 (slot-value _line 'f_speaker)))
                (progn
                (setf _plate (min (JR.idiv (JR.i32 (* _width 4)) 5) (max (JR.idiv _width 4) (JR.i32 (+ (jm_stringWidth_1 _bold (slot-value _line 'f_speaker)) 40)))))
                (GDSettingsDialog.jm_box_6 _graphics (JR.i32 (+ _x (JR.idiv _width 16))) _y _plate (JR.idiv _height 4) _accent)
                (GDSettingsDialog.jm_center_4 _graphics (slot-value _line 'f_speaker) (JR.i32 (+ (JR.i32 (+ _x (JR.idiv _width 16))) (JR.idiv _plate 2))) (JR.i32 (+ _y (JR.idiv _height 8))))))
            (if _hasPortrait
                (progn
                (setf _inset (JR.i32 (+ _x (JR.i32 (* (coerce (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_FULL_LEFT)) 'double-float) _sx)))))
                (setf _size (JR.i32 (- (JR.i32 (* (coerce (JR.i32 (- _left (aref (JR.lexicalField this 'f_style) (GDDialogueBox.jstatic_FULL_LEFT)))) 'double-float) _sx)) 14)))
                (GDSettingsDialog.jm_box_6 _graphics _inset _top _size _size _accent)
                (GDSettingsDialog.jm_center_4 _graphics (slot-value _line 'f_portrait) (JR.i32 (+ _inset (JR.idiv _size 2))) (JR.i32 (+ _top (JR.idiv _size 2))))))
            (jm_setFont_1 _graphics _normal)
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_starts))) do
                    (block jcontinue
                (setf _start (jm_get_1 (JR.lexicalField this 'f_starts) _i))
                (setf _end (min (jm_get_1 (JR.lexicalField this 'f_ends) _i) (JR.i32 (JR.lexicalField this 'f_revealed))))
                (if (<= _end _start)
                    (progn
                    (return-from jcontinue)))
                (GDSettingsDialog.jm_text_5 _graphics (jm_substring_2 (slot-value _line 'f_body) _start _end) (JR.i32 (+ _x (JR.i32 (* (coerce _left 'double-float) _sx)))) (JR.i32 (+ (JR.i32 (+ _top (JR.i32 (* _i (jm_getHeight_0 _normal))))) (JR.idiv (jm_getHeight_0 _normal) 2))) #xffffff))
                    (setf _i (JR.i32 (+ _i 1))))))
            (if (jm_waiting_0 this)
                (progn
                (jm_setFont_1 _graphics _bold)
                (progn
                    (setf _i 0)
                    (block jbreak (loop while (< _i (jm_size_0 (JR.lexicalField this 'f_ids))) do
                        (block jcontinue
                    (setf _start (JR.i32 (+ 2 (JR.i32 (* 4 _i)))))
                    (setf _bx (JR.i32 (+ _x (JR.i32 (* (coerce (aref (JR.lexicalField this 'f_bounds) _start) 'double-float) _sx)))))
                    (setf _by (JR.i32 (+ _y (JR.i32 (* (coerce (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _start 1))) 'double-float) _sy)))))
                    (setf _w (JR.i32 (* (coerce (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _start 2))) 'double-float) _sx)))
                    (setf _h (JR.i32 (* (coerce (aref (JR.lexicalField this 'f_bounds) (JR.i32 (+ _start 3))) 'double-float) _sy)))
                    (GDSettingsDialog.jm_box_6 _graphics _bx _by _w _h (if (= _i (JR.lexicalField this 'f_focused)) #x8c5b26 _accent))
                    (GDSettingsDialog.jm_center_4 _graphics (jm_get_1 (JR.lexicalField this 'f_labels) _i) (JR.i32 (+ _bx (JR.idiv _w 2))) (JR.i32 (+ _by (JR.idiv _h 2)))))
                        (setf _i (JR.i32 (+ _i 1)))))))
                (if (not (jm_typing_0 this))
                (progn
                (GDSettingsDialog.jm_text_5 _graphics ">" (JR.i32 (- (JR.i32 (+ _x _width)) 46)) (JR.i32 (- (JR.i32 (+ _y _height)) 34)) #xffdc84)))))
            (progn
            (jm_setFont_1 _graphics _previous)
            (jm_setColor_1 _graphics _color))))))


(JR.classPackage "GDDialogueBox" "org.allbinary.game.canvas")

