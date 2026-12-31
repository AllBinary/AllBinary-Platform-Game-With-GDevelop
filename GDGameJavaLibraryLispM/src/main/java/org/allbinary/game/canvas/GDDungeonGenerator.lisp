;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Event extension implemented with tile coordinates. Positive cells are one-based room IDs. 
(defclass GDDungeonGenerator (JObject)
  ((f_random :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_tiles :initform nil)
   (f_rooms :initform nil)
   (f_steps :initform 0)
   (f_restarts :initform 0)))

(defvar GDDungeonGenerator.jcell_CORRIDOR :jnone)
(defun GDDungeonGenerator.jstatic_CORRIDOR ()
  (when (eq GDDungeonGenerator.jcell_CORRIDOR :jnone) (setf GDDungeonGenerator.jcell_CORRIDOR (JR.i32 (- 1))))
  GDDungeonGenerator.jcell_CORRIDOR)
(defun (setf GDDungeonGenerator.jstatic_CORRIDOR) (value) (setf GDDungeonGenerator.jcell_CORRIDOR value))

(defvar GDDungeonGenerator.jcell_FLOOR :jnone)
(defun GDDungeonGenerator.jstatic_FLOOR ()
  (when (eq GDDungeonGenerator.jcell_FLOOR :jnone) (setf GDDungeonGenerator.jcell_FLOOR (JR.i32 (- 2))))
  GDDungeonGenerator.jcell_FLOOR)
(defun (setf GDDungeonGenerator.jstatic_FLOOR) (value) (setf GDDungeonGenerator.jcell_FLOOR value))

(defvar GDDungeonGenerator.jcell_MAX_CELLS :jnone)
(defun GDDungeonGenerator.jstatic_MAX_CELLS ()
  (when (eq GDDungeonGenerator.jcell_MAX_CELLS :jnone) (setf GDDungeonGenerator.jcell_MAX_CELLS 65536))
  GDDungeonGenerator.jcell_MAX_CELLS)
