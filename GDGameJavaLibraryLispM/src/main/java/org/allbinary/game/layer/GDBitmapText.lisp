;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Single-page bitmap fonts. Layout uses BMFont advance and offset metrics. 
(defclass GDBitmapText (JObject)
  ((f_glyphs :initform nil)
   (f_lineHeight :initform 0)
   (f_wrap :initform 0)
   (f_atlasWidth :initform 0)
   (f_scale :initform 0.0d0)
   (f_atlas :initform nil)
   (f_pixels :initform nil)
   (f_mask :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_tint :initform 0)
   (f_text :initform nil)
   (f_recolor :initform nil)
   (f_outlined :initform nil)
   (f_buttonThickness :initform 0)
   (f_buttonColor :initform 0)
   (f_buttonPixels :initform nil)))

(defvar GDBitmapText.jcell_EMPTY :jnone)
(defun GDBitmapText.jstatic_EMPTY ()
  (when (eq GDBitmapText.jcell_EMPTY :jnone) (setf GDBitmapText.jcell_EMPTY (GDBitmapText.jnew_0)))
  GDBitmapText.jcell_EMPTY)
(defun (setf GDBitmapText.jstatic_EMPTY) (value) (setf GDBitmapText.jcell_EMPTY value))

    
(unless (fboundp 'jm_buttonOutline_2) (defgeneric jm_buttonOutline_2 (this p1 p2)))
(defmethod jm_buttonOutline_2 ((this GDBitmapText) _thickness _color)
  (declare (ignorable this _thickness _color))
  (let (_edge)
  (declare (ignorable _edge))
    (block jreturn
        (if (eq this (GDBitmapText.jstatic_EMPTY))
            (progn
            (return-from jreturn)))
        (setf _edge (if (and (> _thickness 0) (not (= (length _color) 0))) (GDRichText.jm_rgb_1 _color) 0))
        (if (and (= (JR.lexicalField this 'f_buttonThickness) _thickness) (= (JR.lexicalField this 'f_buttonColor) _edge))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_buttonThickness) _thickness)
        (setf (JR.lexicalField this 'f_buttonColor) _edge)
        (setf (JR.lexicalField this 'f_recolor) t))))

    
(defun GDBitmapText.jnew_0 ()
  (let ((this (make-instance 'GDBitmapText)))
    (GDBitmapText.jinit_0 this)
    this))

(defun GDBitmapText.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_glyphs) (HashMap.jnew_0))
    
    
    
    
    (setf (slot-value this 'f_atlas) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_mask) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
    (setf (slot-value this 'f_text) "")
    (setf (slot-value this 'f_recolor) t)
    (setf (slot-value this 'f_outlined) "")
    
    
    (setf (slot-value this 'f_buttonPixels) (JR.tagArray "I" (JR.newArray 0 0)))
  (let ()
    (block jreturn nil))
  this)

    
(defun GDBitmapText.jnew_6 (_asset _metrics _scale _wrap _tint _initial)
  (declare (ignorable _asset _metrics _scale _wrap _tint _initial))
  (let ((this (make-instance 'GDBitmapText)))
    (GDBitmapText.jinit_6 this _asset _metrics _scale _wrap _tint _initial)
    this))

(defun GDBitmapText.jinit_6 (this _asset _metrics _scale _wrap _tint _initial)
  (declare (ignorable this _asset _metrics _scale _wrap _tint _initial))
    (setf (slot-value this 'f_glyphs) (HashMap.jnew_0))
    
    
    
    
    (setf (slot-value this 'f_atlas) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_mask) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
    (setf (slot-value this 'f_text) "")
    (setf (slot-value this 'f_recolor) t)
    (setf (slot-value this 'f_outlined) "")
    
    
    (setf (slot-value this 'f_buttonPixels) (JR.tagArray "I" (JR.newArray 0 0)))
  (let (_image _fields _glyph _k _i _value _code)
  (declare (ignorable _image _fields _glyph _k _i _value _code))
    (block jreturn
        (setf _image (GDWorldImage.jm_load_1 _asset))
        (setf (JR.lexicalField this 'f_atlasWidth) (jm_getWidth_0 _image))
        (setf (JR.lexicalField this 'f_atlas) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_atlasWidth) (jm_getHeight_0 _image))))))
        (jm_getRGB_7 _image (JR.lexicalField this 'f_atlas) 0 (JR.lexicalField this 'f_atlasWidth) 0 0 (JR.lexicalField this 'f_atlasWidth) (jm_getHeight_0 _image))
        (setf (JR.lexicalField this 'f_scale) _scale)
        (setf (JR.lexicalField this 'f_wrap) _wrap)
        (setf (JR.lexicalField this 'f_tint) _tint)
        (setf _fields (JR.split _metrics ","))
        (setf (JR.lexicalField this 'f_lineHeight) (Integer.jm_parseInt_1 (aref _fields 0)))
        (progn
            (setf _i 1)
            (block jbreak (loop while (< (JR.i32 (+ _i 7)) (length _fields)) do
                (block jcontinue
            (setf _glyph (JR.tagArray "I" (JR.newArray 0 7)))
            (progn
                (setf _k 0)
                (block jbreak (loop while (< _k 7) do
                    (block jcontinue
                (setf (aref _glyph _k) (Integer.jm_parseInt_1 (aref _fields (JR.i32 (+ (JR.i32 (+ _i _k)) 1))))))
                    (setf _k (JR.i32 (+ _k 1))))))
            (jm_put_2 (JR.lexicalField this 'f_glyphs) (Integer.jm_parseInt_1 (aref _fields _i)) _glyph))
                (setf _i (JR.i32 (+ _i 8))))))
        (setf _value (StringBuilder.jnew_0))
        (if (not (= (length _initial) 0))
            (progn
            (let* ((jitems (JR.split _initial ",")) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
            (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_code (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                    (block jcontinue
                (jm_append_1 _value (code-char (logand #xffff (JR.char16 (Integer.jm_parseInt_1 _code))))))))))))
        (jm_setText_1 this (jm_toString_0 _value))))
  this)

    
(unless (fboundp 'jm_text_0) (defgeneric jm_text_0 (this)))
(defmethod jm_text_0 ((this GDBitmapText))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_text)))))

    
(unless (fboundp 'jm_tint_0) (defgeneric jm_tint_0 (this)))
(defmethod jm_tint_0 ((this GDBitmapText))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_tint)))))

    
(unless (fboundp 'jm_width_0) (defgeneric jm_width_0 (this)))
(defmethod jm_width_0 ((this GDBitmapText))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_width)))))

    
(unless (fboundp 'jm_height_0) (defgeneric jm_height_0 (this)))
(defmethod jm_height_0 ((this GDBitmapText))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_height)))))

    
(unless (fboundp 'jm_setTint_1) (defgeneric jm_setTint_1 (this p1)))
(defmethod jm_setTint_1 ((this GDBitmapText) _color)
  (declare (ignorable this _color))
  (let ()
    (block jreturn
        (if (and (not (eq this (GDBitmapText.jstatic_EMPTY))) (/= (JR.lexicalField this 'f_tint) _color))
            (progn
            (setf (JR.lexicalField this 'f_tint) _color)
            (setf (JR.lexicalField this 'f_recolor) t))))))

    
(unless (fboundp 'jm_wordWidth_1) (defgeneric jm_wordWidth_1 (this p1)))
(defmethod jm_wordWidth_1 ((this GDBitmapText) _start)
  (declare (ignorable this _start))
  (let (_length _glyph _i)
  (declare (ignorable _length _glyph _i))
    (block jreturn
        (setf _length 0)
        (progn
            (setf _i _start)
            (block jbreak (loop while (and (< _i (length (JR.lexicalField this 'f_text))) (not (Character.jm_isWhitespace_1 (JR.charAt (JR.lexicalField this 'f_text) _i)))) do
                (block jcontinue
            (setf _glyph (jm_get_1 (JR.lexicalField this 'f_glyphs) (JR.i32 (JR.charAt (JR.lexicalField this 'f_text) _i))))
            (if (not (null _glyph))
                (progn
                (setf _length (JR.i32 (+ _length (aref _glyph 6)))))))
                (setf _i (JR.i32 (+ _i 1))))))
        (return-from jreturn _length))))

    
(unless (fboundp 'jm_colorGlyphs_2) (defgeneric jm_colorGlyphs_2 (this p1 p2)))
(defmethod jm_colorGlyphs_2 ((this GDBitmapText) _symbols _rgb)
  (declare (ignorable this _symbols _rgb))
  (let (_glyph _start _x _y _i)
  (declare (ignorable _glyph _start _x _y _i))
    (block jreturn
        (setf (JR.lexicalField this 'f_outlined) (if (= (logand _rgb #xffffff) #xffffff) _symbols ""))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _symbols)) do
                (block jcontinue
            (setf _glyph (jm_get_1 (JR.lexicalField this 'f_glyphs) (JR.i32 (JR.charAt _symbols _i))))
            (if (null _glyph)
                (progn
                (return-from jcontinue)))
            (progn
                (setf _y 0)
                (block jbreak (loop while (< _y (aref _glyph 3)) do
                    (block jcontinue
                (setf _start (JR.i32 (+ (JR.i32 (* (JR.i32 (+ (aref _glyph 1) _y)) (JR.lexicalField this 'f_atlasWidth))) (aref _glyph 0))))
                (progn
                    (setf _x 0)
                    (block jbreak (loop while (< _x (aref _glyph 2)) do
                        (block jcontinue
                    (setf (aref (JR.lexicalField this 'f_atlas) (JR.i32 (+ _start _x))) (logior (logand (aref (JR.lexicalField this 'f_atlas) (JR.i32 (+ _start _x))) (JR.i32 #xff000000)) (logand _rgb #xffffff))))
                        (setf _x (JR.i32 (+ _x 1)))))))
                    (setf _y (JR.i32 (+ _y 1)))))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_setText_1) (defgeneric jm_setText_1 (this p1)))
(defmethod jm_setText_1 ((this GDBitmapText) _value)
  (declare (ignorable this _value))
  (let (_maxWidth _x _y _letter _glyph _i _pass)
  (declare (ignorable _maxWidth _x _y _letter _glyph _i _pass))
    (block jreturn
        (if (or (eq this (GDBitmapText.jstatic_EMPTY)) (equal (JR.lexicalField this 'f_text) _value))
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_text) _value)
        (setf _maxWidth 0)
        (progn
            (setf _pass 0)
            (block jbreak (loop while (< _pass 2) do
                (block jcontinue
            (setf _x 0)
            (setf _y 0)
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (length _value)) do
                    (block jcontinue
                (setf _letter (JR.charAt _value _i))
                (if (= _letter 10)
                    (progn
                    (setf _x 0)
                    (setf _y (JR.i32 (+ _y (JR.lexicalField this 'f_lineHeight))))
                    (return-from jcontinue)))
                (setf _glyph (jm_get_1 (JR.lexicalField this 'f_glyphs) (JR.i32 _letter)))
                (if (null _glyph)
                    (progn
                    (return-from jcontinue)))
                (if (and (and (and (and (> (JR.lexicalField this 'f_wrap) 0) (> _x 0)) (> _i 0)) (Character.jm_isWhitespace_1 (JR.charAt _value (JR.i32 (- _i 1))))) (> (* (coerce (JR.i32 (+ _x (jm_wordWidth_1 this _i))) 'double-float) (JR.lexicalField this 'f_scale)) (coerce (JR.lexicalField this 'f_wrap) 'double-float)))
                    (progn
                    (setf _x 0)
                    (setf _y (JR.i32 (+ _y (JR.lexicalField this 'f_lineHeight))))))
                (if (= _pass 1)
                    (progn
                    (if (>= (JR.indexOf (JR.lexicalField this 'f_outlined) _letter) 0)
                        (progn
                        (jm_outline_3 this _glyph (JR.i32 (+ _x (aref _glyph 4))) (JR.i32 (+ _y (aref _glyph 5))))))
                    (jm_drawGlyph_3 this _glyph (JR.i32 (+ _x (aref _glyph 4))) (JR.i32 (+ _y (aref _glyph 5))))))
                (setf _maxWidth (max _maxWidth (JR.i32 (+ (JR.i32 (+ _x (aref _glyph 4))) (aref _glyph 2)))))
                (setf _x (JR.i32 (+ _x (aref _glyph 6)))))
                    (setf _i (JR.i32 (+ _i 1))))))
            (if (= _pass 0)
                (progn
                (setf (JR.lexicalField this 'f_width) (max 1 (JR.i32 (fceiling (* (coerce _maxWidth 'double-float) (JR.lexicalField this 'f_scale))))))
                (setf (JR.lexicalField this 'f_height) (max 1 (JR.i32 (fceiling (* (coerce (JR.i32 (+ _y (JR.lexicalField this 'f_lineHeight))) 'double-float) (JR.lexicalField this 'f_scale))))))
                (setf (JR.lexicalField this 'f_mask) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))))
                (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (length (JR.lexicalField this 'f_mask))))))))
                (setf _pass (JR.i32 (+ _pass 1))))))
        (setf (JR.lexicalField this 'f_recolor) t))))

    
(unless (fboundp 'jm_drawGlyph_3) (defgeneric jm_drawGlyph_3 (this p1 p2 p3)))
(defmethod jm_drawGlyph_3 ((this GDBitmapText) _glyph _dx _dy)
  (declare (ignorable this _glyph _dx _dy))
  (let (_left _top _pixel _x _y)
  (declare (ignorable _left _top _pixel _x _y))
    (block jreturn
        (setf _left (JR.i32 (JR.round (* (coerce _dx 'double-float) (JR.lexicalField this 'f_scale)))))
        (setf _top (JR.i32 (JR.round (* (coerce _dy 'double-float) (JR.lexicalField this 'f_scale)))))
        (progn
            (setf _y 0)
            (block jbreak (loop while (and (< (coerce _y 'double-float) (* (coerce (aref _glyph 3) 'double-float) (JR.lexicalField this 'f_scale))) (< (JR.i32 (+ _top _y)) (JR.lexicalField this 'f_height))) do
                (block jcontinue
            (if (< (JR.i32 (+ _top _y)) 0)
                (progn
                (return-from jcontinue)))
            (progn
                (setf _x 0)
                (block jbreak (loop while (and (< (coerce _x 'double-float) (* (coerce (aref _glyph 2) 'double-float) (JR.lexicalField this 'f_scale))) (< (JR.i32 (+ _left _x)) (JR.lexicalField this 'f_width))) do
                    (block jcontinue
                (if (< (JR.i32 (+ _left _x)) 0)
                    (progn
                    (return-from jcontinue)))
                (setf _pixel (aref (JR.lexicalField this 'f_atlas) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ (aref _glyph 1) (JR.i32 (/ (coerce _y 'double-float) (JR.lexicalField this 'f_scale))))) (JR.lexicalField this 'f_atlasWidth))) (aref _glyph 0))) (JR.i32 (/ (coerce _x 'double-float) (JR.lexicalField this 'f_scale)))))))
                (if (/= (JR.urshift _pixel 24) 0)
                    (progn
                    (setf (aref (JR.lexicalField this 'f_mask) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ _top _y)) (JR.lexicalField this 'f_width))) _left)) _x))) _pixel))))
                    (setf _x (JR.i32 (+ _x 1)))))))
                (setf _y (JR.i32 (+ _y 1)))))))))

    
(unless (fboundp 'jm_outline_3) (defgeneric jm_outline_3 (this p1 p2 p3)))
(defmethod jm_outline_3 ((this GDBitmapText) _glyph _dx _dy)
  (declare (ignorable this _glyph _dx _dy))
  (let (_left _top _pixel _index _col _row _x _y)
  (declare (ignorable _left _top _pixel _index _col _row _x _y))
    (block jreturn
        (setf _left (JR.i32 (* (coerce _dx 'double-float) (JR.lexicalField this 'f_scale))))
        (setf _top (JR.i32 (* (coerce _dy 'double-float) (JR.lexicalField this 'f_scale))))
        (progn
            (setf _y 0)
            (block jbreak (loop while (< (coerce _y 'double-float) (* (coerce (aref _glyph 3) 'double-float) (JR.lexicalField this 'f_scale))) do
                (block jcontinue
            (progn
                (setf _x 0)
                (block jbreak (loop while (< (coerce _x 'double-float) (* (coerce (aref _glyph 2) 'double-float) (JR.lexicalField this 'f_scale))) do
                    (block jcontinue
                (setf _pixel (aref (JR.lexicalField this 'f_atlas) (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (JR.i32 (+ (aref _glyph 1) (JR.i32 (/ (coerce _y 'double-float) (JR.lexicalField this 'f_scale))))) (JR.lexicalField this 'f_atlasWidth))) (aref _glyph 0))) (JR.i32 (/ (coerce _x 'double-float) (JR.lexicalField this 'f_scale)))))))
                (if (< (JR.urshift _pixel 24) 128)
                    (progn
                    (return-from jcontinue)))
                (progn
                    (setf _row (max 0 (JR.i32 (- (JR.i32 (+ _top _y)) 1))))
                    (block jbreak (loop while (<= _row (min (JR.i32 (- (JR.lexicalField this 'f_height) 1)) (JR.i32 (+ (JR.i32 (+ _top _y)) 1)))) do
                        (block jcontinue
                    (progn
                        (setf _col (max 0 (JR.i32 (- (JR.i32 (+ _left _x)) 1))))
                        (block jbreak (loop while (<= _col (min (JR.i32 (- (JR.lexicalField this 'f_width) 1)) (JR.i32 (+ (JR.i32 (+ _left _x)) 1)))) do
                            (block jcontinue
                        (setf _index (JR.i32 (+ (JR.i32 (* _row (JR.lexicalField this 'f_width))) _col)))
                        (if (= (aref (JR.lexicalField this 'f_mask) _index) 0)
                            (progn
                            (setf (aref (JR.lexicalField this 'f_mask) _index) (JR.i32 #xff202020)))))
                            (setf _col (JR.i32 (+ _col 1)))))))
                        (setf _row (JR.i32 (+ _row 1)))))))
                    (setf _x (JR.i32 (+ _x 1)))))))
                (setf _y (JR.i32 (+ _y 1)))))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDBitmapText) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_pixel _red _green _blue _i _dx _dy _step)
  (declare (ignorable _pixel _red _green _blue _i _dx _dy _step))
    (block jreturn
        (if (= (length (JR.lexicalField this 'f_pixels)) 0)
            (progn
            (return-from jreturn)))
        (if (JR.lexicalField this 'f_recolor)
            (progn
            (if (and (> (JR.lexicalField this 'f_buttonThickness) 0) (/= (length (JR.lexicalField this 'f_buttonPixels)) (length (JR.lexicalField this 'f_mask))))
                (progn
                (setf (JR.lexicalField this 'f_buttonPixels) (JR.tagArray "I" (JR.newArray 0 (length (JR.lexicalField this 'f_mask)))))))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (length (JR.lexicalField this 'f_mask))) do
                    (block jcontinue
                (setf _pixel (aref (JR.lexicalField this 'f_mask) _i))
                (if (> (JR.lexicalField this 'f_buttonThickness) 0)
                    (progn
                    (setf (aref (JR.lexicalField this 'f_buttonPixels) _i) (logior (logand _pixel (JR.i32 #xff000000)) (logand (JR.lexicalField this 'f_buttonColor) #xffffff)))))
                (setf _red (JR.idiv (JR.i32 (* (logand (JR.urshift _pixel 16) 255) (logand (JR.urshift (JR.lexicalField this 'f_tint) 16) 255))) 255))
                (setf _green (JR.idiv (JR.i32 (* (logand (JR.urshift _pixel 8) 255) (logand (JR.urshift (JR.lexicalField this 'f_tint) 8) 255))) 255))
                (setf _blue (JR.idiv (JR.i32 (* (logand _pixel 255) (logand (JR.lexicalField this 'f_tint) 255))) 255))
                (setf (aref (JR.lexicalField this 'f_pixels) _i) (logior (logior (logior (logand _pixel (JR.i32 #xff000000)) (JR.i32 (ash _red (logand 16 31)))) (JR.i32 (ash _green (logand 8 31)))) _blue)))
                    (setf _i (JR.i32 (+ _i 1))))))
            (setf (JR.lexicalField this 'f_recolor) nil)))
        (if (> (JR.lexicalField this 'f_buttonThickness) 0)
            (progn
            (progn
                (setf _step 0)
                (block jbreak (loop while (< _step 16) do
                    (block jcontinue
                (setf _dx (JR.i32 (JR.round (* (coerce (JR.lexicalField this 'f_buttonThickness) 'double-float) (cos (/ (* (coerce _step 'double-float) (Math.jstatic_PI)) 8.0d0))))))
                (setf _dy (JR.i32 (JR.round (* (coerce (JR.lexicalField this 'f_buttonThickness) 'double-float) (sin (/ (* (coerce _step 'double-float) (Math.jstatic_PI)) 8.0d0))))))
                (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_buttonPixels) 0 (JR.lexicalField this 'f_width) (JR.i32 (+ _x _dx)) (JR.i32 (+ _y _dy)) (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) t))
                    (setf _step (JR.i32 (+ _step 1))))))))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_pixels) 0 (JR.lexicalField this 'f_width) _x _y (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height) t))))


(JR.classPackage "GDBitmapText" "org.allbinary.game.layer")

