;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; One editable square-tile layer, with shared visual and platform state. 
(defclass GDMutableGrid (JObject)
  ((f_columns :initform 0)
   (f_rows :initform 0)
   (f_size :initform 0)
   (f_stride :initform 0)
   (f_ids :initform nil)
   (f_source :initform nil)
   (f_picture :initform nil)
   (f_solid :initform nil)
   (f_bounds :initform nil)))

(defvar GDMutableGrid.jcell_EMPTY :jnone)
(defun GDMutableGrid.jstatic_EMPTY ()
  (when (eq GDMutableGrid.jcell_EMPTY :jnone) (setf GDMutableGrid.jcell_EMPTY (GDMutableGrid.jnew_0)))
  GDMutableGrid.jcell_EMPTY)
(defun (setf GDMutableGrid.jstatic_EMPTY) (value) (setf GDMutableGrid.jcell_EMPTY value))

    
(defun GDMutableGrid.jnew_0 ()
  (let ((this (make-instance 'GDMutableGrid)))
    (GDMutableGrid.jinit_0 this)
    this))

(defun GDMutableGrid.jinit_0 (this)
  (declare (ignorable this))
    
    
    
    
    (setf (slot-value this 'f_ids) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_source) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_picture) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_solid) (JR.tagArray "Z" (JR.newArray nil 0)))
    (setf (slot-value this 'f_bounds) (JR.tagArray "I" (JR.newArray 0 0)))
  (let ()
    (block jreturn nil))
  this)

    
(defun GDMutableGrid.jnew_7 (_map _resource _columns _rows _size _cells _collision)
  (declare (ignorable _map _resource _columns _rows _size _cells _collision))
  (let ((this (make-instance 'GDMutableGrid)))
    (GDMutableGrid.jinit_7 this _map _resource _columns _rows _size _cells _collision)
    this))

(defun GDMutableGrid.jinit_7 (this _map _resource _columns _rows _size _cells _collision)
  (declare (ignorable this _map _resource _columns _rows _size _cells _collision))
    
    
    
    
    (setf (slot-value this 'f_ids) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_source) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_picture) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_solid) (JR.tagArray "Z" (JR.newArray nil 0)))
    (setf (slot-value this 'f_bounds) (JR.tagArray "I" (JR.newArray 0 0)))
  (let (_image _token _tokens _i)
  (declare (ignorable _image _token _tokens _i))
    (block jreturn
        (setf (JR.lexicalField this 'f_columns) _columns)
        (setf (JR.lexicalField this 'f_rows) _rows)
        (setf (JR.lexicalField this 'f_size) _size)
        (setf _image (GDWorldImage.jm_load_1 _resource))
        (setf (JR.lexicalField this 'f_stride) (jm_getWidth_0 _image))
        (setf (JR.lexicalField this 'f_source) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_stride) (jm_getHeight_0 _image))))))
        (jm_getRGB_7 _image (JR.lexicalField this 'f_source) 0 (JR.lexicalField this 'f_stride) 0 0 (JR.lexicalField this 'f_stride) (jm_getHeight_0 _image))
        (setf (JR.lexicalField this 'f_solid) (JR.tagArray "Z" (JR.newArray nil (JR.i32 (* (JR.idiv (JR.lexicalField this 'f_stride) _size) (JR.idiv (jm_getHeight_0 _image) _size))))))
        (let* ((jitems (JR.split _collision ",")) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_token (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (if (not (= (length (JR.trim _token)) 0))
                (progn
                (setf (aref (JR.lexicalField this 'f_solid) (Integer.jm_parseInt_1 (JR.trim _token))) t))))))))
        (setf (JR.lexicalField this 'f_picture) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.i32 (* (JR.i32 (* _columns _rows)) _size)) _size)))))
        (setf _tokens (JR.split _cells ","))
        (if (/= (length _tokens) (JR.i32 (* _columns _rows)))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Bad grid length"))))
        (setf (JR.lexicalField this 'f_ids) (JR.tagArray "I" (JR.newArray 0 (length _tokens))))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_ids))) do
                (block jcontinue
            (setf (aref (JR.lexicalField this 'f_ids) _i) (Integer.jm_parseInt_1 (aref _tokens _i)))
            (jm_copyCell_1 this _i))
                (setf _i (JR.i32 (+ _i 1))))))
        (jm_rebuild_1 this _map)))
  this)

    
(unless (fboundp 'jm_copyCell_1) (defgeneric jm_copyCell_1 (this p1)))
(defmethod jm_copyCell_1 ((this GDMutableGrid) _at)
  (declare (ignorable this _at))
  (let (_id _across _from _width _to _y)
  (declare (ignorable _id _across _from _width _to _y))
    (block jreturn
        (setf _id (aref (JR.lexicalField this 'f_ids) _at))
        (setf _across (JR.idiv (JR.lexicalField this 'f_stride) (JR.lexicalField this 'f_size)))
        (setf _from (JR.i32 (* (JR.i32 (+ (JR.i32 (* (JR.idiv _id _across) (JR.lexicalField this 'f_stride))) (rem _id _across))) (JR.lexicalField this 'f_size))))
        (setf _width (JR.i32 (* (JR.lexicalField this 'f_columns) (JR.lexicalField this 'f_size))))
        (setf _to (JR.i32 (* (JR.i32 (+ (JR.i32 (* (JR.idiv _at (JR.lexicalField this 'f_columns)) _width)) (rem _at (JR.lexicalField this 'f_columns)))) (JR.lexicalField this 'f_size))))
        (progn
            (setf _y 0)
            (block jbreak (loop while (< _y (JR.lexicalField this 'f_size)) do
                (block jcontinue
            (if (< _id 0)
                (progn
                (Arrays.jm_fill_4 (JR.lexicalField this 'f_picture) (JR.i32 (+ _to (JR.i32 (* _y _width)))) (JR.i32 (+ (JR.i32 (+ _to (JR.i32 (* _y _width)))) (JR.lexicalField this 'f_size))) 0))
                (progn
                (JR.arraycopy (JR.lexicalField this 'f_source) (JR.i32 (+ _from (JR.i32 (* _y (JR.lexicalField this 'f_stride))))) (JR.lexicalField this 'f_picture) (JR.i32 (+ _to (JR.i32 (* _y _width)))) (JR.lexicalField this 'f_size)))))
                (setf _y (JR.i32 (+ _y 1)))))))))

    
(unless (fboundp 'jm_rebuild_1) (defgeneric jm_rebuild_1 (this p1)))
(defmethod jm_rebuild_1 ((this GDMutableGrid) _map)
  (declare (ignorable this _map))
  (let (_rectangles _used _id _x _y _left _top _i _r)
  (declare (ignorable _rectangles _used _id _x _y _left _top _i _r))
    (block jreturn
        (jm_setFrame_1 (aref (slot-value _map 'f_worldImage) 0) (JR.lexicalField this 'f_picture))
        (setf _rectangles (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (length (JR.lexicalField this 'f_ids)) 4)))))
        (setf _used 0)
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_ids))) do
                (block jcontinue
            (setf _id (aref (JR.lexicalField this 'f_ids) _i))
            (if (or (< _id 0) (not (aref (JR.lexicalField this 'f_solid) _id)))
                (progn
                (return-from jcontinue)))
            (setf _x (rem _i (JR.lexicalField this 'f_columns)))
            (setf _y (JR.idiv _i (JR.lexicalField this 'f_columns)))
            (setf _left (JR.idiv (JR.i32 (* _x (slot-value (slot-value _map 'f_gdObject) 'f_width))) (JR.lexicalField this 'f_columns)))
            (setf _top (JR.idiv (JR.i32 (* _y (slot-value (slot-value _map 'f_gdObject) 'f_height))) (JR.lexicalField this 'f_rows)))
            (setf (aref _rectangles (prog1 _used (setf _used (JR.i32 (+ _used 1))))) _left)
            (setf (aref _rectangles (prog1 _used (setf _used (JR.i32 (+ _used 1))))) _top)
            (setf (aref _rectangles (prog1 _used (setf _used (JR.i32 (+ _used 1))))) (JR.i32 (- (JR.idiv (JR.i32 (* (JR.i32 (+ _x 1)) (slot-value (slot-value _map 'f_gdObject) 'f_width))) (JR.lexicalField this 'f_columns)) _left)))
            (setf (aref _rectangles (prog1 _used (setf _used (JR.i32 (+ _used 1))))) (JR.i32 (- (JR.idiv (JR.i32 (* (JR.i32 (+ _y 1)) (slot-value (slot-value _map 'f_gdObject) 'f_height))) (JR.lexicalField this 'f_rows)) _top))))
                (setf _i (JR.i32 (+ _i 1))))))
        (setf (JR.lexicalField this 'f_bounds) (Arrays.jm_copyOf_2 _rectangles _used))
        (setf (slot-value _map 'f_tileSurfaces) (Arrays.jm_copyOf_2 (JR.lexicalField this 'f_bounds) (length (JR.lexicalField this 'f_bounds))))
        (progn
            (setf _r 0)
            (block jbreak (loop while (< _r _used) do
                (block jcontinue
            (setf (aref (slot-value _map 'f_tileSurfaces) (JR.i32 (+ _r 2))) (JR.i32 (+ (aref (slot-value _map 'f_tileSurfaces) (JR.i32 (+ _r 2))) (aref (slot-value _map 'f_tileSurfaces) _r))))
            (setf (aref (slot-value _map 'f_tileSurfaces) (JR.i32 (+ _r 3))) (JR.i32 (+ (aref (slot-value _map 'f_tileSurfaces) (JR.i32 (+ _r 3))) (aref (slot-value _map 'f_tileSurfaces) (JR.i32 (+ _r 1)))))))
                (setf _r (JR.i32 (+ _r 4)))))))))

    
(unless (fboundp 'jm_at_2) (defgeneric jm_at_2 (this p1 p2)))
(defmethod jm_at_2 ((this GDMutableGrid) _map _cursor)
  (declare (ignorable this _map _cursor))
  (let (_x _y)
  (declare (ignorable _x _y))
    (block jreturn
        (setf _x (JR.i32 (- (jm_CenterX_0 (slot-value _cursor 'f_gdObject)) (jm_X_0 (slot-value _map 'f_gdObject)))))
        (setf _y (JR.i32 (- (jm_CenterY_0 (slot-value _cursor 'f_gdObject)) (jm_Y_0 (slot-value _map 'f_gdObject)))))
        (if (or (or (or (< _x 0) (< _y 0)) (>= _x (slot-value (slot-value _map 'f_gdObject) 'f_width))) (>= _y (slot-value (slot-value _map 'f_gdObject) 'f_height)))
            (progn
            (return-from jreturn (JR.i32 (- 1)))))
        (return-from jreturn (JR.i32 (+ (JR.i32 (* (JR.idiv (JR.i32 (* _y (JR.lexicalField this 'f_rows))) (slot-value (slot-value _map 'f_gdObject) 'f_height)) (JR.lexicalField this 'f_columns))) (JR.idiv (JR.i32 (* _x (JR.lexicalField this 'f_columns))) (slot-value (slot-value _map 'f_gdObject) 'f_width))))))))

    
(unless (fboundp 'jm_id_1) (defgeneric jm_id_1 (this p1)))
(defmethod jm_id_1 ((this GDMutableGrid) _cell)
  (declare (ignorable this _cell))
  (let ()
    (block jreturn
        (return-from jreturn (if (or (< _cell 0) (>= _cell (length (JR.lexicalField this 'f_ids)))) (JR.i32 (- 1)) (aref (JR.lexicalField this 'f_ids) _cell))))))

    
(unless (fboundp 'jm_set_3) (defgeneric jm_set_3 (this p1 p2 p3)))
(defmethod jm_set_3 ((this GDMutableGrid) _map _cell _value)
  (declare (ignorable this _map _cell _value))
  (let ()
    (block jreturn
        (if (or (or (or (or (< _cell 0) (>= _cell (length (JR.lexicalField this 'f_ids)))) (< _value (JR.i32 (- 1)))) (>= _value (length (JR.lexicalField this 'f_solid)))) (= (aref (JR.lexicalField this 'f_ids) _cell) _value))
            (progn
            (return-from jreturn)))
        (setf (aref (JR.lexicalField this 'f_ids) _cell) _value)
        (jm_copyCell_1 this _cell)
        (jm_rebuild_1 this _map))))

    
(unless (fboundp 'jm_snap_3) (defgeneric jm_snap_3 (this p1 p2 p3)))
(defmethod jm_snap_3 ((this GDMutableGrid) _map _cursor _cell)
  (declare (ignorable this _map _cursor _cell))
  (let (_x _y)
  (declare (ignorable _x _y))
    (block jreturn
        (if (< _cell 0)
            (progn
            (return-from jreturn)))
        (setf _x (JR.i32 (+ (jm_X_0 (slot-value _map 'f_gdObject)) (JR.idiv (JR.i32 (* (JR.i32 (+ (JR.i32 (* 2 (rem _cell (JR.lexicalField this 'f_columns)))) 1)) (slot-value (slot-value _map 'f_gdObject) 'f_width))) (JR.i32 (* 2 (JR.lexicalField this 'f_columns)))))))
        (setf _y (JR.i32 (+ (jm_Y_0 (slot-value _map 'f_gdObject)) (JR.idiv (JR.i32 (* (JR.i32 (+ (JR.i32 (* 2 (JR.idiv _cell (JR.lexicalField this 'f_columns)))) 1)) (slot-value (slot-value _map 'f_gdObject) 'f_height))) (JR.i32 (* 2 (JR.lexicalField this 'f_rows)))))))
        (jm_setPosition_3 _cursor (JR.i32 (- _x (JR.idiv (slot-value (slot-value _cursor 'f_gdObject) 'f_width) 2))) (JR.i32 (- _y (JR.idiv (slot-value (slot-value _cursor 'f_gdObject) 'f_height) 2))) (jm_getZP_0 _cursor))
        (jm_updateGDObject_1 _cursor 0))))


(JR.classPackage "GDMutableGrid" "org.allbinary.game.layer")

