;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Scene-local 2D simplex noise for procedural terrain expressions. 
(defclass GDNoise2D (JObject)
  ((f_permutation :initform nil)
   (f_seed :initform 0)))

(defvar GDNoise2D.jcell_SKEW :jnone)
(defun GDNoise2D.jstatic_SKEW ()
  (when (eq GDNoise2D.jcell_SKEW :jnone) (setf GDNoise2D.jcell_SKEW (/ (- (sqrt 3) 1.0d0) 2.0d0)))
  GDNoise2D.jcell_SKEW)
(defun (setf GDNoise2D.jstatic_SKEW) (value) (setf GDNoise2D.jcell_SKEW value))

(defvar GDNoise2D.jcell_UNSKEW :jnone)
(defun GDNoise2D.jstatic_UNSKEW ()
  (when (eq GDNoise2D.jcell_UNSKEW :jnone) (setf GDNoise2D.jcell_UNSKEW (/ (- 3.0d0 (sqrt 3)) 6.0d0)))
  GDNoise2D.jcell_UNSKEW)
(defun (setf GDNoise2D.jstatic_UNSKEW) (value) (setf GDNoise2D.jcell_UNSKEW value))

(defvar GDNoise2D.jcell_X :jnone)
(defun GDNoise2D.jstatic_X ()
  (when (eq GDNoise2D.jcell_X :jnone) (setf GDNoise2D.jcell_X (vector 1 (JR.i32 (- 1)) 1 (JR.i32 (- 1)) 1 (JR.i32 (- 1)) 1 (JR.i32 (- 1)) 0 0 0 0)))
  GDNoise2D.jcell_X)
(defun (setf GDNoise2D.jstatic_X) (value) (setf GDNoise2D.jcell_X value))

(defvar GDNoise2D.jcell_Y :jnone)
(defun GDNoise2D.jstatic_Y ()
  (when (eq GDNoise2D.jcell_Y :jnone) (setf GDNoise2D.jcell_Y (vector 1 1 (JR.i32 (- 1)) (JR.i32 (- 1)) 0 0 0 0 1 (JR.i32 (- 1)) 1 (JR.i32 (- 1)))))
  GDNoise2D.jcell_Y)
(defun (setf GDNoise2D.jstatic_Y) (value) (setf GDNoise2D.jcell_Y value))

    
(defun GDNoise2D.jnew_0 ()
  (let ((this (make-instance 'GDNoise2D)))
    (GDNoise2D.jinit_0 this)
    this))

(defun GDNoise2D.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_permutation) (JR.tagArray "I" (JR.newArray 0 256)))
    
  (let ()
    (block jreturn
        (jm_setSeed_1 this 0)))
  this)

    
(unless (fboundp 'jm_seed_0) (defgeneric jm_seed_0 (this)))
(defmethod jm_seed_0 ((this GDNoise2D))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_seed)))))

    
(unless (fboundp 'jm_setSeed_1) (defgeneric jm_setSeed_1 (this p1)))
(defmethod jm_setSeed_1 ((this GDNoise2D) _seed)
  (declare (ignorable this _seed))
  (let (_random _j _i)
  (declare (ignorable _random _j _i))
    (block jreturn
        (setf (JR.lexicalField this 'f_seed) _seed)
        (setf _random (Random.jnew_1 _seed))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_permutation))) do
                (block jcontinue
            (setf _j (jm_nextInt_1 _random (JR.i32 (+ _i 1))))
            (setf (aref (JR.lexicalField this 'f_permutation) _i) (aref (JR.lexicalField this 'f_permutation) _j))
            (setf (aref (JR.lexicalField this 'f_permutation) _j) _i))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_contribution_4) (defgeneric jm_contribution_4 (this p1 p2 p3 p4)))
(defmethod jm_contribution_4 ((this GDNoise2D) _i _j _x _y)
  (declare (ignorable this _i _j _x _y))
  (let (_weight _gradient _square)
  (declare (ignorable _weight _gradient _square))
    (block jreturn
        (setf _weight (- (- 0.5d0 (* _x _x)) (* _y _y)))
        (if (<= _weight 0.0d0)
            (progn
            (return-from jreturn 0.0d0)))
        (setf _gradient (rem (aref (JR.lexicalField this 'f_permutation) (logand (JR.i32 (+ _i (aref (JR.lexicalField this 'f_permutation) (logand _j 255)))) 255)) (length (GDNoise2D.jstatic_X))))
        (setf _square (* _weight _weight))
        (return-from jreturn (* (* _square _square) (JR.i32 (+ (* _x (aref (GDNoise2D.jstatic_X) _gradient)) (* _y (aref (GDNoise2D.jstatic_Y) _gradient)))))))))

    
(unless (fboundp 'jm_value_2) (defgeneric jm_value_2 (this p1 p2)))
(defmethod jm_value_2 ((this GDNoise2D) _x _y)
  (declare (ignorable this _x _y))
  (let (_skew _i _j _unskew _a _b _stepX _stepY _far _total)
  (declare (ignorable _skew _i _j _unskew _a _b _stepX _stepY _far _total))
    (block jreturn
        (setf _skew (* (+ _x _y) (GDNoise2D.jstatic_SKEW)))
        (setf _i (JR.i32 (ffloor (+ _x _skew))))
        (setf _j (JR.i32 (ffloor (+ _y _skew))))
        (setf _unskew (* (coerce (JR.i32 (+ _i _j)) 'double-float) (GDNoise2D.jstatic_UNSKEW)))
        (setf _a (+ (- _x (coerce _i 'double-float)) _unskew))
        (setf _b (+ (- _y (coerce _j 'double-float)) _unskew))
        (setf _stepX (if (> _a _b) 1 0))
        (setf _stepY (JR.i32 (- 1 _stepX)))
        (setf _far (- (* 2.0d0 (GDNoise2D.jstatic_UNSKEW)) 1.0d0))
        (setf _total (+ (+ (jm_contribution_4 this _i _j _a _b) (jm_contribution_4 this (JR.i32 (+ _i _stepX)) (JR.i32 (+ _j _stepY)) (+ (- _a (coerce _stepX 'double-float)) (GDNoise2D.jstatic_UNSKEW)) (+ (- _b (coerce _stepY 'double-float)) (GDNoise2D.jstatic_UNSKEW)))) (jm_contribution_4 this (JR.i32 (+ _i 1)) (JR.i32 (+ _j 1)) (+ _a _far) (+ _b _far))))
        (return-from jreturn (max (- 1.0d0) (min 1.0d0 (* 70.0d0 _total)))))))


(JR.classPackage "GDNoise2D" "org.allbinary.game.canvas")