(defun (setf GDDungeonGenerator.jstatic_MAX_CELLS) (value) (setf GDDungeonGenerator.jcell_MAX_CELLS value))

    
(defun GDDungeonGenerator.jnew_3 (_width _height _random)
  (declare (ignorable _width _height _random))
  (let ((this (make-instance 'GDDungeonGenerator)))
    (GDDungeonGenerator.jinit_3 this _width _height _random)
    this))

(defun GDDungeonGenerator.jinit_3 (this _width _height _random)
  (declare (ignorable this _width _height _random))
    
    
    
    
    (setf (slot-value this 'f_rooms) (ArrayList.jnew_0))
    
    
  (let ()
    (block jreturn
        (if (or (or (< _width 3) (< _height 3)) (> _width (JR.idiv (GDDungeonGenerator.jstatic_MAX_CELLS) _height)))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Invalid dungeon grid"))))
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_tiles) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))
        (setf (JR.lexicalField this 'f_random) _random)))
  this)

    
(unless (fboundp 'jm_range_2) (defgeneric jm_range_2 (this p1 p2)))
(defmethod jm_range_2 ((this GDDungeonGenerator) _min _max)
  (declare (ignorable this _min _max))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (+ _min (jm_nextInt_1 (JR.lexicalField this 'f_random) (max 1 (JR.i32 (+ (JR.i32 (- _max _min)) 1))))))))))

    
(unless (fboundp 'jm_free_4) (defgeneric jm_free_4 (this p1 p2 p3 p4)))
(defmethod jm_free_4 ((this GDDungeonGenerator) _x _y _w _h)
  (declare (ignorable this _x _y _w _h))
  (let (_col _row)
  (declare (ignorable _col _row))
    (block jreturn
        (progn
            (setf _row (JR.i32 (- _y 1)))
            (block jbreak (loop while (<= _row (JR.i32 (+ _y _h))) do
                (block jcontinue
            (progn
                (setf _col (JR.i32 (- _x 1)))
                (block jbreak (loop while (<= _col (JR.i32 (+ _x _w))) do
                    (block jcontinue
                (if (/= (aref (JR.lexicalField this 'f_tiles) (JR.i32 (+ (JR.i32 (* _row (JR.lexicalField this 'f_width))) _col))) 0)
                    (progn
                    (return-from jreturn nil))))
                    (setf _col (JR.i32 (+ _col 1)))))))
                (setf _row (JR.i32 (+ _row 1))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_rooms_9) (defgeneric jm_rooms_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(defmethod jm_rooms_9 ((this GDDungeonGenerator) _count _minW _maxW _minH _maxH _attempts _thickness _loop _extra)
  (declare (ignorable this _count _minW _maxW _minH _maxH _attempts _thickness _loop _extra))
  (let (_w _h _x _y _col _row _attempt _size _i _start)
  (declare (ignorable _w _h _x _y _col _row _attempt _size _i _start))
    (block jreturn
        (if (or (> _minW (JR.i32 (- (JR.lexicalField this 'f_width) 2))) (> _minH (JR.i32 (- (JR.lexicalField this 'f_height) 2))))
            (progn
            (return-from jreturn)))
        (progn
            (setf _attempt 0)
            (block jbreak (loop while (and (< _attempt _attempts) (< (jm_size_0 (JR.lexicalField this 'f_rooms)) _count)) do
                (block jcontinue
            (setf _w (jm_range_2 this (max 1 _minW) (min (JR.i32 (- (JR.lexicalField this 'f_width) 2)) _maxW)))
            (setf _h (jm_range_2 this (max 1 _minH) (min (JR.i32 (- (JR.lexicalField this 'f_height) 2)) _maxH)))
            (setf _x (jm_range_2 this 1 (JR.i32 (- (JR.i32 (- (JR.lexicalField this 'f_width) _w)) 1))))
            (setf _y (jm_range_2 this 1 (JR.i32 (- (JR.i32 (- (JR.lexicalField this 'f_height) _h)) 1))))
            (if (not (jm_free_4 this _x _y _w _h))
                (progn
                (return-from jcontinue)))
            (jm_add_1 (JR.lexicalField this 'f_rooms) (vector _x _y _w _h))
            (progn
                (setf _row _y)
                (block jbreak (loop while (< _row (JR.i32 (+ _y _h))) do
                    (block jcontinue
                (progn
                    (setf _col _x)
                    (block jbreak (loop while (< _col (JR.i32 (+ _x _w))) do
                        (block jcontinue
                    (setf (aref (JR.lexicalField this 'f_tiles) (JR.i32 (+ (JR.i32 (* _row (JR.lexicalField this 'f_width))) _col))) (jm_size_0 (JR.lexicalField this 'f_rooms))))
                        (setf _col (JR.i32 (+ _col 1)))))))
                    (setf _row (JR.i32 (+ _row 1)))))))
                (setf _attempt (JR.i32 (+ _attempt 1))))))
        (setf _size (jm_size_0 (JR.lexicalField this 'f_rooms)))
        (if (< _size 2)
            (progn
            (return-from jreturn)))
        (progn
            (setf _i 1)
            (block jbreak (loop while (< _i _size) do
                (block jcontinue
            (jm_join_3 this (JR.i32 (- _i 1)) _i _thickness))
                (setf _i (JR.i32 (+ _i 1))))))
        (if (and _loop (> _size 2))
            (progn
            (jm_join_3 this (JR.i32 (- _size 1)) 0 _thickness)))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i _extra) do
                (block jcontinue
            (setf _start (jm_nextInt_1 (JR.lexicalField this 'f_random) _size))
            (jm_join_3 this _start (rem (JR.i32 (+ _start (jm_range_2 this 1 (JR.i32 (- _size 1))))) _size) _thickness))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_join_3) (defgeneric jm_join_3 (this p1 p2 p3)))
(defmethod jm_join_3 ((this GDDungeonGenerator) _from _to _thickness)
  (declare (ignorable this _from _to _thickness))
  (let (_a _b _x _y _targetX _targetY _horizontal _size _cell _col _row)
  (declare (ignorable _a _b _x _y _targetX _targetY _horizontal _size _cell _col _row))
    (block jreturn
        (setf _a (jm_get_1 (JR.lexicalField this 'f_rooms) _from))
        (setf _b (jm_get_1 (JR.lexicalField this 'f_rooms) _to))
        (setf _x (JR.i32 (+ (aref _a 0) (JR.idiv (aref _a 2) 2))))
        (setf _y (JR.i32 (+ (aref _a 1) (JR.idiv (aref _a 3) 2))))
        (setf _targetX (JR.i32 (+ (aref _b 0) (JR.idiv (aref _b 2) 2))))
        (setf _targetY (JR.i32 (+ (aref _b 1) (JR.idiv (aref _b 3) 2))))
        (setf _horizontal (jm_nextBoolean_0 (JR.lexicalField this 'f_random)))
        (setf _size (max 1 (min _thickness (min (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height)))))
        (block jbreak (loop while (or (/= _x _targetX) (/= _y _targetY)) do
                (block jcontinue
            (if (and (/= _x _targetX) (or _horizontal (= _y _targetY)))
                (progn
                (setf _x (JR.i32 (+ _x (if (< _x _targetX) 1 (JR.i32 (- 1)))))))
                (progn
                (setf _y (JR.i32 (+ _y (if (< _y _targetY) 1 (JR.i32 (- 1))))))))
            (progn
                (setf _row (max 1 (JR.i32 (- _y (JR.idiv _size 2)))))
                (block jbreak (loop while (< _row (min (JR.i32 (- (JR.lexicalField this 'f_height) 1)) (JR.i32 (+ _y (JR.idiv (JR.i32 (+ _size 1)) 2))))) do
                    (block jcontinue
                (progn
                    (setf _col (max 1 (JR.i32 (- _x (JR.idiv _size 2)))))
                    (block jbreak (loop while (< _col (min (JR.i32 (- (JR.lexicalField this 'f_width) 1)) (JR.i32 (+ _x (JR.idiv (JR.i32 (+ _size 1)) 2))))) do
                        (block jcontinue
                    (setf _cell (JR.i32 (+ (JR.i32 (* _row (JR.lexicalField this 'f_width))) _col)))
                    (if (= (aref (JR.lexicalField this 'f_tiles) _cell) 0)
                        (progn
                        (setf (aref (JR.lexicalField this 'f_tiles) _cell) (GDDungeonGenerator.jstatic_CORRIDOR)))))
                        (setf _col (JR.i32 (+ _col 1)))))))
                    (setf _row (JR.i32 (+ _row 1))))))
            (setf (JR.lexicalField this 'f_steps) (JR.i32 (+ (JR.lexicalField this 'f_steps) 1)))))))))

    
(unless (fboundp 'jm_cave_3) (defgeneric jm_cave_3 (this p1 p2 p3)))
(defmethod jm_cave_3 ((this GDDungeonGenerator) _fraction _brush _border)
  (declare (ignorable this _fraction _brush _border))
  (let (_margin _target _frontier _queued _center _head _active _carved _retraced _directions _size _index _previous _x _y _cell _next _nx _ny _delta _col _row)
  (declare (ignorable _margin _target _frontier _queued _center _head _active _carved _retraced _directions _size _index _previous _x _y _cell _next _nx _ny _delta _col _row))
    (block jreturn
        (setf _margin (max 1 _border))
        (if (> _margin (JR.idiv (JR.i32 (- (min (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height)) 1)) 2))
            (progn
            (return-from jreturn)))
        (setf _target (min (JR.i32 (* (JR.i32 (- (JR.lexicalField this 'f_width) (JR.i32 (* 2 _margin)))) (JR.i32 (- (JR.lexicalField this 'f_height) (JR.i32 (* 2 _margin)))))) (JR.i32 (JR.round (JR.i32 (* (min 1 _fraction) (length (JR.lexicalField this 'f_tiles))))))))
        (setf _frontier (JR.tagArray "I" (JR.newArray 0 (length (JR.lexicalField this 'f_tiles)))))
        (setf _queued (JR.tagArray "Z" (JR.newArray nil (length (JR.lexicalField this 'f_tiles)))))
        (setf _center (JR.i32 (+ (JR.i32 (* (JR.idiv (JR.lexicalField this 'f_height) 2) (JR.lexicalField this 'f_width))) (JR.idiv (JR.lexicalField this 'f_width) 2))))
        (setf _head _center)
        (setf (aref _frontier 0) _head)
        (setf (aref _queued _head) t)
        (setf _active 1)
        (setf _carved 0)
        (setf _retraced 0)
        (setf _directions (vector 1 (JR.i32 (- 1)) (JR.lexicalField this 'f_width) (JR.i32 (- (JR.lexicalField this 'f_width)))))
        (setf _size (max 1 (min _brush (min (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height)))))
        (block jbreak (loop while (and (< _carved _target) (> _active 0)) do
                (block jcontinue
            (if (>= _retraced (JR.i32 (* _size 4)))
                (progn
                (setf _index (jm_nextInt_1 (JR.lexicalField this 'f_random) _active))
                (setf _head (aref _frontier _index))
                (setf (aref _frontier _index) (aref _frontier (setf _active (JR.i32 (- _active 1)))))
                (if (/= (aref (JR.lexicalField this 'f_tiles) _head) 0)
                    (progn
                    (return-from jcontinue)))
                (setf (JR.lexicalField this 'f_restarts) (JR.i32 (+ (JR.lexicalField this 'f_restarts) 1)))))
            (setf _previous _carved)
            (setf _x (rem _head (JR.lexicalField this 'f_width)))
            (setf _y (JR.idiv _head (JR.lexicalField this 'f_width)))
            (progn
                (setf _row (max _margin (JR.i32 (- _y (JR.idiv _size 2)))))
                (block jbreak (loop while (< _row (min (JR.i32 (- (JR.lexicalField this 'f_height) _margin)) (JR.i32 (+ _y (JR.idiv (JR.i32 (+ _size 1)) 2))))) do
                    (block jcontinue
                (progn
                    (setf _col (max _margin (JR.i32 (- _x (JR.idiv _size 2)))))
                    (block jbreak (loop while (< _col (min (JR.i32 (- (JR.lexicalField this 'f_width) _margin)) (JR.i32 (+ _x (JR.idiv (JR.i32 (+ _size 1)) 2))))) do
                        (block jcontinue
                    (setf _cell (JR.i32 (+ (JR.i32 (* _row (JR.lexicalField this 'f_width))) _col)))
                    (if (/= (aref (JR.lexicalField this 'f_tiles) _cell) 0)
                        (progn
                        (return-from jcontinue)))
                    (setf (aref (JR.lexicalField this 'f_tiles) _cell) (GDDungeonGenerator.jstatic_FLOOR))
                    (setf _carved (JR.i32 (+ _carved 1)))
                    (let* ((jitems _directions) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
                    (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_delta (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                            (block jcontinue
                        (setf _next (JR.i32 (+ _cell _delta)))
                        (setf _nx (rem _next (JR.lexicalField this 'f_width)))
                        (setf _ny (JR.idiv _next (JR.lexicalField this 'f_width)))
                        (if (and (and (and (and (and (not (aref _queued _next)) (= (aref (JR.lexicalField this 'f_tiles) _next) 0)) (>= _nx _margin)) (< _nx (JR.i32 (- (JR.lexicalField this 'f_width) _margin)))) (>= _ny _margin)) (< _ny (JR.i32 (- (JR.lexicalField this 'f_height) _margin))))
                            (progn
                            (setf (aref _frontier (prog1 _active (setf _active (JR.i32 (+ _active 1))))) _next)
                            (setf (aref _queued _next) t)))))))))
                        (setf _col (JR.i32 (+ _col 1)))))))
                    (setf _row (JR.i32 (+ _row 1))))))
            (setf (JR.lexicalField this 'f_steps) (JR.i32 (+ (JR.lexicalField this 'f_steps) 1)))
            (setf _retraced (if (= _previous _carved) (JR.i32 (+ _retraced 1)) 0))
            (setf _next (JR.i32 (+ _head (aref _directions (jm_nextInt_1 (JR.lexicalField this 'f_random) 4)))))
            (if (or (or (or (< (rem _next (JR.lexicalField this 'f_width)) _margin) (>= (rem _next (JR.lexicalField this 'f_width)) (JR.i32 (- (JR.lexicalField this 'f_width) _margin)))) (< (JR.idiv _next (JR.lexicalField this 'f_width)) _margin)) (>= (JR.idiv _next (JR.lexicalField this 'f_width)) (JR.i32 (- (JR.lexicalField this 'f_height) _margin))))
                (progn
                (setf _head _center)
                (setf (JR.lexicalField this 'f_restarts) (JR.i32 (+ (JR.lexicalField this 'f_restarts) 1))))
                (progn
                (setf _head _next)))))))))

    
(unless (fboundp 'jm_neighbors_1) (defgeneric jm_neighbors_1 (this p1)))
(defmethod jm_neighbors_1 ((this GDDungeonGenerator) _cell)
  (declare (ignorable this _cell))
  (let (_count _x _y _adjacent _dx _dy)
  (declare (ignorable _count _x _y _adjacent _dx _dy))
    (block jreturn
        (setf _count 0)
        (progn
            (setf _dy (JR.i32 (- 1)))
            (block jbreak (loop while (<= _dy 1) do
                (block jcontinue
            (progn
                (setf _dx (JR.i32 (- 1)))
                (block jbreak (loop while (<= _dx 1) do
                    (block jcontinue
                (setf _x (JR.i32 (+ (rem _cell (JR.lexicalField this 'f_width)) _dx)))
                (setf _y (JR.i32 (+ (JR.idiv _cell (JR.lexicalField this 'f_width)) _dy)))
                (if (or (or (or (or (and (= _dx 0) (= _dy 0)) (< _x 0)) (< _y 0)) (>= _x (JR.lexicalField this 'f_width))) (>= _y (JR.lexicalField this 'f_height)))
                    (progn
                    (return-from jcontinue)))
                (setf _adjacent (aref (JR.lexicalField this 'f_tiles) (JR.i32 (+ (JR.i32 (* _y (JR.lexicalField this 'f_width))) _x))))
                (if (/= _adjacent 0)
                    (progn
                    (setf _count (JR.i32 (+ _count 1))))))
                    (setf _dx (JR.i32 (+ _dx 1)))))))
                (setf _dy (JR.i32 (+ _dy 1))))))
        (return-from jreturn _count))))

    
(unless (fboundp 'jm_entrance_1) (defgeneric jm_entrance_1 (this p1)))
(defmethod jm_entrance_1 ((this GDDungeonGenerator) _cell)
  (declare (ignorable this _cell))
  (let ()
    (block jreturn
        (return-from jreturn (and (= (aref (JR.lexicalField this 'f_tiles) _cell) (GDDungeonGenerator.jstatic_CORRIDOR)) (or (or (or (> (aref (JR.lexicalField this 'f_tiles) (JR.i32 (- _cell 1))) 0) (> (aref (JR.lexicalField this 'f_tiles) (JR.i32 (+ _cell 1))) 0)) (> (aref (JR.lexicalField this 'f_tiles) (JR.i32 (- _cell (JR.lexicalField this 'f_width)))) 0)) (> (aref (JR.lexicalField this 'f_tiles) (JR.i32 (+ _cell (JR.lexicalField this 'f_width)))) 0)))))))

    
(defun GDDungeonGenerator.jm_enabled_1 (_value)
  (declare (ignorable _value))
  (let ()
    (block jreturn
        (return-from jreturn (or (or (JR.equalsIgnoreCase "yes" _value) (JR.equalsIgnoreCase "true" _value)) (equal "1" _value))))))

    
(defun GDDungeonGenerator.jm_generate_4 (_call _cave _objects _images)
  (declare (ignorable _call _cave _objects _images))
  (let (_tile _width _height _map _layer _clear _floor _wall _state _preview _bounds _room _i _kind _name _item _cell)
  (declare (ignorable _tile _width _height _map _layer _clear _floor _wall _state _preview _bounds _room _i _kind _name _item _cell))
    (block jreturn
        (setf _tile (JR.i32 (jm_n_1 _call 1)))
        (setf _width (JR.i32 (jm_n_1 _call 2)))
        (setf _height (JR.i32 (jm_n_1 _call 3)))
        (if (or (or (or (or (<= _tile 0) (< _width 3)) (< _height 3)) (> _width (JR.idiv (GDDungeonGenerator.jstatic_MAX_CELLS) _height))) (> _tile (JR.idiv (Integer.jstatic_MAX_VALUE) (max _width _height))))
            (progn
            (return-from jreturn nil)))
        (setf _map (GDDungeonGenerator.jnew_3 _width _height (slot-value (slot-value _call 'f_state) 'f_instanceRandom)))
        (setf _layer (GDInstructionOperands.jm_unquote_1 (jm_p_1 _call (if _cave 6 8))))
        (setf _clear (GDDungeonGenerator.jm_enabled_1 (jm_p_1 _call (if _cave 11 19))))
        (setf _floor (jm_p_1 _call 5))
        (setf _wall (jm_p_1 _call (if _cave 12 20)))
        (if (or (not (jm_containsKey_1 _objects _floor)) (and (not _cave) (not (jm_containsKey_1 _objects (jm_p_1 _call 6)))))
            (progn
            (return-from jreturn nil)))
        (if _cave
            (progn
            (jm_cave_3 _map (jm_n_1 _call 8) (JR.i32 (jm_n_1 _call 9)) (JR.i32 (jm_n_1 _call 10))))
            (progn
            (jm_rooms_9 _map (JR.i32 (jm_n_1 _call 7)) (JR.i32 (jm_n_1 _call 9)) (JR.i32 (jm_n_1 _call 10)) (JR.i32 (jm_n_1 _call 11)) (JR.i32 (jm_n_1 _call 12)) (JR.i32 (jm_n_1 _call 15)) (JR.i32 (jm_n_1 _call 17)) (GDDungeonGenerator.jm_enabled_1 (jm_p_1 _call 16)) (JR.i32 (jm_n_1 _call 18)))))
        (jm_set_3 (slot-value _call 'f_variables) (slot-value _call 'f_scene) "__DungeonGenerator.StepsTaken" (slot-value _map 'f_steps))
        (jm_set_3 (slot-value _call 'f_variables) (slot-value _call 'f_scene) "__DungeonGenerator.WalkerRestarts" (slot-value _map 'f_restarts))
        (setf _state (slot-value _call 'f_state))
        (if (jm_add_1 (slot-value _state 'f_dungeonLayers) _layer)
            (progn
            (jm_centerWorldView_3 _state _layer (JR.idiv (JR.i32 (- (JR.i32 (* _width _tile)) (jm_SceneWindowWidth_0 (slot-value _call 'f_util)))) 2) (JR.idiv (JR.i32 (- (JR.i32 (* _height _tile)) (jm_SceneWindowHeight_0 (slot-value _call 'f_util)))) 2))
            (setf _preview (jm_numericVariable_2 _call (slot-value _call 'f_scene) "ZoomTarget"))
            (if (> _preview 0.0d0)
                (progn
                (jm_setCameraZoom_2 _state _layer _preview)))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (jm_size_0 (slot-value _map 'f_rooms))) do
                (block jcontinue
            (setf _bounds (jm_get_1 (slot-value _map 'f_rooms) _i))
            (setf _room (GDDungeonGenerator.jm_place_8 _state (jm_get_1 _objects _floor) (jm_get_1 _images _floor) _layer (JR.i32 (* _tile (aref _bounds 0))) (JR.i32 (* _tile (aref _bounds 1))) (JR.i32 (* _tile (aref _bounds 2))) (JR.i32 (* _tile (aref _bounds 3)))))
            (jm_set_3 (slot-value _state 'f_variables) (slot-value _room 'f_gdObject) "__DungeonGenerator.RoomID" (JR.i32 (+ _i 1)))
            (jm_set_3 (slot-value _state 'f_variables) (slot-value _room 'f_gdObject) "__DungeonGenerator.RoomWidth" (aref _bounds 2))
            (jm_set_3 (slot-value _state 'f_variables) (slot-value _room 'f_gdObject) "__DungeonGenerator.RoomHeight" (aref _bounds 3))
            (jm_set_3 (slot-value _state 'f_variables) (slot-value _room 'f_gdObject) "__DungeonGenerator.Visited" t))
                (setf _i (JR.i32 (+ _i 1))))))
        (progn
            (setf _cell 0)
            (block jbreak (loop while (< _cell (length (slot-value _map 'f_tiles))) do
                (block jcontinue
            (setf _kind (aref (slot-value _map 'f_tiles) _cell))
            (if (> _kind 0)
                (progn
                (return-from jcontinue)))
            (setf _name nil)
            (if (= _kind (GDDungeonGenerator.jstatic_FLOOR))
                (progn
                (setf _name _floor))
                (if (= _kind (GDDungeonGenerator.jstatic_CORRIDOR))
                (progn
                (setf _name (jm_p_1 _call 6)))
                (if (and (jm_containsKey_1 _objects _wall) (/= (jm_neighbors_1 _map _cell) 0))
                (progn
                (setf _name _wall))
                (if (and (not _clear) (jm_containsKey_1 _objects (jm_p_1 _call 4)))
                (progn
                (setf _name (jm_p_1 _call 4)))
                (progn
                (return-from jcontinue))))))
            (setf _item (GDDungeonGenerator.jm_place_8 _state (jm_get_1 _objects _name) (jm_get_1 _images _name) _layer (JR.i32 (* _tile (rem _cell _width))) (JR.i32 (* _tile (JR.idiv _cell _width))) _tile _tile))
            (if (= _kind (GDDungeonGenerator.jstatic_CORRIDOR))
                (progn
                (jm_set_3 (slot-value _state 'f_variables) (slot-value _item 'f_gdObject) "__DungeonGenerator.IsRoomEntrance" (if (jm_entrance_1 _map _cell) 1 0)))
                (if (and (= _kind (GDDungeonGenerator.jstatic_FLOOR)) (GDDungeonGenerator.jm_enabled_1 (jm_p_1 _call 13)))
                (progn
                (jm_set_3 (slot-value _state 'f_variables) (slot-value _item 'f_gdObject) "__DungeonGenerator.Neighbors" (jm_neighbors_1 _map _cell))))))
                (setf _cell (JR.i32 (+ _cell 1))))))
        (return-from jreturn t))))

    
(defun GDDungeonGenerator.jm_place_8 (_state _factory _image _layer _x _y _width _height)
  (declare (ignorable _state _factory _image _layer _x _y _width _height))
  (let (_item)
  (declare (ignorable _item))
    (block jreturn
        (setf _item (jm_createSized_7 _factory _state _x _y _layer _width _height (if (= (length _image) 0) (GDObject.jstatic_NO_SHARED_FRAME) (jm_worldImage_1 _state _image))))
        (jm_setTextGeometry_2 _item _width _height)
        (setf (slot-value _item 'f_viewZoom) (jm_cameraZoom_1 _state _layer))
        (setf (slot-value _item 'f_viewOriginX) (jm_cameraLeft_1 _state _layer))
        (setf (slot-value _item 'f_viewOriginY) (jm_cameraTop_1 _state _layer))
        (return-from jreturn _item))))


(JR.classPackage "GDDungeonGenerator" "org.allbinary.game.canvas")

