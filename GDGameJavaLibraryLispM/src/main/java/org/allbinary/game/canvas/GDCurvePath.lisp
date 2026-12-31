;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Local cubic SVG tracks sampled by arc length for the SpeedPathMovement behavior. 
(defclass GDCurvePath (JObject)
  ((f_paths :initform nil)
   (f_motions :initform nil)))

(defclass GDCurvePath_Track (JObject)
  ((f_points :initform nil)
   (f_length :initform 0.0d0)
   (f_x :initform 0.0d0)
   (f_y :initform 0.0d0)
   (f_cx :initform 0.0d0)
   (f_cy :initform 0.0d0)))

(defun GDCurvePath_Track.jnew_0 ()
  (let ((this (make-instance 'GDCurvePath_Track)))
    (JR.rememberOuter this)
    (GDCurvePath_Track.jinit_0 this)
    this))

(defun GDCurvePath_Track.jinit_0 (this)
        (setf (slot-value this 'f_points) (ArrayList.jnew_0))
        
        
        
        
        
  this)

        
(unless (fboundp 'jm_add_2) (defgeneric jm_add_2 (this p1 p2)))
(defmethod jm_add_2 ((this GDCurvePath_Track) _x _y)
  (declare (ignorable this _x _y))
  (let ()
    (block jreturn
            (if (not (jm_isEmpty_0 (JR.lexicalField this 'f_points)))
                (progn
                (setf (JR.lexicalField this 'f_length) (JR.i32 (+ (JR.lexicalField this 'f_length) (JR.hypot (- _x (JR.lexicalField this 'f_x)) (- _y (JR.lexicalField this 'f_y))))))))
            (setf (JR.lexicalField this 'f_x) _x)
            (setf (JR.lexicalField this 'f_y) _y)
            (jm_add_1 (JR.lexicalField this 'f_points) (vector _x _y (coerce (JR.lexicalField this 'f_length) 'double-float))))))

        
(unless (fboundp 'jm_cubic_6) (defgeneric jm_cubic_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_cubic_6 ((this GDCurvePath_Track) _a _b _c _d _e _f)
  (declare (ignorable this _a _b _c _d _e _f))
  (let (_startX _startY _t _u _i)
  (declare (ignorable _startX _startY _t _u _i))
    (block jreturn
            (setf _startX (JR.lexicalField this 'f_x))
            (setf _startY (JR.lexicalField this 'f_y))
            (progn
                (setf _i 1)
                (block jbreak (loop while (<= _i 48) do
                    (block jcontinue
                (setf _t (/ (coerce _i 'double-float) 48.0d0))
                (setf _u (- 1.0d0 _t))
                (jm_add_2 this (+ (+ (+ (* (* (* _u _u) _u) _startX) (* (* (* (* 3.0d0 _u) _u) _t) _a)) (* (* (* (* 3.0d0 _u) _t) _t) _c)) (* (* (* _t _t) _t) _e)) (+ (+ (+ (* (* (* _u _u) _u) _startY) (* (* (* (* 3.0d0 _u) _u) _t) _b)) (* (* (* (* 3.0d0 _u) _t) _t) _d)) (* (* (* _t _t) _t) _f))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (setf (JR.lexicalField this 'f_cx) _c)
            (setf (JR.lexicalField this 'f_cy) _d))))

        
(unless (fboundp 'jm_parse_1) (defgeneric jm_parse_1 (this p1)))
(defmethod jm_parse_1 ((this GDCurvePath_Track) _svg)
  (declare (ignorable this _svg))
  (let (_index _mode _values _count _first _start _base)
  (declare (ignorable _index _mode _values _count _first _start _base))
    (block jreturn
            (setf _index 0)
            (setf _mode (char-code #\M))
            (setf _values (JR.tagArray "D" (JR.newArray 0.0d0 6)))
            (setf _count 0)
            (block jbreak (loop while (< _index (length _svg)) do
                    (block jcontinue
                (setf _first (JR.charAt _svg _index))
                (if (or (Character.jm_isWhitespace_1 _first) (= _first (char-code #\,)))
                    (progn
                    (setf _index (JR.i32 (+ _index 1)))
                    (return-from jcontinue)))
                (if (Character.jm_isLetter_1 _first)
                    (progn
                    (setf _mode _first)
                    (setf _index (JR.i32 (+ _index 1)))
                    (if (or (= _mode (char-code #\z)) (= _mode (char-code #\Z)))
                        (progn
                        (jm_add_2 this (aref (jm_get_1 (JR.lexicalField this 'f_points) 0) 0) (aref (jm_get_1 (JR.lexicalField this 'f_points) 0) 1))))
                    (return-from jcontinue)))
                (setf _start _index)
                (if (or (= _first (char-code #\-)) (= _first (char-code #\+)))
                    (progn
                    (setf _index (JR.i32 (+ _index 1)))))
                (block jbreak (loop while (and (< _index (length _svg)) (Character.jm_isDigit_1 (JR.charAt _svg _index))) do
                        (block jcontinue
                    (setf _index (JR.i32 (+ _index 1))))))
                (if (and (< _index (length _svg)) (eq (JR.charAt _svg _index) (char-code #\.)))
                    (progn
                    (setf _index (JR.i32 (+ _index 1)))
                    (block jbreak (loop while (and (< _index (length _svg)) (Character.jm_isDigit_1 (JR.charAt _svg _index))) do
                            (block jcontinue
                        (setf _index (JR.i32 (+ _index 1))))))))
                (setf _base (if (Character.jm_isLowerCase_1 _mode) (if (= (rem _count 2) 0) (JR.lexicalField this 'f_x) (JR.lexicalField this 'f_y)) 0))
                (setf (aref _values (prog1 _count (setf _count (JR.i32 (+ _count 1))))) (+ _base (Double.jm_parseDouble_1 (JR.substring _svg _start _index))))
                (let ((jswitch (Character.jm_toUpperCase_1 _mode)))
                    (cond
                        ((or (equal jswitch (char-code #\M)) (equal jswitch (char-code #\L)))
                        (if (= _count 2)
                            (progn
                            (jm_add_2 this (aref _values 0) (aref _values 1))
                            (setf _count 0)))
                        nil)
                        ((or (equal jswitch (char-code #\C)))
                        (if (= _count 6)
                            (progn
                            (jm_cubic_6 this (aref _values 0) (aref _values 1) (aref _values 2) (aref _values 3) (aref _values 4) (aref _values 5))
                            (setf _count 0)))
                        nil)
                        ((or (equal jswitch (char-code #\S)))
                        (if (= _count 4)
                            (progn
                            (jm_cubic_6 this (- (* 2.0d0 (JR.lexicalField this 'f_x)) (JR.lexicalField this 'f_cx)) (- (* 2.0d0 (JR.lexicalField this 'f_y)) (JR.lexicalField this 'f_cy)) (aref _values 0) (aref _values 1) (aref _values 2) (aref _values 3))
                            (setf _count 0)))
                        nil)
                        (t
                        (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Unsupported SVG command " (JR.charString _mode))))))))))
            (if (or (/= _count 0) (= (JR.lexicalField this 'f_length) 0))
                (progn
                (JR.throw (JR.newException "IllegalArgumentException" "Incomplete SVG path")))))))


(defclass GDCurvePath_Motion (JObject)
  ((f_track :initform nil)
   (f_x :initform 0.0d0)
   (f_y :initform 0.0d0)
   (f_repeat :initform nil)
   (f_speed :initform 0.0d0)
   (f_target :initform 0.0d0)
   (f_acceleration :initform 0.0d0)
   (f_offset :initform 0.0d0)
   (f_angle :initform 0.0d0)))

        
(defun GDCurvePath_Motion.jnew_3 (_track _layer _repeat)
  (declare (ignorable _track _layer _repeat))
  (let ((this (make-instance 'GDCurvePath_Motion)))
    (JR.rememberOuter this)
    (GDCurvePath_Motion.jinit_3 this _track _layer _repeat)
    this))

(defun GDCurvePath_Motion.jinit_3 (this _track _layer _repeat)
  (declare (ignorable this _track _layer _repeat))
        
        
        
        
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_track) _track)
            (setf (JR.lexicalField this 'f_x) (JR.i32 (- (jm_getXP_0 _layer) (aref (jm_get_1 (slot-value _track 'f_points) 0) 0))))
            (setf (JR.lexicalField this 'f_y) (JR.i32 (- (jm_getYP_0 _layer) (aref (jm_get_1 (slot-value _track 'f_points) 0) 1))))
            (setf (JR.lexicalField this 'f_repeat) _repeat)))
  this)


(defun GDCurvePath.jnew_0 ()
  (let ((this (make-instance 'GDCurvePath)))
    (GDCurvePath.jinit_0 this)
    this))

(defun GDCurvePath.jinit_0 (this)
    (setf (slot-value this 'f_paths) (HashMap.jnew_0))
    (setf (slot-value this 'f_motions) (WeakHashMap.jnew_0))
  this)

    
(unless (fboundp 'jm_create_2) (defgeneric jm_create_2 (this p1 p2)))
(defmethod jm_create_2 ((this GDCurvePath) _name _svg)
  (declare (ignorable this _name _svg))
  (let (_track)
  (declare (ignorable _track))
    (block jreturn
        (setf _track (let ((*JR.enclosingInstance* this)) (GDCurvePath_Track.jnew_0)))
        (jm_parse_1 _track _svg)
        (jm_put_2 (JR.lexicalField this 'f_paths) _name _track))))

    
(unless (fboundp 'jm_endpoint_2) (defgeneric jm_endpoint_2 (this p1 p2)))
(defmethod jm_endpoint_2 ((this GDCurvePath) _name _horizontal)
  (declare (ignorable this _name _horizontal))
  (let (_track)
  (declare (ignorable _track))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_paths) _name))
            (progn
            (return-from jreturn 0.0d0)))
        (setf _track (jm_get_1 (JR.lexicalField this 'f_paths) _name))
        (return-from jreturn (if _horizontal (slot-value _track 'f_x) (slot-value _track 'f_y))))))

    
(unless (fboundp 'jm_scale_3) (defgeneric jm_scale_3 (this p1 p2 p3)))
(defmethod jm_scale_3 ((this GDCurvePath) _name _x _y)
  (declare (ignorable this _name _x _y))
  (let (_result _point)
  (declare (ignorable _result _point))
    (block jreturn
        (setf _result (let ((*JR.enclosingInstance* this)) (GDCurvePath_Track.jnew_0)))
        (let* ((jitems (slot-value (jm_get_1 (JR.lexicalField this 'f_paths) _name) 'f_points)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_point (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_add_2 _result (* _x (aref _point 0)) (* _y (aref _point 1))))))))
        (jm_put_2 (JR.lexicalField this 'f_paths) _name _result))))

    
(unless (fboundp 'jm_assign_3) (defgeneric jm_assign_3 (this p1 p2 p3)))
(defmethod jm_assign_3 ((this GDCurvePath) _owner _name _repeat)
  (declare (ignorable this _owner _name _repeat))
  (let ()
    (block jreturn
        (jm_put_2 (JR.lexicalField this 'f_motions) _owner (let ((*JR.enclosingInstance* this)) (GDCurvePath_Motion.jnew_3 (jm_get_1 (JR.lexicalField this 'f_paths) _name) _owner _repeat))))))

    
(unless (fboundp 'jm_position_2) (defgeneric jm_position_2 (this p1 p2)))
(defmethod jm_position_2 ((this GDCurvePath) _owner _offset)
  (declare (ignorable this _owner _offset))
  (let ()
    (block jreturn
        (if (jm_containsKey_1 (JR.lexicalField this 'f_motions) _owner)
            (progn
            (setf (slot-value (jm_get_1 (JR.lexicalField this 'f_motions) _owner) 'f_offset) _offset))))))

    
(unless (fboundp 'jm_accelerate_3) (defgeneric jm_accelerate_3 (this p1 p2 p3)))
(defmethod jm_accelerate_3 ((this GDCurvePath) _owner _target _amount)
  (declare (ignorable this _owner _target _amount))
  (let (_motion)
  (declare (ignorable _motion))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) _owner))
            (progn
            (return-from jreturn)))
        (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) _owner))
        (setf (slot-value _motion 'f_target) _target)
        (setf (slot-value _motion 'f_acceleration) (abs _amount)))))

    
(unless (fboundp 'jm_speed_1) (defgeneric jm_speed_1 (this p1)))
(defmethod jm_speed_1 ((this GDCurvePath) _owner)
  (declare (ignorable this _owner))
  (let ()
    (block jreturn
        (return-from jreturn (if (jm_containsKey_1 (JR.lexicalField this 'f_motions) _owner) (slot-value (jm_get_1 (JR.lexicalField this 'f_motions) _owner) 'f_speed) 0)))))

    
(unless (fboundp 'jm_angle_1) (defgeneric jm_angle_1 (this p1)))
(defmethod jm_angle_1 ((this GDCurvePath) _owner)
  (declare (ignorable this _owner))
  (let ()
    (block jreturn
        (return-from jreturn (if (jm_containsKey_1 (JR.lexicalField this 'f_motions) _owner) (slot-value (jm_get_1 (JR.lexicalField this 'f_motions) _owner) 'f_angle) 0)))))

    
(unless (fboundp 'jm_step_2) (defgeneric jm_step_2 (this p1 p2)))
(defmethod jm_step_2 ((this GDCurvePath) _layer _delta)
  (declare (ignorable this _layer _delta))
  (let (_motion _change _track _high _low _middle _a _b _t)
  (declare (ignorable _motion _change _track _high _low _middle _a _b _t))
    (block jreturn
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_motions) _layer))
            (progn
            (return-from jreturn)))
        (setf _motion (jm_get_1 (JR.lexicalField this 'f_motions) _layer))
        (setf _change (/ (JR.i64 (* (slot-value _motion 'f_acceleration) _delta)) 1000.0d0))
        (setf (slot-value _motion 'f_speed) (JR.i32 (+ (slot-value _motion 'f_speed) (max (- _change) (min _change (JR.i32 (- (slot-value _motion 'f_target) (slot-value _motion 'f_speed))))))))
        (setf _track (slot-value _motion 'f_track))
        (setf (slot-value _motion 'f_offset) (JR.i32 (+ (slot-value _motion 'f_offset) (/ (JR.i64 (* (slot-value _motion 'f_speed) _delta)) 1000.0d0))))
        (if (slot-value _motion 'f_repeat)
            (progn
            (setf (slot-value _motion 'f_offset) (JR.i32 (- (slot-value _motion 'f_offset) (* (ffloor (JR.idiv (slot-value _motion 'f_offset) (slot-value _track 'f_length))) (coerce (slot-value _track 'f_length) 'double-float))))))
            (progn
            (setf (slot-value _motion 'f_offset) (max 0 (min (slot-value _track 'f_length) (slot-value _motion 'f_offset))))))
        (setf _high (JR.i32 (- (jm_size_0 (slot-value _track 'f_points)) 1)))
        (setf _low 0)
        (block jbreak (loop while (> (JR.i32 (- _high _low)) 1) do
                (block jcontinue
            (setf _middle (JR.idiv (JR.i32 (+ _high _low)) 2))
            (if (< (aref (jm_get_1 (slot-value _track 'f_points) _middle) 2) (slot-value _motion 'f_offset))
                (progn
                (setf _low _middle))
                (progn
                (setf _high _middle))))))
        (setf _a (jm_get_1 (slot-value _track 'f_points) _low))
        (setf _b (jm_get_1 (slot-value _track 'f_points) _high))
        (setf _t (JR.idiv (- (slot-value _motion 'f_offset) (aref _a 2)) (max 0.000001d0 (- (aref _b 2) (aref _a 2)))))
        (setf (slot-value _motion 'f_angle) (+ (JR.toDegrees (atan (- (aref _b 1) (aref _a 1)) (- (aref _b 0) (aref _a 0)))) (coerce (if (< (slot-value _motion 'f_speed) 0) 180 0) 'double-float)))
        (if (< (slot-value _motion 'f_angle) 0)
            (progn
            (setf (slot-value _motion 'f_angle) (JR.i32 (+ (slot-value _motion 'f_angle) 360)))))
        (jm_setX_1 (slot-value _layer 'f_gdObject) (JR.i32 (JR.round (+ (+ (slot-value _motion 'f_x) (aref _a 0)) (* (- (aref _b 0) (aref _a 0)) _t)))))
        (jm_setY_1 (slot-value _layer 'f_gdObject) (JR.i32 (JR.round (+ (+ (slot-value _motion 'f_y) (aref _a 1)) (* (- (aref _b 1) (aref _a 1)) _t)))))
        (jm_updatePosition_0 _layer))))


(JR.classPackage "GDCurvePath" "org.allbinary.game.canvas")

