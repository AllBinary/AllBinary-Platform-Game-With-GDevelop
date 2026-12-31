;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Grid and map buttons use the authored tile order, including snake layouts. 
(defclass GDLevelSelector (JObject)
  ((f_positions :initform nil)
   (f_total :initform 0)
   (f_slots :initform 0)
   (f_atlas :initform nil)
   (f_showStars :initform nil)
   (f_stars :initform nil)
   (f_unlocked :initform 0)
   (f_chosen :initform 0)
   (f_page :initform 0)))

(defvar GDLevelSelector.jcell_NONE :jnone)
(defun GDLevelSelector.jstatic_NONE ()
  (when (eq GDLevelSelector.jcell_NONE :jnone) (setf GDLevelSelector.jcell_NONE (GDLevelSelector.jnew_0)))
  GDLevelSelector.jcell_NONE)
(defun (setf GDLevelSelector.jstatic_NONE) (value) (setf GDLevelSelector.jcell_NONE value))

    
(defun GDLevelSelector.jnew_0 ()
  (let ((this (make-instance 'GDLevelSelector)))
    (GDLevelSelector.jinit_0 this)
    this))

(defun GDLevelSelector.jinit_0 (this)
  (declare (ignorable this))
    
    
    
    
    
    (setf (slot-value this 'f_stars) (JR.newArray nil 0))
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_positions) (JR.tagArray "I" (JR.newArray 0 0)))
        (setf (JR.lexicalField this 'f_total) 0)
        (setf (JR.lexicalField this 'f_slots) 0)
        (setf (JR.lexicalField this 'f_atlas) (JR.newArray nil 0))
        (setf (JR.lexicalField this 'f_showStars) nil)))
  this)

    
(defun GDLevelSelector.jnew_5 (_resource _count _available _showStars _positions)
  (declare (ignorable _resource _count _available _showStars _positions))
  (let ((this (make-instance 'GDLevelSelector)))
    (GDLevelSelector.jinit_5 this _resource _count _available _showStars _positions)
    this))

(defun GDLevelSelector.jinit_5 (this _resource _count _available _showStars _positions)
  (declare (ignorable this _resource _count _available _showStars _positions))
    
    
    
    
    
    (setf (slot-value this 'f_stars) (JR.newArray nil 0))
    
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_positions) _positions)
        (setf (JR.lexicalField this 'f_total) _count)
        (setf (JR.lexicalField this 'f_unlocked) _available)
        (setf (JR.lexicalField this 'f_slots) (JR.i32 (- (JR.idiv (length _positions) 2) 3)))
        (setf (JR.lexicalField this 'f_showStars) _showStars)
        (setf (JR.lexicalField this 'f_atlas) (vector (GDWorldImage.jm_load_1 _resource)))))
  this)

    
(unless (fboundp 'jm_setStars_1) (defgeneric jm_setStars_1 (this p1)))
(defmethod jm_setStars_1 ((this GDLevelSelector) _values)
  (declare (ignorable this _values))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_stars) _values))))

    
(unless (fboundp 'jm_goToLevel_1) (defgeneric jm_goToLevel_1 (this p1)))
(defmethod jm_goToLevel_1 ((this GDLevelSelector) _level)
  (declare (ignorable this _level))
  (let ()
    (block jreturn
        (if (> (JR.lexicalField this 'f_slots) 0)
            (progn
            (setf (JR.lexicalField this 'f_page) (JR.idiv (max 0 (JR.i32 (- (min _level (JR.lexicalField this 'f_total)) 1))) (JR.lexicalField this 'f_slots))))))))

    
(unless (fboundp 'jm_click_2) (defgeneric jm_click_2 (this p1 p2)))
(defmethod jm_click_2 ((this GDLevelSelector) _x _y)
  (declare (ignorable this _x _y))
  (let (_dx _dy _size _level _i)
  (declare (ignorable _dx _dy _size _level _i))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (JR.i32 (+ (JR.lexicalField this 'f_slots) 2))) do
                (block jcontinue
            (setf _dx (JR.i32 (- _x (aref (JR.lexicalField this 'f_positions) (JR.i32 (* _i 2))))))
            (setf _dy (JR.i32 (- _y (aref (JR.lexicalField this 'f_positions) (JR.i32 (+ (JR.i32 (* _i 2)) 1))))))
            (setf _size (if (< _i (JR.lexicalField this 'f_slots)) 96 64))
            (if (or (or (or (< _dx 0) (< _dy 0)) (>= _dx _size)) (>= _dy _size))
                (progn
                (return-from jcontinue)))
            (if (= _i (JR.lexicalField this 'f_slots))
                (progn
                (setf (JR.lexicalField this 'f_page) (max 0 (JR.i32 (- (JR.lexicalField this 'f_page) 1)))))
                (if (> _i (JR.lexicalField this 'f_slots))
                (progn
                (if (< (JR.i32 (* (JR.i32 (+ (JR.lexicalField this 'f_page) 1)) (JR.lexicalField this 'f_slots))) (JR.lexicalField this 'f_total))
                    (progn
                    (setf (JR.lexicalField this 'f_page) (JR.i32 (+ (JR.lexicalField this 'f_page) 1))))))
                (progn
                (setf _level (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.lexicalField this 'f_page) (JR.lexicalField this 'f_slots))) _i)) 1)))
                (if (and (<= _level (JR.lexicalField this 'f_unlocked)) (<= _level (JR.lexicalField this 'f_total)))
                    (progn
                    (setf (JR.lexicalField this 'f_chosen) _level))))))
            (return-from jreturn))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_region_6) (defgeneric jm_region_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_region_6 ((this GDLevelSelector) _graphics _index _width _height _x _y)
  (declare (ignorable this _graphics _index _width _height _x _y))
  (let ()
    (block jreturn
        (jm_drawRegion_9 _graphics (aref (JR.lexicalField this 'f_atlas) 0) (JR.i32 (* (rem _index 10) 96)) (JR.i32 (* (JR.idiv _index 10) 96)) _width _height 0 _x _y (logior (Graphics.jstatic_TOP) (Graphics.jstatic_LEFT))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDLevelSelector) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_level _left _top _score _i _offset)
  (declare (ignorable _level _left _top _score _i _offset))
    (block jreturn
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (JR.lexicalField this 'f_slots)) do
                (block jcontinue
            (setf _level (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.lexicalField this 'f_page) (JR.lexicalField this 'f_slots))) _i)) 1)))
            (if (> _level (JR.lexicalField this 'f_total))
                (progn
                (return-from jbreak)))
            (setf _left (JR.i32 (+ _x (aref (JR.lexicalField this 'f_positions) (JR.i32 (* 2 _i))))))
            (setf _top (JR.i32 (+ _y (aref (JR.lexicalField this 'f_positions) (JR.i32 (+ (JR.i32 (* 2 _i)) 1))))))
            (jm_region_6 this _graphics (if (<= _level (JR.lexicalField this 'f_unlocked)) _level 0) 96 96 _left _top)
            (if (JR.lexicalField this 'f_showStars)
                (progn
                (setf _score (if (and (<= _level (length (JR.lexicalField this 'f_stars))) (numberp (aref (JR.lexicalField this 'f_stars) (JR.i32 (- _level 1))))) (jm_intValue_0 (aref (JR.lexicalField this 'f_stars) (JR.i32 (- _level 1)))) 0))
                (jm_region_6 this _graphics (JR.i32 (+ (JR.i32 (+ (JR.lexicalField this 'f_total) 1)) (max 0 (min 3 _score)))) 91 35 (JR.i32 (+ _left 2)) (JR.i32 (+ _top 98))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (if (> (JR.lexicalField this 'f_total) (JR.lexicalField this 'f_slots))
            (progn
            (jm_region_6 this _graphics (JR.i32 (+ (JR.i32 (+ (JR.lexicalField this 'f_total) 7)) (JR.lexicalField this 'f_page))) 96 40 (JR.i32 (+ _x (aref (JR.lexicalField this 'f_positions) (JR.i32 (- (length (JR.lexicalField this 'f_positions)) 2))))) (JR.i32 (+ _y (aref (JR.lexicalField this 'f_positions) (JR.i32 (- (length (JR.lexicalField this 'f_positions)) 1))))))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i 2) do
                    (block jcontinue
                (setf _offset (JR.i32 (* 2 (JR.i32 (+ (JR.lexicalField this 'f_slots) _i)))))
                (jm_region_6 this _graphics (JR.i32 (+ (JR.i32 (+ (JR.lexicalField this 'f_total) 5)) _i)) 64 64 (JR.i32 (+ _x (aref (JR.lexicalField this 'f_positions) _offset))) (JR.i32 (+ _y (aref (JR.lexicalField this 'f_positions) (JR.i32 (+ _offset 1)))))))
                    (setf _i (JR.i32 (+ _i 1)))))))))))


(JR.classPackage "GDLevelSelector" "org.allbinary.game.layer")

