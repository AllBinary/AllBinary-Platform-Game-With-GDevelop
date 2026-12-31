;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; State transitions for built-in sprite button effects with a single idle frame. 
(defclass GDButtonEffect (JObject)
  ((f_mode :initform nil)
   (f_state :initform nil)
   (f_target :initform nil)
   (f_easing :initform nil)
   (f_start :initform 0)
   (f_duration :initform 0)
   (f_from :initform 0.0d0)
   (f_to :initform 0.0d0)
   (f_value :initform 0.0d0)
   (f_color :initform 0)
   (f_fromColor :initform 0)
   (f_toColor :initform 0)
   (f_source :initform nil)
   (f_output :initform nil)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_drawWidth :initform 0)
   (f_drawHeight :initform 0)
   (f_thickness :initform 0)
   (f_edge :initform 0)
   (f_outlined :initform nil)
   (f_outline :initform nil)))

(defvar GDButtonEffect.jcell_EMPTY :jnone)
(defun GDButtonEffect.jstatic_EMPTY ()
  (when (eq GDButtonEffect.jcell_EMPTY :jnone) (setf GDButtonEffect.jcell_EMPTY (GDButtonEffect.jnew_0)))
  GDButtonEffect.jcell_EMPTY)
(defun (setf GDButtonEffect.jstatic_EMPTY) (value) (setf GDButtonEffect.jcell_EMPTY value))

    
(defun GDButtonEffect.jnew_0 ()
  (let ((this (make-instance 'GDButtonEffect)))
    (GDButtonEffect.jinit_0 this)
    this))

(defun GDButtonEffect.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_mode) "")
    (setf (slot-value this 'f_state) "")
    (setf (slot-value this 'f_target) "")
    (setf (slot-value this 'f_easing) "")
    
    
    
    
    
    (setf (slot-value this 'f_color) #xffffff)
    
    
    (setf (slot-value this 'f_source) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_output) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_outline) (JR.tagArray "I" (JR.newArray 0 0)))
  (let ()
    (block jreturn nil))
  this)

    
(defun GDButtonEffect.jnew_4 (_mode _asset _thickness _outline)
  (declare (ignorable _mode _asset _thickness _outline))
  (let ((this (make-instance 'GDButtonEffect)))
    (GDButtonEffect.jinit_4 this _mode _asset _thickness _outline)
    this))

(defun GDButtonEffect.jinit_4 (this _mode _asset _thickness _outline)
  (declare (ignorable this _mode _asset _thickness _outline))
    (setf (slot-value this 'f_mode) "")
    (setf (slot-value this 'f_state) "")
    (setf (slot-value this 'f_target) "")
    (setf (slot-value this 'f_easing) "")
    
    
    
    
    
    (setf (slot-value this 'f_color) #xffffff)
    
    
    (setf (slot-value this 'f_source) (JR.tagArray "I" (JR.newArray 0 0)))
    (setf (slot-value this 'f_output) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_outline) (JR.tagArray "I" (JR.newArray 0 0)))
  (let (_image)
  (declare (ignorable _image))
    (block jreturn
        (setf (JR.lexicalField this 'f_mode) _mode)
        (setf (JR.lexicalField this 'f_thickness) _thickness)
        (if (not (= (length _outline) 0))
            (progn
            (setf (JR.lexicalField this 'f_edge) (GDRichText.jm_rgb_1 _outline))))
        (if (or (JR.endsWith _mode "ButtonAnimationName") (JR.endsWith _mode "ButtonAngleTween"))
            (progn
            (return-from jreturn)))
        (setf _image (GDWorldImage.jm_load_1 _asset))
        (setf (JR.lexicalField this 'f_width) (jm_getWidth_0 _image))
        (setf (JR.lexicalField this 'f_height) (jm_getHeight_0 _image))
        (setf (JR.lexicalField this 'f_source) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))))
        (jm_getRGB_7 _image (JR.lexicalField this 'f_source) 0 (JR.lexicalField this 'f_width) 0 0 (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))
  this)

    
(unless (fboundp 'jm_target_0) (defgeneric jm_target_0 (this)))
(defmethod jm_target_0 ((this GDButtonEffect))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_target)))))

    
(unless (fboundp 'jm_value_0) (defgeneric jm_value_0 (this)))
(defmethod jm_value_0 ((this GDButtonEffect))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_color_0) (defgeneric jm_color_0 (this)))
(defmethod jm_color_0 ((this GDButtonEffect))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_color)))))

    
(unless (fboundp 'jm_ease_1) (defgeneric jm_ease_1 (this p1)))
(defmethod jm_ease_1 ((this GDButtonEffect) _t)
  (declare (ignorable this _t))
  (let (_shift _bump)
  (declare (ignorable _shift _bump))
    (block jreturn
        (if (equal "easeOutQuad" (JR.lexicalField this 'f_easing))
            (progn
            (return-from jreturn (* _t (- 2.0d0 _t)))))
        (if (equal "easeInOutQuad" (JR.lexicalField this 'f_easing))
            (progn
            (return-from jreturn (if (< _t 0.5d0) (* (* 2.0d0 _t) _t) (- 1.0d0 (* (* 2.0d0 (- 1.0d0 _t)) (- 1.0d0 _t)))))))
        (if (equal "easeOutBounce" (JR.lexicalField this 'f_easing))
            (progn
            (if (< _t (/ 1.0d0 2.75d0))
                (progn
                (return-from jreturn (* (* 7.5625d0 _t) _t))))
            (setf _shift (if (< _t (/ 2.0d0 2.75d0)) 1.5d0 (if (< _t (/ 2.5d0 2.75d0)) 2.25d0 2.625d0)))
            (setf _bump (- _t (/ _shift 2.75d0)))
            (return-from jreturn (+ (* (* 7.5625d0 _bump) _bump) (if (= _shift 1.5d0) 0.75d0 (if (= _shift 2.25d0) 0.9375d0 0.984375d0))))))
        (return-from jreturn _t))))

    
(unless (fboundp 'jm_update_6) (defgeneric jm_update_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_update_6 ((this GDButtonEffect) _layer _next _requested _now _easing _millis)
  (declare (ignorable this _layer _next _requested _now _easing _millis))
  (let (_changed _elapsed _progress _a _b _shift)
  (declare (ignorable _changed _elapsed _progress _a _b _shift))
    (block jreturn
        (setf _changed (not (equal _next (JR.lexicalField this 'f_state))))
        (if _changed
            (progn
            (setf (JR.lexicalField this 'f_duration) (if (= (length (JR.lexicalField this 'f_state)) 0) 0 _millis))
            (setf (JR.lexicalField this 'f_state) _next)
            (setf (JR.lexicalField this 'f_start) _now)
            (setf (JR.lexicalField this 'f_easing) _easing)
            (setf (JR.lexicalField this 'f_target) _requested)
            (if (JR.endsWith (JR.lexicalField this 'f_mode) "ButtonAnimationName")
                (progn
                (if (and (not (= (length _requested) 0)) (jm_setAnimation_1 (slot-value _layer 'f_gdObject) (jm_getAnimation_1 (slot-value _layer 'f_gdObject) _requested)))
                    (progn
                    (jm_resetAnimation_0 _layer)))
                (return-from jreturn)))
            (if (JR.endsWith (JR.lexicalField this 'f_mode) "ButtonColorTintTween")
                (progn
                (setf (JR.lexicalField this 'f_fromColor) (JR.lexicalField this 'f_color))
                (setf (JR.lexicalField this 'f_toColor) (GDRichText.jm_rgb_1 _requested)))
                (if (not (JR.endsWith (JR.lexicalField this 'f_mode) "ButtonObjectEffects"))
                (progn
                (setf (JR.lexicalField this 'f_from) (JR.lexicalField this 'f_value))
                (setf (JR.lexicalField this 'f_to) (Double.jm_parseDouble_1 _requested))))))
            (if (= (JR.lexicalField this 'f_duration) 0)
            (progn
            (return-from jreturn))))
        (setf _elapsed (max 0 (JR.i64 (- _now (JR.lexicalField this 'f_start)))))
        (if (>= _elapsed (JR.lexicalField this 'f_duration))
            (progn
            (setf (JR.lexicalField this 'f_duration) 0)))
        (setf _progress (if (= (JR.lexicalField this 'f_duration) 0) 1 (jm_ease_1 this (/ (coerce _elapsed 'double-float) (coerce (JR.lexicalField this 'f_duration) 'double-float)))))
        (setf (JR.lexicalField this 'f_value) (+ (JR.lexicalField this 'f_from) (* (- (JR.lexicalField this 'f_to) (JR.lexicalField this 'f_from)) _progress)))
        (if (JR.endsWith (JR.lexicalField this 'f_mode) "ButtonAngleTween")
            (progn
            (jm_setAngle_2 (slot-value _layer 'f_gdObject) (JR.i16 (JR.round (JR.lexicalField this 'f_value))) _layer)
            (return-from jreturn)))
        (if (JR.endsWith (JR.lexicalField this 'f_mode) "ButtonScaleTween")
            (progn
            (setf (slot-value (slot-value _layer 'f_gdObject) 'f_scaleX) (coerce (JR.lexicalField this 'f_value) 'single-float))
            (setf (slot-value (slot-value _layer 'f_gdObject) 'f_scaleY) (coerce (JR.lexicalField this 'f_value) 'single-float))))
        (if (JR.endsWith (JR.lexicalField this 'f_mode) "ButtonColorTintTween")
            (progn
            (setf (JR.lexicalField this 'f_color) 0)
            (progn
                (setf _shift 0)
                (block jbreak (loop while (<= _shift 16) do
                    (block jcontinue
                (setf _a (logand (JR.urshift (JR.lexicalField this 'f_fromColor) _shift) 255))
                (setf _b (logand (JR.urshift (JR.lexicalField this 'f_toColor) _shift) 255))
                (setf (JR.lexicalField this 'f_color) (logior (JR.lexicalField this 'f_color) (JR.i32 (ash (JR.i32 (JR.round (+ (coerce _a 'double-float) (* (coerce (JR.i32 (- _b _a)) 'double-float) _progress)))) (logand _shift 31))))))
                    (setf _shift (JR.i32 (+ _shift 8))))))))
        (jm_rasterize_1 this _layer))))

    
(unless (fboundp 'jm_rasterize_1) (defgeneric jm_rasterize_1 (this p1)))
(defmethod jm_rasterize_1 ((this GDButtonEffect) _layer)
  (declare (ignorable this _layer))
  (let (_scale _count _grey _brightness _red _green _blue _row _px _r _g _b _rgb _x _y _i)
  (declare (ignorable _scale _count _grey _brightness _red _green _blue _row _px _r _g _b _rgb _x _y _i))
    (block jreturn
        (if (= (length (JR.lexicalField this 'f_source)) 0)
            (progn
            (return-from jreturn)))
        (setf _scale (JR.endsWith (JR.lexicalField this 'f_mode) "ButtonScaleTween"))
        (setf (JR.lexicalField this 'f_drawWidth) (max 1 (if _scale (JR.i32 (JR.round (* (coerce (JR.lexicalField this 'f_width) 'double-float) (JR.lexicalField this 'f_value)))) (slot-value (slot-value _layer 'f_gdObject) 'f_width))))
        (setf (JR.lexicalField this 'f_drawHeight) (max 1 (if _scale (JR.i32 (JR.round (* (coerce (JR.lexicalField this 'f_height) 'double-float) (JR.lexicalField this 'f_value)))) (slot-value (slot-value _layer 'f_gdObject) 'f_height))))
        (setf _count (JR.i32 (* (JR.lexicalField this 'f_drawWidth) (JR.lexicalField this 'f_drawHeight))))
        (if (< (length (JR.lexicalField this 'f_output)) _count)
            (progn
            (setf (JR.lexicalField this 'f_output) (JR.tagArray "I" (JR.newArray 0 _count)))))
        (setf _grey (equal "BlackAndWhite" (JR.lexicalField this 'f_target)))
        (setf _brightness (if (JR.endsWith (JR.lexicalField this 'f_mode) "ButtonObjectEffectTween") (JR.lexicalField this 'f_value) 1))
        (setf _red (/ (* (coerce (logand (ash (JR.lexicalField this 'f_color) (- (logand 16 31))) 255) 'double-float) _brightness) 255.0d0))
        (setf _green (/ (* (coerce (logand (ash (JR.lexicalField this 'f_color) (- (logand 8 31))) 255) 'double-float) _brightness) 255.0d0))
        (setf _blue (/ (* (coerce (logand (JR.lexicalField this 'f_color) 255) 'double-float) _brightness) 255.0d0))
        (progn
            (setf _y 0)
            (block jbreak (loop while (< _y (JR.lexicalField this 'f_drawHeight)) do
                (block jcontinue
            (setf _row (JR.i32 (* (JR.idiv (JR.i32 (* _y (JR.lexicalField this 'f_height))) (JR.lexicalField this 'f_drawHeight)) (JR.lexicalField this 'f_width))))
            (progn
                (setf _x 0)
                (block jbreak (loop while (< _x (JR.lexicalField this 'f_drawWidth)) do
                    (block jcontinue
                (setf _px (aref (JR.lexicalField this 'f_source) (JR.i32 (+ _row (JR.idiv (JR.i32 (* _x (JR.lexicalField this 'f_width))) (JR.lexicalField this 'f_drawWidth))))))
                (setf _r (min 255 (JR.i32 (* (coerce (logand (ash _px (- (logand 16 31))) 255) 'double-float) _red))))
                (setf _g (min 255 (JR.i32 (* (coerce (logand (ash _px (- (logand 8 31))) 255) 'double-float) _green))))
                (setf _b (min 255 (JR.i32 (* (coerce (logand _px 255) 'double-float) _blue))))
                (setf _rgb (if _grey (JR.i32 (* (JR.idiv (JR.i32 (+ (JR.i32 (+ (JR.i32 (* _r 299)) (JR.i32 (* _g 587)))) (JR.i32 (* _b 114)))) 1000) #x010101)) (logior (logior (JR.i32 (ash _r (logand 16 31))) (JR.i32 (ash _g (logand 8 31)))) _b)))
                (setf (aref (JR.lexicalField this 'f_output) (JR.i32 (+ (JR.i32 (* _y (JR.lexicalField this 'f_drawWidth))) _x))) (logior (logand _px (JR.i32 #xff000000)) _rgb)))
                    (setf _x (JR.i32 (+ _x 1)))))))
                (setf _y (JR.i32 (+ _y 1))))))
        (setf (JR.lexicalField this 'f_outlined) (equal "Outline" (JR.lexicalField this 'f_target)))
        (if (JR.lexicalField this 'f_outlined)
            (progn
            (if (/= (length (JR.lexicalField this 'f_outline)) _count)
                (progn
                (setf (JR.lexicalField this 'f_outline) (JR.tagArray "I" (JR.newArray 0 _count)))))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i _count) do
                    (block jcontinue
                (setf (aref (JR.lexicalField this 'f_outline) _i) (logior (logand (aref (JR.lexicalField this 'f_output) _i) (JR.i32 #xff000000)) (JR.lexicalField this 'f_edge))))
                    (setf _i (JR.i32 (+ _i 1)))))))))))

    
(unless (fboundp 'jm_paint_3) (defgeneric jm_paint_3 (this p1 p2 p3)))
(defmethod jm_paint_3 ((this GDButtonEffect) _graphics _x _y)
  (declare (ignorable this _graphics _x _y))
  (let (_dx _dy _step)
  (declare (ignorable _dx _dy _step))
    (block jreturn
        (if (= (length (JR.lexicalField this 'f_output)) 0)
            (progn
            (return-from jreturn nil)))
        (if (JR.lexicalField this 'f_outlined)
            (progn
            (progn
                (setf _step 0)
                (block jbreak (loop while (< _step 16) do
                    (block jcontinue
                (setf _dx (JR.i32 (JR.round (* (coerce (JR.lexicalField this 'f_thickness) 'double-float) (cos (/ (* (coerce _step 'double-float) (Math.jstatic_PI)) 8.0d0))))))
                (setf _dy (JR.i32 (JR.round (* (coerce (JR.lexicalField this 'f_thickness) 'double-float) (sin (/ (* (coerce _step 'double-float) (Math.jstatic_PI)) 8.0d0))))))
                (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_outline) 0 (JR.lexicalField this 'f_drawWidth) (JR.i32 (+ _x _dx)) (JR.i32 (+ _y _dy)) (JR.lexicalField this 'f_drawWidth) (JR.lexicalField this 'f_drawHeight) t))
                    (setf _step (JR.i32 (+ _step 1))))))))
        (jm_drawRGB_8 _graphics (JR.lexicalField this 'f_output) 0 (JR.lexicalField this 'f_drawWidth) _x _y (JR.lexicalField this 'f_drawWidth) (JR.lexicalField this 'f_drawHeight) t)
        (return-from jreturn t))))


(JR.classPackage "GDButtonEffect" "org.allbinary.game.layer")

