;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Picks are scoped by the generated condition/action IDs, including parent event picks. 
(defclass GDInstanceSelection (JObject)
  ((f_members :initform nil)))

(defun GDInstanceSelection.jnew_0 ()
  (let ((this (make-instance 'GDInstanceSelection)))
    (GDInstanceSelection.jinit_0 this)
    this))

(defun GDInstanceSelection.jinit_0 (this)
    (setf (slot-value this 'f_members) (IdentityHashMap.jnew_0))
  this)

    
(unless (fboundp 'jm_reset_0) (defgeneric jm_reset_0 (this)))
(defmethod jm_reset_0 ((this GDInstanceSelection))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_members)))))

    
(unless (fboundp 'jm_include_1) (defgeneric jm_include_1 (this p1)))
(defmethod jm_include_1 ((this GDInstanceSelection) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_members) _layer t))))

    
(unless (fboundp 'jm_includes_1) (defgeneric jm_includes_1 (this p1)))
(defmethod jm_includes_1 ((this GDInstanceSelection) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (return-from jreturn (jm_equals_1 t (jm_get_1 (JR.lexicalField this 'f_members) _layer))))))

    
(unless (fboundp 'jm_consider_1) (defgeneric jm_consider_1 (this p1)))
(defmethod jm_consider_1 ((this GDInstanceSelection) _layer)
  (declare (ignorable this _layer))
  (let ()
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_members) _layer))
            (progn
            (jm_put_2 (JR.lexicalField this 'f_members) _layer nil))))))

    
(unless (fboundp 'jm_restrict_1) (defgeneric jm_restrict_1 (this p1)))
(defmethod jm_restrict_1 ((this GDInstanceSelection) _layers)
  (declare (ignorable this _layers))
  (let (_layer _i)
  (declare (ignorable _layer _i))
    (block jreturn
        (progn
            (setf _i (JR.i32 (- (jm_size_0 _layers) 1)))
            (block jbreak (loop while (>= _i 0) do
                (block jcontinue
            (setf _layer (jm_get_1 _layers _i))
            (if (jm_equals_1 nil (jm_get_1 (JR.lexicalField this 'f_members) _layer))
                (progn
                (jm_remove_1 _layers _i))))
                (setf _i (JR.i32 (- _i 1)))))))))

    
(unless (fboundp 'jm_choose_2) (defgeneric jm_choose_2 (this p1 p2)))
(defmethod jm_choose_2 ((this GDInstanceSelection) _layers _random)
  (declare (ignorable this _layers _random))
  (let (_live _layer _index)
  (declare (ignorable _live _layer _index))
    (block jreturn
        (setf _live 0)
        (let* ((jitems _layers) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_consider_1 this _layer)
            (if (not (jm_isDestroyed_0 _layer))
                (progn
                (setf _live (JR.i32 (+ _live 1))))))))))
        (if (= _live 0)
            (progn
            (return-from jreturn nil)))
        (setf _index (jm_nextInt_1 _random _live))
        (let* ((jitems _layers) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (and (not (jm_isDestroyed_0 _layer)) (= (prog1 _index (setf _index (JR.i32 (- _index 1)))) 0))
                (progn
                (jm_include_1 this _layer)
                (return-from jreturn t))))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_facing_4) (defgeneric jm_facing_4 (this p1 p2 p3 p4)))
(defmethod jm_facing_4 ((this GDInstanceSelection) _subjects _targets _tolerance _inverted)
  (declare (ignorable this _subjects _targets _tolerance _inverted))
  (let (_matched _layer _subject _x _y _any _target _dx _dy _angle _delta _second _first)
  (declare (ignorable _matched _layer _subject _x _y _any _target _dx _dy _angle _delta _second _first))
    (block jreturn
        (setf _matched nil)
        (if (not _inverted)
            (progn
            (let* ((jitems _targets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_layer (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_consider_1 this _layer))))))))
        (let* ((jitems _subjects) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_first (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_consider_1 this _first)
            (if (jm_isDestroyed_0 _first)
                (progn
                (return-from jcontinue)))
            (setf _subject (slot-value _first 'f_gdObject))
            (setf _x (+ (coerce (jm_X_0 _subject) 'double-float) (* (coerce (slot-value _subject 'f_width) 'double-float) 0.5d0)))
            (setf _y (+ (coerce (jm_Y_0 _subject) 'double-float) (* (coerce (slot-value _subject 'f_height) 'double-float) 0.5d0)))
            (setf _any nil)
            (let* ((jitems _targets) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_second (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (if (or (eq _first _second) (jm_isDestroyed_0 _second))
                    (progn
                    (return-from jcontinue)))
                (setf _target (slot-value _second 'f_gdObject))
                (setf _dx (- (+ (coerce (jm_X_0 _target) 'double-float) (* (coerce (slot-value _target 'f_width) 'double-float) 0.5d0)) _x))
                (setf _dy (- (+ (coerce (jm_Y_0 _target) 'double-float) (* (coerce (slot-value _target 'f_height) 'double-float) 0.5d0)) _y))
                (setf _angle (JR.toDegrees (atan _dy _dx)))
                (setf _delta (JR.IEEEremainder (- (coerce (jm_Angle_0 _subject) 'double-float) _angle) 360.0d0))
                (if (<= (abs _delta) (* _tolerance 0.5d0))
                    (progn
                    (setf _any t)
                    (if (not _inverted)
                        (progn
                        (jm_include_1 this _second))))))))))
            (if (not (eq _any _inverted))
                (progn
                (jm_include_1 this _first)
                (setf _matched t))))))))
        (return-from jreturn _matched))))


(JR.classPackage "GDInstanceSelection" "org.allbinary.game.canvas")

