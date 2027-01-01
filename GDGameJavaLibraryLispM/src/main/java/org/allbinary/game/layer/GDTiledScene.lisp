;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Projects the imported Tiled layers and per-cell animation sequences. 
(defclass GDTiledScene (JObject)
  ((f_maps :initform nil)
   (f_atlas :initform nil)
   (f_frame :initform nil)
   (f_stride :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_fps :initform 0.0d0)
   (f_elapsed :initform 0.0d0)
   (f_lastIndex :initform 0)
   (f_lastMode :initform nil)
   (f_lastFile :initform nil)
   (f_lastFrame :initform 0)
   (f_tick :initform 0)
   (f_file :initform nil)
   (f_mode :initform nil)
   (f_index :initform 0)
   (f_speed :initform 0.0d0)))

(defclass GDTiledScene_MapData (JObject)
  ((f_layers :initform nil)
   (f_animated :initform nil)
   (f_tileSize :initform 0)))

        
(defun GDTiledScene_MapData.jnew_3 (_tileSize _animated _layers)
  (declare (ignorable _tileSize _animated _layers))
  (let ((this (make-instance 'GDTiledScene_MapData)))
    (JR.rememberOuter this)
    (GDTiledScene_MapData.jinit_3 this _tileSize _animated _layers)
    this))

(defun GDTiledScene_MapData.jinit_3 (this _tileSize _animated _layers)
  (declare (ignorable this _tileSize _animated _layers))
        
        
        
  (let (_tokens _k _i)
  (declare (ignorable _tokens _k _i))
    (block jreturn
            (setf (JR.lexicalField this 'f_tileSize) _tileSize)
            (setf (JR.lexicalField this 'f_animated) _animated)
            (setf (JR.lexicalField this 'f_layers) (JR.newArray nil (length _layers)))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (length _layers)) do
                    (block jcontinue
                (setf _tokens (jm_split_1 (aref _layers _i) ","))
                (setf (aref (JR.lexicalField this 'f_layers) _i) (JR.tagArray "I" (JR.newArray 0 (length _tokens))))
                (progn
                    (setf _k 0)
                    (block jbreak (loop while (< _k (length _tokens)) do
                        (block jcontinue
                    (setf (aref (aref (JR.lexicalField this 'f_layers) _i) _k) (Integer.jm_parseInt_1 (aref _tokens _k))))
                        (setf _k (JR.i32 (+ _k 1)))))))
                    (setf _i (JR.i32 (+ _i 1))))))))
  this)


(defvar GDTiledScene.jcell_EMPTY :jnone)
(defun GDTiledScene.jstatic_EMPTY ()
  (when (eq GDTiledScene.jcell_EMPTY :jnone) (setf GDTiledScene.jcell_EMPTY (GDTiledScene.jnew_0)))
  GDTiledScene.jcell_EMPTY)
(defun (setf GDTiledScene.jstatic_EMPTY) (value) (setf GDTiledScene.jcell_EMPTY value))

    
(defun GDTiledScene.jnew_0 ()
  (let ((this (make-instance 'GDTiledScene)))
    (GDTiledScene.jinit_0 this)
    this))

(defun GDTiledScene.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_maps) (HashMap.jnew_0))
    (setf (slot-value this 'f_atlas) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_frame) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
    
    
    (setf (slot-value this 'f_lastIndex) (JR.i32 (- 1)))
    (setf (slot-value this 'f_lastMode) "")
    (setf (slot-value this 'f_lastFile) "")
    (setf (slot-value this 'f_lastFrame) (JR.i32 (- 1)))
    
    (setf (slot-value this 'f_file) "")
    (setf (slot-value this 'f_mode) "")
    
    
  (let ()
    (block jreturn nil))
  this)

    
(defun GDTiledScene.jnew_5 (_file _mode _index _fps _speed)
  (declare (ignorable _file _mode _index _fps _speed))
  (let ((this (make-instance 'GDTiledScene)))
    (GDTiledScene.jinit_5 this _file _mode _index _fps _speed)
    this))

(defun GDTiledScene.jinit_5 (this _file _mode _index _fps _speed)
  (declare (ignorable this _file _mode _index _fps _speed))
    (setf (slot-value this 'f_maps) (HashMap.jnew_0))
    (setf (slot-value this 'f_atlas) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_frame) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
    
    
    (setf (slot-value this 'f_lastIndex) (JR.i32 (- 1)))
    (setf (slot-value this 'f_lastMode) "")
    (setf (slot-value this 'f_lastFile) "")
    (setf (slot-value this 'f_lastFrame) (JR.i32 (- 1)))
    
    (setf (slot-value this 'f_file) "")
    (setf (slot-value this 'f_mode) "")
    
    
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_file) _file)
        (setf (JR.lexicalField this 'f_mode) _mode)
        (setf (JR.lexicalField this 'f_index) _index)
        (setf (JR.lexicalField this 'f_fps) _fps)
        (setf (JR.lexicalField this 'f_speed) _speed)))
  this)

    
(unless (fboundp 'jm_add_7) (defgeneric jm_add_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_add_7 ((this GDTiledScene) _file _texture _w _h _tileSize _animated _layers)
  (declare (ignorable this _file _texture _w _h _tileSize _animated _layers))
  (let (_source)
  (declare (ignorable _source))
    (block jreturn
        (if (= (length (JR.lexicalField this 'f_atlas)) 0)
            (progn
            (setf _source (GDWorldImage.jm_load_1 _texture))
            (setf (JR.lexicalField this 'f_stride) (jm_getWidth_0 _source))
            (setf (JR.lexicalField this 'f_atlas) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_stride) (jm_getHeight_0 _source))))))
            (jm_getRGB_7 _source (JR.lexicalField this 'f_atlas) 0 (JR.lexicalField this 'f_stride) 0 0 (JR.lexicalField this 'f_stride) (jm_getHeight_0 _source))
            (setf (JR.lexicalField this 'f_width) _w)
            (setf (JR.lexicalField this 'f_height) _h)
            (setf (JR.lexicalField this 'f_frame) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _w _h)))))))
        (if (or (/= (JR.lexicalField this 'f_width) _w) (/= (JR.lexicalField this 'f_height) _h))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Inconsistent map size " _file)))))
        (jm_put_2 (JR.lexicalField this 'f_maps) _file (let ((*JR.enclosingInstance* this)) (GDTiledScene_MapData.jnew_3 _tileSize _animated _layers))))))

    
(unless (fboundp 'jm_update_2) (defgeneric jm_update_2 (this p1 p2)))
(defmethod jm_update_2 ((this GDTiledScene) _image _milliseconds)
  (declare (ignorable this _image _milliseconds))
  (let (_map _frames _layer _size _offset _x _y _flags _count _sample _u _v _iy _ix _pixel _dx _dy _i)
  (declare (ignorable _map _frames _layer _size _offset _x _y _flags _count _sample _u _v _iy _ix _pixel _dx _dy _i))
    (block jreturn
        (setf _map (jm_get_1 (JR.lexicalField this 'f_maps) (JR.lexicalField this 'f_file)))
        (if (null _map)
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Unknown Tiled map " (JR.lexicalField this 'f_file))))))
        (if (and (and (slot-value _map 'f_animated) (> (JR.lexicalField this 'f_speed) 0.0d0)) (> (JR.lexicalField this 'f_fps) 0.0d0))
            (progn
            (setf (JR.lexicalField this 'f_elapsed) (+ (JR.lexicalField this 'f_elapsed) (* (* (* (coerce _milliseconds 'double-float) 0.001d0) (JR.lexicalField this 'f_fps)) (JR.lexicalField this 'f_speed))))
            (setf _frames (JR.i32 (JR.lexicalField this 'f_elapsed)))
            (setf (JR.lexicalField this 'f_tick) (JR.i32 (+ (JR.lexicalField this 'f_tick) _frames)))
            (setf (JR.lexicalField this 'f_elapsed) (- (JR.lexicalField this 'f_elapsed) (coerce _frames 'double-float)))))
        (if (and (and (and (= (JR.lexicalField this 'f_tick) (JR.lexicalField this 'f_lastFrame)) (= (JR.lexicalField this 'f_index) (JR.lexicalField this 'f_lastIndex))) (equal (JR.lexicalField this 'f_mode) (JR.lexicalField this 'f_lastMode))) (equal (JR.lexicalField this 'f_file) (JR.lexicalField this 'f_lastFile)))
            (progn
            (return-from jreturn)))
        (Arrays.jm_fill_2 (JR.lexicalField this 'f_frame) 0)
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length (slot-value _map 'f_layers))) do
                (block jcontinue
            (setf _layer (aref (slot-value _map 'f_layers) _i))
            (if (if (equal "index" (JR.lexicalField this 'f_mode)) (/= _i (JR.lexicalField this 'f_index)) (and (equal "visible" (JR.lexicalField this 'f_mode)) (= (aref _layer 0) 0)))
                (progn
                (return-from jcontinue)))
            (setf _size (slot-value _map 'f_tileSize))
            (setf _offset 1)
            (block jbreak (loop while (< _offset (length _layer)) do
                    (block jcontinue
                (setf _x (aref _layer (prog1 _offset (setf _offset (JR.i32 (+ _offset 1))))))
                (setf _y (aref _layer (prog1 _offset (setf _offset (JR.i32 (+ _offset 1))))))
                (setf _flags (aref _layer (prog1 _offset (setf _offset (JR.i32 (+ _offset 1))))))
                (setf _count (aref _layer (prog1 _offset (setf _offset (JR.i32 (+ _offset 1))))))
                (setf _sample (JR.i32 (+ _offset (JR.i32 (* (JR.floorMod (JR.lexicalField this 'f_tick) _count) 2)))))
                (setf _u (aref _layer _sample))
                (setf _v (aref _layer (JR.i32 (+ _sample 1))))
                (setf _offset (JR.i32 (+ _offset (JR.i32 (* _count 2)))))
                (progn
                    (setf _dy 0)
                    (block jbreak (loop while (< _dy _size) do
                        (block jcontinue
                    (if (or (< (JR.i32 (+ _y _dy)) 0) (>= (JR.i32 (+ _y _dy)) (JR.lexicalField this 'f_height)))
                        (progn
                        (return-from jcontinue)))
                    (setf _iy (if (= (logand _flags 2) 0) _dy (JR.i32 (- (JR.i32 (- _size 1)) _dy))))
                    (progn
                        (setf _dx 0)
                        (block jbreak (loop while (< _dx _size) do
                            (block jcontinue
                        (if (or (< (JR.i32 (+ _x _dx)) 0) (>= (JR.i32 (+ _x _dx)) (JR.lexicalField this 'f_width)))
                            (progn
                            (return-from jcontinue)))
                        (setf _ix (if (= (logand _flags 4) 0) _dx (JR.i32 (- (JR.i32 (- _size 1)) _dx))))
                        (setf _pixel (if (= (logand _flags 1) 0) (aref (JR.lexicalField this 'f_atlas) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _v _iy)) (JR.lexicalField this 'f_stride))) _u)) _ix))) (aref (JR.lexicalField this 'f_atlas) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _v _ix)) (JR.lexicalField this 'f_stride))) _u)) _iy)))))
                        (if (/= (JR.urshift _pixel 24) 0)
                            (progn
                            (setf (aref (JR.lexicalField this 'f_frame) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _y _dy)) (JR.lexicalField this 'f_width))) _x)) _dx))) _pixel))))
                            (setf _dx (JR.i32 (+ _dx 1)))))))
                        (setf _dy (JR.i32 (+ _dy 1))))))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (setf (JR.lexicalField this 'f_lastFrame) (JR.lexicalField this 'f_tick))
        (setf (JR.lexicalField this 'f_lastIndex) (JR.lexicalField this 'f_index))
        (setf (JR.lexicalField this 'f_lastMode) (JR.lexicalField this 'f_mode))
        (setf (JR.lexicalField this 'f_lastFile) (JR.lexicalField this 'f_file))
        (jm_setFrame_1 _image (JR.lexicalField this 'f_frame)))))


(JR.classPackage "GDTiledScene" "org.allbinary.game.layer")

