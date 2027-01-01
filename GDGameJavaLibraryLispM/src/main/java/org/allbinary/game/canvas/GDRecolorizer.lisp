;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.canvas

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
(defclass GDRecolorizer (JObject)
  ((f_rules :initform nil)
   (f_sources :initform nil)
   (f_rendered :initform nil)))

(defclass GDRecolorizer_Hsl (JObject)
  ((f_hue :initform 0.0d0)
   (f_saturation :initform 0.0d0)
   (f_lightness :initform 0.0d0)))

        
(defun GDRecolorizer_Hsl.jnew_1 (_color)
  (declare (ignorable _color))
  (let ((this (make-instance 'GDRecolorizer_Hsl)))
    (JR.rememberOuter this)
    (GDRecolorizer_Hsl.jinit_1 this _color)
    this))

(defun GDRecolorizer_Hsl.jinit_1 (this _color)
  (declare (ignorable this _color))
        
        
        
  (let ()
    (block jreturn
            (jm_set_1 this _color)))
  this)

        
(unless (fboundp 'jm_set_1) (defgeneric jm_set_1 (this p1)))
(defmethod jm_set_1 ((this GDRecolorizer_Hsl) _color)
  (declare (ignorable this _color))
  (let (_r _g _b _high _low _range)
  (declare (ignorable _r _g _b _high _low _range))
    (block jreturn
            (setf _r (/ (coerce (logand (ash _color (- (logand 16 31))) 255) 'double-float) 255.0d0))
            (setf _g (/ (coerce (logand (ash _color (- (logand 8 31))) 255) 'double-float) 255.0d0))
            (setf _b (/ (coerce (logand _color 255) 'double-float) 255.0d0))
            (setf _high (max _r (max _g _b)))
            (setf _low (min _r (min _g _b)))
            (setf _range (- _high _low))
            (setf (JR.lexicalField this 'f_lightness) (/ (+ _high _low) 2.0d0))
            (if (= _range 0.0d0)
                (progn
                (setf (JR.lexicalField this 'f_hue) 0.0d0)
                (setf (JR.lexicalField this 'f_saturation) 0.0d0))
                (progn
                (setf (JR.lexicalField this 'f_saturation) (/ _range (if (> (JR.lexicalField this 'f_lightness) 0.5d0) (- (- 2.0d0 _high) _low) (+ _high _low))))
                (if (= _high _r)
                    (progn
                    (setf (JR.lexicalField this 'f_hue) (+ (/ (- _g _b) _range) (coerce (if (< _g _b) 6 0) 'double-float))))
                    (if (= _high _g)
                    (progn
                    (setf (JR.lexicalField this 'f_hue) (+ (/ (- _b _r) _range) 2.0d0)))
                    (progn
                    (setf (JR.lexicalField this 'f_hue) (+ (/ (- _r _g) _range) 4.0d0)))))
                (setf (JR.lexicalField this 'f_hue) (/ (JR.lexicalField this 'f_hue) 6.0d0)))))))


(defclass GDRecolorizer_Rule (JObject)
  ((f_from :initform nil)
   (f_to :initform nil)
   (f_hueScope :initform 0.0d0)
   (f_saturationScope :initform 0.0d0)
   (f_lightnessScope :initform 0.0d0)))

        
(defun GDRecolorizer_Rule.jnew_5 (_from _to _hue _saturation _lightness)
  (declare (ignorable _from _to _hue _saturation _lightness))
  (let ((this (make-instance 'GDRecolorizer_Rule)))
    (JR.rememberOuter this)
    (GDRecolorizer_Rule.jinit_5 this _from _to _hue _saturation _lightness)
    this))

(defun GDRecolorizer_Rule.jinit_5 (this _from _to _hue _saturation _lightness)
  (declare (ignorable this _from _to _hue _saturation _lightness))
        
        
        
        
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_from) (let ((*JR.enclosingInstance* this)) (GDRecolorizer_Hsl.jnew_1 _from)))
            (setf (JR.lexicalField this 'f_to) (let ((*JR.enclosingInstance* this)) (GDRecolorizer_Hsl.jnew_1 _to)))
            (setf (JR.lexicalField this 'f_hueScope) (max 0 (/ _hue 360.0d0)))
            (setf (JR.lexicalField this 'f_saturationScope) (max 0 (/ _saturation 100.0d0)))
            (setf (JR.lexicalField this 'f_lightnessScope) (max 0 (/ _lightness 100.0d0)))))
  this)

        
(defun GDRecolorizer_Rule.jm_clamp_1 (_value)
  (declare (ignorable _value))
  (let ()
    (block jreturn
            (return-from jreturn (max 0 (min 1 _value))))))

        
(defun GDRecolorizer_Rule.jm_wrap_1 (_value)
  (declare (ignorable _value))
  (let ()
    (block jreturn
            (return-from jreturn (- _value (ffloor _value))))))

        
(unless (fboundp 'jm_matches_1) (defgeneric jm_matches_1 (this p1)))
(defmethod jm_matches_1 ((this GDRecolorizer_Rule) _pixel)
  (declare (ignorable this _pixel))
  (let (_difference)
  (declare (ignorable _difference))
    (block jreturn
            (setf _difference (- (GDRecolorizer_Rule.jm_wrap_1 (+ (JR.i32 (- (slot-value _pixel 'f_hue) (slot-value (JR.lexicalField this 'f_from) 'f_hue))) 0.5d0)) 0.5d0))
            (return-from jreturn (and (and (or (>= (JR.lexicalField this 'f_hueScope) 0.5d0) (<= (abs _difference) (JR.lexicalField this 'f_hueScope))) (<= (abs (JR.i32 (- (slot-value _pixel 'f_saturation) (slot-value (JR.lexicalField this 'f_from) 'f_saturation)))) (JR.lexicalField this 'f_saturationScope))) (<= (abs (JR.i32 (- (slot-value _pixel 'f_lightness) (slot-value (JR.lexicalField this 'f_from) 'f_lightness)))) (JR.lexicalField this 'f_lightnessScope)))))))

        
(unless (fboundp 'jm_rgb_1) (defgeneric jm_rgb_1 (this p1)))
(defmethod jm_rgb_1 ((this GDRecolorizer_Rule) _pixel)
  (declare (ignorable this _pixel))
  (let (_hue _saturation _lightness)
  (declare (ignorable _hue _saturation _lightness))
    (block jreturn
            (setf _hue (JR.i32 (* 360 (if (eq (slot-value _pixel 'f_saturation) 0) (slot-value (JR.lexicalField this 'f_to) 'f_hue) (GDRecolorizer_Rule.jm_wrap_1 (JR.i32 (+ (JR.i32 (- (slot-value _pixel 'f_hue) (slot-value (JR.lexicalField this 'f_from) 'f_hue))) (slot-value (JR.lexicalField this 'f_to) 'f_hue))))))))
            (setf _saturation (if (> (slot-value _pixel 'f_lightness) 0.999d0) (slot-value (JR.lexicalField this 'f_to) 'f_saturation) (GDRecolorizer_Rule.jm_clamp_1 (JR.i32 (- (JR.i32 (+ (slot-value _pixel 'f_saturation) (slot-value (JR.lexicalField this 'f_to) 'f_saturation))) (slot-value (JR.lexicalField this 'f_from) 'f_saturation))))))
            (setf _lightness (GDRecolorizer_Rule.jm_clamp_1 (JR.i32 (- (JR.i32 (+ (slot-value _pixel 'f_lightness) (slot-value (JR.lexicalField this 'f_to) 'f_lightness))) (slot-value (JR.lexicalField this 'f_from) 'f_lightness)))))
            (return-from jreturn (logior (logior (JR.i32 (ash (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 0) (logand 16 31))) (JR.i32 (ash (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 8) (logand 8 31)))) (GDInstructionOperands.jm_channel_4 _hue _saturation _lightness 4))))))


(defvar GDRecolorizer.jcell_EMPTY :jnone)
(defun GDRecolorizer.jstatic_EMPTY ()
  (when (eq GDRecolorizer.jcell_EMPTY :jnone) (setf GDRecolorizer.jcell_EMPTY (GDRecolorizer.jnew_0)))
  GDRecolorizer.jcell_EMPTY)
(defun (setf GDRecolorizer.jstatic_EMPTY) (value) (setf GDRecolorizer.jcell_EMPTY value))

    
(defun GDRecolorizer.jnew_0 ()
  (let ((this (make-instance 'GDRecolorizer)))
    (GDRecolorizer.jinit_0 this)
    this))

(defun GDRecolorizer.jinit_0 (this)
  (declare (ignorable this))
    
    
    (setf (slot-value this 'f_rendered) (HashMap.jnew_0))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_rules) (JR.newArray nil 0))
        (setf (JR.lexicalField this 'f_sources) (JR.newArray nil 0 0))))
  this)

    
(defun GDRecolorizer.jnew_3 (_previous _sources _rule)
  (declare (ignorable _previous _sources _rule))
  (let ((this (make-instance 'GDRecolorizer)))
    (GDRecolorizer.jinit_3 this _previous _sources _rule)
    this))

(defun GDRecolorizer.jinit_3 (this _previous _sources _rule)
  (declare (ignorable this _previous _sources _rule))
    
    
    (setf (slot-value this 'f_rendered) (HashMap.jnew_0))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_sources) _sources)
        (setf (JR.lexicalField this 'f_rules) (JR.newArray nil (JR.i32 (+ (length (slot-value _previous 'f_rules)) 1))))
        (JR.arraycopy (slot-value _previous 'f_rules) 0 (JR.lexicalField this 'f_rules) 0 (length (slot-value _previous 'f_rules)))
        (setf (aref (JR.lexicalField this 'f_rules) (length (slot-value _previous 'f_rules))) _rule)))
  this)

    
(defun GDRecolorizer.jm_apply_2 (_pixels _rules)
  (declare (ignorable _pixels _rules))
  (let (_pixel _color _j _i)
  (declare (ignorable _pixel _color _j _i))
    (block jreturn
        (setf _pixel (GDRecolorizer_Hsl.jnew_1 0))
        (progn
            (setf _i 0)
            (block jbreak (loop while (< _i (length _pixels)) do
                (block jcontinue
            (setf _color (aref _pixels _i))
            (if (= (JR.urshift _color 24) 0)
                (progn
                (return-from jcontinue)))
            (jm_set_1 _pixel _color)
            (progn
                (setf _j (JR.i32 (- (length _rules) 1)))
                (block jbreak (loop while (>= _j 0) do
                    (block jcontinue
                (if (jm_matches_1 (aref _rules _j) _pixel)
                    (progn
                    (setf (aref _pixels _i) (logior (logand _color (JR.i32 #xff000000)) (jm_rgb_1 (aref _rules _j) _pixel)))
                    (return-from jbreak))))
                    (setf _j (JR.i32 (- _j 1)))))))
                (setf _i (JR.i32 (+ _i 1)))))))))

    
(unless (fboundp 'jm_frame_2) (defgeneric jm_frame_2 (this p1 p2)))
(defmethod jm_frame_2 ((this GDRecolorizer) _animation _frame)
  (declare (ignorable this _animation _frame))
  (let (_frames _source _image _width _height _pixels _mapped)
  (declare (ignorable _frames _source _image _width _height _pixels _mapped))
    (block jreturn
        (setf _frames (aref (JR.lexicalField this 'f_sources) (max 0 (min _animation (JR.i32 (- (length (JR.lexicalField this 'f_sources)) 1))))))
        (setf _source (aref _frames (JR.floorMod _frame (length _frames))))
        (if (not (jm_containsKey_1 (JR.lexicalField this 'f_rendered) _source))
            (progn
            (setf _image (jm_getSource_0 _source))
            (setf _width (jm_getWidth_0 _image))
            (setf _height (jm_getHeight_0 _image))
            (setf _pixels (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* _width _height)))))
            (jm_getRGB_7 _image _pixels 0 _width 0 0 _width _height)
            (GDRecolorizer.jm_apply_2 _pixels (JR.lexicalField this 'f_rules))
            (setf _mapped (GDWorldImage.jnew_1 _image))
            (jm_setFrame_1 _mapped _pixels)
            (jm_put_2 (JR.lexicalField this 'f_rendered) _source _mapped)))
        (return-from jreturn (jm_get_1 (JR.lexicalField this 'f_rendered) _source)))))


(JR.classPackage "GDRecolorizer" "org.allbinary.game.canvas")

