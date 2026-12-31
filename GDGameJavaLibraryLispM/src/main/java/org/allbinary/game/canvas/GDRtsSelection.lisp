;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Tracks the drag preview independently of the committed selection. 
(defclass GDRtsSelection (JObject)
  ((f_selected :initform nil)
   (f_preview :initform nil)
   (f_startX :initform 0)
   (f_startY :initform 0)
   (f_dragging :initform nil)
   (f_additive :initform nil)
   (f_subtractive :initform nil)))

(defun GDRtsSelection.jnew_0 ()
  (let ((this (make-instance 'GDRtsSelection)))
    (GDRtsSelection.jinit_0 this)
    this))

(defun GDRtsSelection.jinit_0 (this)
    (setf (slot-value this 'f_selected) (HashSet.jnew_0))
    (setf (slot-value this 'f_preview) (HashSet.jnew_0))
    
    
    
    
    
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDRtsSelection))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_selected))
        (jm_clear_0 (JR.lexicalField this 'f_preview))
        (setf (JR.lexicalField this 'f_dragging) nil))))

    
(unless (fboundp 'jm_contains_2) (defgeneric jm_contains_2 (this p1 p2)))
(defmethod jm_contains_2 ((this GDRtsSelection) _unit _pending)
  (declare (ignorable this _unit _pending))
  (let ()
    (block jreturn
        (return-from jreturn (jm_contains_1 (if _pending (JR.lexicalField this 'f_preview) (JR.lexicalField this 'f_selected)) _unit)))))

    
(unless (fboundp 'jm_update_9) (defgeneric jm_update_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(defmethod jm_update_9 ((this GDRtsSelection) _state _units _painter _x _y _button _add _subtract _color)
  (declare (ignorable this _state _units _painter _x _y _button _add _subtract _color))
  (let (_pressed _left _right _top _bottom _box _anyType _centerX _centerY _contains _unit)
  (declare (ignorable _pressed _left _right _top _bottom _box _anyType _centerX _centerY _contains _unit))
    (block jreturn
        (jm_beginFrame_0 (jm_control_0 _painter))
        (setf _pressed (jm_pointerDown_1 _state _button))
        (if (and _pressed (not (JR.lexicalField this 'f_dragging)))
            (progn
            (setf (JR.lexicalField this 'f_dragging) t)
            (setf (JR.lexicalField this 'f_startX) _x)
            (setf (JR.lexicalField this 'f_startY) _y)
            (setf (JR.lexicalField this 'f_additive) (jm_held_1 _state _add))
            (setf (JR.lexicalField this 'f_subtractive) (jm_held_1 _state _subtract))
            (if (and (not (JR.lexicalField this 'f_additive)) (not (JR.lexicalField this 'f_subtractive)))
                (progn
                (jm_clear_0 (JR.lexicalField this 'f_selected))))))
        (if (not (JR.lexicalField this 'f_dragging))
            (progn
            (return-from jreturn)))
        (setf _left (min (JR.lexicalField this 'f_startX) _x))
        (setf _right (max (JR.lexicalField this 'f_startX) _x))
        (setf _top (min (JR.lexicalField this 'f_startY) _y))
        (setf _bottom (max (JR.lexicalField this 'f_startY) _y))
        (setf _box (and (/= _left _right) (/= _top _bottom)))
        (if (and _pressed _box)
            (progn
            (jm_rectangle_5 (jm_control_0 _painter) _left _top _right _bottom _color)))
        (jm_clear_0 (JR.lexicalField this 'f_preview))
        (let* ((jitems _units) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_unit (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (jm_isDestroyed_0 _unit)
                (progn
                (jm_remove_1 (JR.lexicalField this 'f_selected) _unit)
                (return-from jcontinue)))
            (setf _anyType (slot-value _unit 'f_gdObject))
            (setf _centerX (JR.i32 (- (jm_CenterX_0 _anyType) (jm_spriteOriginX_0 _unit))))
            (setf _centerY (JR.i32 (- (jm_CenterY_0 _anyType) (jm_spriteOriginY_0 _unit))))
            (setf _contains (if _box (and (and (and (>= _centerX _left) (<= _centerX _right)) (>= _centerY _top)) (<= _centerY _bottom)) (jm_pathContains_2 _unit _x _y)))
            (if _contains
                (progn
                (jm_add_1 (JR.lexicalField this 'f_preview) _unit))))))))
        (if (not _pressed)
            (progn
            (if (JR.lexicalField this 'f_subtractive)
                (progn
                (jm_removeAll_1 (JR.lexicalField this 'f_selected) (JR.lexicalField this 'f_preview)))
                (progn
                (jm_addAll_1 (JR.lexicalField this 'f_selected) (JR.lexicalField this 'f_preview))))
            (jm_clear_0 (JR.lexicalField this 'f_preview))
            (setf (JR.lexicalField this 'f_dragging) nil))))))


(JR.classPackage "GDRtsSelection" "org.allbinary.game.canvas")

