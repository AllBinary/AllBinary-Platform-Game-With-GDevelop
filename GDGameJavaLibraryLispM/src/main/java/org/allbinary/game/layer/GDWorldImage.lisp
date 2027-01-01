;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Unscaled single-frame scene images, projected around the sprite center. 
(defclass GDWorldImage (JObject)
  ((f_source :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_original :initform nil)
   (f_suppliedFrame :initform nil)
   (f_rotated :initform nil)
   (f_lastWidth :initform 0)
   (f_lastHeight :initform 0)
   (f_lastAngle :initform 0)
   (f_panelPixels :initform nil)
   (f_panelWidth :initform 0)
   (f_panelHeight :initform 0)
   (f_panelBorders :initform nil)
   (f_tiledPanel :initform nil)
   (f_lastAlpha :initform 0)
   (f_translucent :initform nil)
   (f_repeated :initform nil)
   (f_lastTint :initform 0)))

(defclass GDWorldImage_Source (JObject)
  ())

(defun GDWorldImage_Source.jnew_0 ()
  (let ((this (make-instance 'GDWorldImage_Source)))
    (JR.rememberOuter this)
    (GDWorldImage_Source.jinit_0 this)
    this))

(defun GDWorldImage_Source.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_load_1) (defgeneric jm_load_1 (this p1)))
(defmethod jm_load_1 ((this GDWorldImage_Source) _resource)
  (declare (ignorable this _resource))
  (let ()
    (block jreturn
            (return-from jreturn (Image.jm_createImage_1 (JR.concat "/" _resource))))))


(defvar GDWorldImage.jcell_loader :jnone)
(defun GDWorldImage.jstatic_loader ()
  (when (eq GDWorldImage.jcell_loader :jnone) (setf GDWorldImage.jcell_loader (GDWorldImage_Source.jnew_0)))
  GDWorldImage.jcell_loader)
(defun (setf GDWorldImage.jstatic_loader) (value) (setf GDWorldImage.jcell_loader value))

    
(unless (fboundp 'jm_setFrame_1) (defgeneric jm_setFrame_1 (this p1)))
(defmethod jm_setFrame_1 ((this GDWorldImage) _pixels)
  (declare (ignorable this _pixels))
  (let ()
    (block jreturn
        (if (/= (length _pixels) (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" "Incorrect frame dimensions"))))
        (if (/= (length (JR.lexicalField this 'f_original)) (length _pixels))
            (progn
            (setf (JR.lexicalField this 'f_original) (JR.tagArray "I" (JR.newArray 0 (length _pixels))))))
        (JR.arraycopy _pixels 0 (JR.lexicalField this 'f_original) 0 (length _pixels))
        (setf (JR.lexicalField this 'f_suppliedFrame) t)
        (setf (JR.lexicalField this 'f_lastAngle) (JR.i32 (- 1))))))

    
(defun GDWorldImage.jm_install_1 (_loader)
  (declare (ignorable _loader))
  (let ()
    (block jreturn
        (setf (GDWorldImage.jstatic_loader) _loader))))

    
(defun GDWorldImage.jm_load_1 (_resource)
  (declare (ignorable _resource))
  (let ()
    (block jreturn
        (return-from jreturn (jm_load_1 (GDWorldImage.jstatic_loader) _resource)))))

    
(defun GDWorldImage.jnew_1 (_resource)
  (declare (ignorable _resource))
  (let ((this (make-instance 'GDWorldImage)))
    (GDWorldImage.jinit_1 this _resource)
    this))

(defun GDWorldImage.jinit_1 (this _resource)
  (JR.overload (list
    (list (function GDWorldImage.jinit_1__1) (list "?" "S"))
    (list (function GDWorldImage.jinit_1__2) (list "?" "L:Image"))) this _resource))

(defun GDWorldImage.jinit_1__1 (this _resource)
  (declare (ignorable this _resource))
    
    
    
    (setf (slot-value this 'f_original) (JR.tagArray "I" (JR.newArray 0 0)))
    
    (setf (slot-value this 'f_rotated) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    (setf (slot-value this 'f_lastAngle) (JR.i32 (- 1)))
    (setf (slot-value this 'f_panelPixels) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    (setf (slot-value this 'f_panelBorders) (JR.tagArray "I" (JR.newArray 0 0)))
    
    (setf (slot-value this 'f_lastAlpha) 255)
    (setf (slot-value this 'f_translucent) (JR.newArray nil 0))
    (setf (slot-value this 'f_repeated) (JR.newArray nil 0))
    (setf (slot-value this 'f_lastTint) (JR.i32 #xffffffff))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_source) (GDWorldImage.jm_load_1 _resource))
        (setf (JR.lexicalField this 'f_width) (jm_getWidth_0 (JR.lexicalField this 'f_source)))
        (setf (JR.lexicalField this 'f_height) (jm_getHeight_0 (JR.lexicalField this 'f_source)))))
  this)

    
(unless (fboundp 'jm_getSource_0) (defgeneric jm_getSource_0 (this)))
(defmethod jm_getSource_0 ((this GDWorldImage))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_source)))))

    
(defun GDWorldImage.jinit_1__2 (this _image)
  (declare (ignorable this _image))
    
    
    
    (setf (slot-value this 'f_original) (JR.tagArray "I" (JR.newArray 0 0)))
    
    (setf (slot-value this 'f_rotated) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    (setf (slot-value this 'f_lastAngle) (JR.i32 (- 1)))
    (setf (slot-value this 'f_panelPixels) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    (setf (slot-value this 'f_panelBorders) (JR.tagArray "I" (JR.newArray 0 0)))
    
    (setf (slot-value this 'f_lastAlpha) 255)
    (setf (slot-value this 'f_translucent) (JR.newArray nil 0))
    (setf (slot-value this 'f_repeated) (JR.newArray nil 0))
    (setf (slot-value this 'f_lastTint) (JR.i32 #xffffffff))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_source) _image)
        (setf (JR.lexicalField this 'f_width) (jm_getWidth_0 _image))
        (setf (JR.lexicalField this 'f_height) (jm_getHeight_0 _image))))
  this)

    
(unless (fboundp 'jm_filter_3) (defgeneric jm_filter_3 (this p1 p2 p3)))
(defmethod jm_filter_3 ((this GDWorldImage) _type _amount _color)
  (declare (ignorable this _type _amount _color))
  (let (_pixels _result _size _pixelate _index _col _row _sx _sy _x _y)
  (declare (ignorable _pixels _result _size _pixelate _index _col _row _sx _sy _x _y))
    (block jreturn
        (setf _pixels (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))))
        (setf _result (JR.tagArray "I" (JR.newArray 0 (length _pixels))))
        (jm_getRGB_7 (JR.lexicalField this 'f_source) _pixels 0 (JR.lexicalField this 'f_width) 0 0 (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))
        (setf _size (max 1 (min _amount (max (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height)))))
        (setf _pixelate (equal _type "Pixelate"))
        (progn
            (setf _y 0)
            (block jbreak (loop while (< _y (JR.lexicalField this 'f_height)) do
                (block jcontinue
            (progn
                (setf _x 0)
                (block jbreak (loop while (< _x (JR.lexicalField this 'f_width)) do
                    (block jcontinue
                (setf _index (JR.i32 (+ (JR.i32 (* _y (JR.lexicalField this 'f_width))) _x)))
                (if _pixelate
                    (progn
                    (setf _sx (min (JR.i32 (- (JR.lexicalField this 'f_width) 1)) (JR.i32 (+ (JR.i32 (* (JR.idiv _x _size) _size)) (JR.idiv _size 2)))))
                    (setf _sy (min (JR.i32 (- (JR.lexicalField this 'f_height) 1)) (JR.i32 (+ (JR.i32 (* (JR.idiv _y _size) _size)) (JR.idiv _size 2)))))
                    (setf (aref _result _index) (aref _pixels (JR.i32 (+ (JR.i32 (* _sy (JR.lexicalField this 'f_width))) _sx)))))
                    (progn
                    (setf (aref _result _index) (aref _pixels _index))
                    (if (> (JR.urshift (aref _pixels _index) 24) 0)
                        (progn
                        (return-from jcontinue)))
                    (progn
                        (setf _row (max 0 (JR.i32 (- _y _size))))
                        (block jbreak (loop while (<= _row (min (JR.i32 (- (JR.lexicalField this 'f_height) 1)) (JR.i32 (+ _y _size)))) do
                            (block jcontinue
                        (progn
                            (setf _col (max 0 (JR.i32 (- _x _size))))
                            (block jbreak (loop while (<= _col (min (JR.i32 (- (JR.lexicalField this 'f_width) 1)) (JR.i32 (+ _x _size)))) do
                                (block jcontinue
                            (if (and (<= (JR.i32 (+ (JR.i32 (* (JR.i32 (- _col _x)) (JR.i32 (- _col _x)))) (JR.i32 (* (JR.i32 (- _row _y)) (JR.i32 (- _row _y)))))) (JR.i32 (* _size _size))) (> (JR.urshift (aref _pixels (JR.i32 (+ (JR.i32 (* _row (JR.lexicalField this 'f_width))) _col))) 24) 0))
                                (progn
                                (setf (aref _result _index) _color)
                                (return-from jbreak))))
                                (setf _col (JR.i32 (+ _col 1))))))
                        (if (= (aref _result _index) _color)
                            (progn
                            (return-from jbreak))))
                            (setf _row (JR.i32 (+ _row 1)))))))))
                    (setf _x (JR.i32 (+ _x 1)))))))
                (setf _y (JR.i32 (+ _y 1))))))
        (return-from jreturn (GDWorldImage.jnew_1 (Image.jm_createRGBImage_4 _result (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) t))))))

    
(defun GDWorldImage.jm_panelCoordinate_6 (_position _span _sourceSpan _start _end _tiled)
  (declare (ignorable _position _span _sourceSpan _start _end _tiled))
  (let (_first _last _center)
  (declare (ignorable _first _last _center))
    (block jreturn
        (setf _first (max 0 (min _start (min _sourceSpan _span))))
        (setf _last (max 0 (min _end (JR.i32 (- (min _sourceSpan _span) _first)))))
        (if (< _position _first)
            (progn
            (return-from jreturn _position)))
        (if (>= _position (JR.i32 (- _span _last)))
            (progn
            (return-from jreturn (JR.i32 (- _sourceSpan (JR.i32 (- _span _position)))))))
        (setf _center (JR.i32 (- (JR.i32 (- _sourceSpan _first)) _last)))
        (if (<= _center 0)
            (progn
            (return-from jreturn (min _first (JR.i32 (- _sourceSpan 1))))))
        (return-from jreturn (JR.i32 (+ _first (if _tiled (rem (JR.i32 (- _position _first)) _center) (JR.idiv (JR.i32 (* (JR.i32 (- _position _first)) _center)) (JR.i32 (- (JR.i32 (- _span _first)) _last))))))))))

    
(unless (fboundp 'jm_panel_7) (defgeneric jm_panel_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_panel_7 ((this GDWorldImage) _graphics _x _y _w _h _borders _tiled)
  (declare (ignorable this _graphics _x _y _w _h _borders _tiled))
  (let (_sy _sx _col _row)
  (declare (ignorable _sy _sx _col _row))
    (block jreturn
        (if (or (or (<= _w 0) (<= _h 0)) (> (JR.i64 (* (JR.i64 _w) (JR.i64 _h))) 4194304))
            (progn
            (return-from jreturn)))
        (if (or (or (or (/= (JR.lexicalField this 'f_panelWidth) _w) (/= (JR.lexicalField this 'f_panelHeight) _h)) (not (eq (JR.lexicalField this 'f_panelBorders) _borders))) (not (eq (JR.lexicalField this 'f_tiledPanel) _tiled)))
            (progn
            (if (= (length (JR.lexicalField this 'f_original)) 0)
                (progn
                (setf (JR.lexicalField this 'f_original) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))))
                (jm_getRGB_7 (JR.lexicalField this 'f_source) (JR.lexicalField this 'f_original) 0 (JR.lexicalField this 'f_width) 0 0 (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))
            (if (/= (length (JR.lexicalField this 'f_panelPixels)) (JR.i32 (* _w _h)))
                (progn
                (setf (JR.lexicalField this 'f_panelPixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _w _h)))))))
            (progn
                (setf _row 0)
                (block jbreak (loop while (< _row _h) do
                    (block jcontinue
                (setf _sy (GDWorldImage.jm_panelCoordinate_6 _row _h (JR.lexicalField this 'f_height) (aref _borders 1) (aref _borders 3) _tiled))
                (progn
                    (setf _col 0)
                    (block jbreak (loop while (< _col _w) do
                        (block jcontinue
                    (setf _sx (GDWorldImage.jm_panelCoordinate_6 _col _w (JR.lexicalField this 'f_width) (aref _borders 0) (aref _borders 2) _tiled))
                    (setf (aref (JR.lexicalField this 'f_panelPixels) (JR.i32 (+ (JR.i32 (* _row _w)) _col))) (aref (JR.lexicalField this 'f_original) (JR.i32 (+ (JR.i32 (* _sy (JR.lexicalField this 'f_width))) _sx)))))
                        (setf _col (JR.i32 (+ _col 1)))))))
                    (setf _row (JR.i32 (+ _row 1))))))
            (setf (JR.lexicalField this 'f_panelWidth) _w)
            (setf (JR.lexicalField this 'f_panelHeight) _h)
            (setf (JR.lexicalField this 'f_panelBorders) _borders)
            (setf (JR.lexicalField this 'f_tiledPanel) _tiled)))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_panelPixels) 0 _w _x _y _w _h t))))

    
(unless (fboundp 'jm_tileImage_1) (defgeneric jm_tileImage_1 (this p1)))
(defmethod jm_tileImage_1 ((this GDWorldImage) _opacity)
  (declare (ignorable this _opacity))
  (let (_tinted _alpha _i)
  (declare (ignorable _tinted _alpha _i))
    (block jreturn
        (if (>= _opacity 255)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_source))))
        (if (/= (JR.lexicalField this 'f_lastAlpha) _opacity)
            (progn
            (setf _tinted (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))))
            (jm_getRGB_7 (JR.lexicalField this 'f_source) _tinted 0 (JR.lexicalField this 'f_width) 0 0 (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (length _tinted)) do
                    (block jcontinue
                (setf _alpha (JR.idiv (JR.i32 (* (JR.urshift (aref _tinted _i) 24) _opacity)) 255))
                (setf (aref _tinted _i) (logior (logand (aref _tinted _i) #xffffff) (JR.i32 (ash _alpha (logand 24 31))))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (setf (JR.lexicalField this 'f_translucent) (vector (Image.jm_createRGBImage_4 _tinted (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) t)))
            (setf (JR.lexicalField this 'f_lastAlpha) _opacity)))
        (return-from jreturn (aref (JR.lexicalField this 'f_translucent) 0)))))

    
(unless (fboundp 'jm_repeatedTile_0) (defgeneric jm_repeatedTile_0 (this)))
(defmethod jm_repeatedTile_0 ((this GDWorldImage))
  (declare (ignorable this))
  (let (_width _height _sourcePixels _pixels _x _y)
  (declare (ignorable _width _height _sourcePixels _pixels _x _y))
    (block jreturn
        (if (= (length (JR.lexicalField this 'f_repeated)) 0)
            (progn
            (setf _width (JR.i32 (* (JR.idiv 256 (JR.lexicalField this 'f_width)) (JR.lexicalField this 'f_width))))
            (setf _height (JR.i32 (* (JR.idiv 256 (JR.lexicalField this 'f_height)) (JR.lexicalField this 'f_height))))
            (setf _sourcePixels (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))))
            (jm_getRGB_7 (JR.lexicalField this 'f_source) _sourcePixels 0 (JR.lexicalField this 'f_width) 0 0 (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))
            (setf _pixels (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))
            (progn
                (setf _y 0)
                (block jbreak (loop while (< _y _height) do
                    (block jcontinue
                (progn
                    (setf _x 0)
                    (block jbreak (loop while (< _x _width) do
                        (block jcontinue
                    (JR.arraycopy _sourcePixels (JR.i32 (* (rem _y (JR.lexicalField this 'f_height)) (JR.lexicalField this 'f_width))) _pixels (JR.i32 (+ (JR.i32 (* _y _width)) _x)) (JR.lexicalField this 'f_width)))
                        (setf _x (JR.i32 (+ _x (JR.lexicalField this 'f_width))))))))
                    (setf _y (JR.i32 (+ _y 1))))))
            (setf (JR.lexicalField this 'f_repeated) (vector (Image.jm_createRGBImage_4 _pixels _width _height t)))))
        (return-from jreturn (aref (JR.lexicalField this 'f_repeated) 0)))))

    
(unless (fboundp 'jm_tile_8) (defgeneric jm_tile_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_tile_8 ((this GDWorldImage) _graphics _x _y _w _h _offsetX _offsetY _opacity)
  (declare (ignorable this _graphics _x _y _w _h _offsetX _offsetY _opacity))
  (let (_repeat _tile _tileWidth _tileHeight _left _top _right _bottom _sy _rows _sx _columns _col _row)
  (declare (ignorable _repeat _tile _tileWidth _tileHeight _left _top _right _bottom _sy _rows _sx _columns _col _row))
    (block jreturn
        (if (<= _opacity 0)
            (progn
            (return-from jreturn)))
        (setf _repeat (and (and (and (and (and (and (not (JR.lexicalField this 'f_suppliedFrame)) (>= _opacity 255)) (> (JR.lexicalField this 'f_width) 0)) (> (JR.lexicalField this 'f_height) 0)) (<= (JR.lexicalField this 'f_width) 128)) (<= (JR.lexicalField this 'f_height) 128)) (> (JR.i64 (* (JR.i64 _w) (JR.i64 _h))) (JR.i64 (* 256 256)))))
        (setf _tile (if (JR.lexicalField this 'f_suppliedFrame) (JR.lexicalField this 'f_source) (if _repeat (jm_repeatedTile_0 this) (jm_tileImage_1 this _opacity))))
        (setf _tileWidth (jm_getWidth_0 _tile))
        (setf _tileHeight (jm_getHeight_0 _tile))
        (setf _left (max _x (jm_getClipX_0 _graphics)))
        (setf _top (max _y (jm_getClipY_0 _graphics)))
        (setf _right (min (JR.i32 (+ _x _w)) (JR.i32 (+ (jm_getClipX_0 _graphics) (jm_getClipWidth_0 _graphics)))))
        (setf _bottom (min (JR.i32 (+ _y _h)) (JR.i32 (+ (jm_getClipY_0 _graphics) (jm_getClipHeight_0 _graphics)))))
        (progn
            (setf _row _top)
            (block jbreak (loop while (< _row _bottom) do
                (block jcontinue
            (setf _sy (JR.floorMod (JR.i32 (+ (JR.i32 (- _row _y)) _offsetY)) _tileHeight))
            (setf _rows (min (JR.i32 (- _tileHeight _sy)) (JR.i32 (- _bottom _row))))
            (progn
                (setf _col _left)
                (block jbreak (loop while (< _col _right) do
                    (block jcontinue
                (setf _sx (JR.floorMod (JR.i32 (+ (JR.i32 (- _col _x)) _offsetX)) _tileWidth))
                (setf _columns (min (JR.i32 (- _tileWidth _sx)) (JR.i32 (- _right _col))))
                (if (JR.lexicalField this 'f_suppliedFrame)
                    (progn
                    (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_original) (JR.i32 (+ (JR.i32 (* _sy _tileWidth)) _sx)) _tileWidth _col _row _columns _rows t))
                    (progn
                    (jm_drawRegion_9 _graphics _tile _sx _sy _columns _rows 0 _col _row (logior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP)))))
                (setf _col (JR.i32 (+ _col _columns)))))))
            (setf _row (JR.i32 (+ _row _rows))))))))))

    
(unless (fboundp 'jm_region_7) (defgeneric jm_region_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_region_7 ((this GDWorldImage) _graphics _x _y _maskX _maskY _maskWidth _maskHeight)
  (declare (ignorable this _graphics _x _y _maskX _maskY _maskWidth _maskHeight))
  (let (_left _top _right _bottom)
  (declare (ignorable _left _top _right _bottom))
    (block jreturn
        (setf _left (max _x _maskX))
        (setf _top (max _y _maskY))
        (setf _right (min (JR.i32 (+ _x (JR.lexicalField this 'f_width))) (JR.i32 (+ _maskX _maskWidth))))
        (setf _bottom (min (JR.i32 (+ _y (JR.lexicalField this 'f_height))) (JR.i32 (+ _maskY _maskHeight))))
        (if (and (< _left _right) (< _top _bottom))
            (progn
            (jm_drawRegion_9 _graphics (JR.lexicalField this 'f_source) (JR.i32 (- _left _x)) (JR.i32 (- _top _y)) (JR.i32 (- _right _left)) (JR.i32 (- _bottom _top)) 0 _left _top (logior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP))))))))

    
(defun GDWorldImage.jm_tint_2 (_pixel _tint)
  (declare (ignorable _pixel _tint))
  (let (_alpha _red _green _blue)
  (declare (ignorable _alpha _red _green _blue))
    (block jreturn
        (if (= _tint (JR.i32 #xffffffff))
            (progn
            (return-from jreturn _pixel)))
        (setf _alpha (JR.idiv (JR.i32 (* (JR.urshift _pixel 24) (JR.urshift _tint 24))) 255))
        (setf _red (JR.idiv (JR.i32 (* (logand (ash _pixel (- (logand 16 31))) 255) (logand (ash _tint (- (logand 16 31))) 255))) 255))
        (setf _green (JR.idiv (JR.i32 (* (logand (ash _pixel (- (logand 8 31))) 255) (logand (ash _tint (- (logand 8 31))) 255))) 255))
        (setf _blue (JR.idiv (JR.i32 (* (logand _pixel 255) (logand _tint 255))) 255))
        (return-from jreturn (logior (logior (logior (JR.i32 (ash _alpha (logand 24 31))) (JR.i32 (ash _red (logand 16 31)))) (JR.i32 (ash _green (logand 8 31)))) _blue)))))

    
(unless (fboundp 'jm_draw_6) (defgeneric jm_draw_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_draw_6 ((this GDWorldImage) _graphics _x _y _angle _w _h)
  (declare (ignorable this _graphics _x _y _angle _w _h))
  (let ()
    (block jreturn
        (jm_draw_7 this _graphics _x _y _angle _w _h (JR.i32 #xffffffff)))))

    
(unless (fboundp 'jm_draw_7) (defgeneric jm_draw_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_draw_7 ((this GDWorldImage) _graphics _x _y _angle _w _h _tint)
  (declare (ignorable this _graphics _x _y _angle _w _h _tint))
  (let (_heading _left _top _right _bottom _columns _rows _drawX _drawY _cos _sin _dy _dx _sx _sy _col _row)
  (declare (ignorable _heading _left _top _right _bottom _columns _rows _drawX _drawY _cos _sin _dy _dx _sx _sy _col _row))
    (block jreturn
        (if (or (<= _w 0) (<= _h 0))
            (progn
            (return-from jreturn)))
        (setf _heading (JR.floorMod _angle 360))
        (if (and (and (and (and (JR.lexicalField this 'f_suppliedFrame) (= _heading 0)) (= _w (JR.lexicalField this 'f_width))) (= _h (JR.lexicalField this 'f_height))) (= _tint (JR.i32 #xffffffff)))
            (progn
            (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_original) 0 _w _x _y _w _h t)
            (return-from jreturn)))
        (if (and (not (JR.lexicalField this 'f_suppliedFrame)) (or (and (and (and (= _tint (JR.i32 #xffffffff)) (= _heading 0)) (= _w (JR.lexicalField this 'f_width))) (= _h (JR.lexicalField this 'f_height))) (> (JR.i64 (* (JR.i64 _w) (JR.i64 _h))) 1048576)))
            (progn
            (setf _left (max _x (jm_getClipX_0 _graphics)))
            (setf _top (max _y (jm_getClipY_0 _graphics)))
            (setf _right (min (JR.i32 (+ _x (JR.lexicalField this 'f_width))) (JR.i32 (+ (jm_getClipX_0 _graphics) (jm_getClipWidth_0 _graphics)))))
            (setf _bottom (min (JR.i32 (+ _y (JR.lexicalField this 'f_height))) (JR.i32 (+ (jm_getClipY_0 _graphics) (jm_getClipHeight_0 _graphics)))))
            (if (and (< _left _right) (< _top _bottom))
                (progn
                (jm_drawRegion_9 _graphics (JR.lexicalField this 'f_source) (JR.i32 (- _left _x)) (JR.i32 (- _top _y)) (JR.i32 (- _right _left)) (JR.i32 (- _bottom _top)) 0 _left _top (logior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP)))))
            (return-from jreturn)))
        (setf _columns (if (= _heading 0) _w (JR.i32 (fceiling (JR.hypot _w _h)))))
        (setf _rows (if (= _heading 0) _h _columns))
        (setf _drawX (JR.i32 (+ _x (JR.idiv (JR.i32 (- _w _columns)) 2))))
        (setf _drawY (JR.i32 (+ _y (JR.idiv (JR.i32 (- _h _rows)) 2))))
        (if (or (or (or (<= (JR.i32 (+ _drawX _columns)) (jm_getClipX_0 _graphics)) (<= (JR.i32 (+ _drawY _rows)) (jm_getClipY_0 _graphics))) (>= _drawX (JR.i32 (+ (jm_getClipX_0 _graphics) (jm_getClipWidth_0 _graphics))))) (>= _drawY (JR.i32 (+ (jm_getClipY_0 _graphics) (jm_getClipHeight_0 _graphics)))))
            (progn
            (return-from jreturn)))
        (if (= (length (JR.lexicalField this 'f_original)) 0)
            (progn
            (setf (JR.lexicalField this 'f_original) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))))
            (jm_getRGB_7 (JR.lexicalField this 'f_source) (JR.lexicalField this 'f_original) 0 (JR.lexicalField this 'f_width) 0 0 (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))
        (if (/= (length (JR.lexicalField this 'f_rotated)) (JR.i32 (* _columns _rows)))
            (progn
            (setf (JR.lexicalField this 'f_rotated) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _columns _rows)))))))
        (if (or (or (or (/= (JR.lexicalField this 'f_lastAngle) _heading) (/= (JR.lexicalField this 'f_lastWidth) _w)) (/= (JR.lexicalField this 'f_lastHeight) _h)) (/= (JR.lexicalField this 'f_lastTint) _tint))
            (progn
            (setf _cos (cos (JR.toRadians _heading)))
            (setf _sin (sin (JR.toRadians _heading)))
            (progn
                (setf _row 0)
                (block jbreak (loop while (< _row _rows) do
                    (block jcontinue
                (setf _dy (- (+ (coerce _row 'double-float) 0.5d0) (* (coerce _rows 'double-float) 0.5d0)))
                (progn
                    (setf _col 0)
                    (block jbreak (loop while (< _col _columns) do
                        (block jcontinue
                    (setf _dx (- (+ (coerce _col 'double-float) 0.5d0) (* (coerce _columns 'double-float) 0.5d0)))
                    (setf _sx (JR.i32 (ffloor (+ (* (coerce (JR.lexicalField this 'f_width) 'double-float) 0.5d0) (/ (* (+ (* _cos _dx) (* _sin _dy)) (coerce (JR.lexicalField this 'f_width) 'double-float)) (coerce _w 'double-float))))))
                    (setf _sy (JR.i32 (ffloor (+ (* (coerce (JR.lexicalField this 'f_height) 'double-float) 0.5d0) (/ (* (+ (* (- _sin) _dx) (* _cos _dy)) (coerce (JR.lexicalField this 'f_height) 'double-float)) (coerce _h 'double-float))))))
                    (setf (aref (JR.lexicalField this 'f_rotated) (JR.i32 (+ (JR.i32 (* _row _columns)) _col))) (if (or (or (or (< _sx 0) (< _sy 0)) (>= _sx (JR.lexicalField this 'f_width))) (>= _sy (JR.lexicalField this 'f_height))) 0 (GDWorldImage.jm_tint_2 (aref (JR.lexicalField this 'f_original) (JR.i32 (+ (JR.i32 (* _sy (JR.lexicalField this 'f_width))) _sx))) _tint))))
                        (setf _col (JR.i32 (+ _col 1)))))))
                    (setf _row (JR.i32 (+ _row 1))))))
            (setf (JR.lexicalField this 'f_lastWidth) _w)
            (setf (JR.lexicalField this 'f_lastHeight) _h)
            (setf (JR.lexicalField this 'f_lastAngle) _heading)
            (setf (JR.lexicalField this 'f_lastTint) _tint)))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_rotated) 0 _columns _drawX _drawY _columns _rows t))))


(JR.classPackage "GDWorldImage" "org.allbinary.game.layer")

