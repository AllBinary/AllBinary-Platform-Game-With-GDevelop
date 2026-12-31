;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Text properties used by BBText and label-effect events. 
(defclass GDRichText (JObject)
  ((f_markup :initform nil)
   (f_family :initform nil)
   (f_align :initform nil)
   (f_size :initform 0)
   (f_fontScale :initform 0.0d0)
   (f_fontPixels :initform 0.0d0)
   (f_naturalWrap :initform 0.0d0)
   (f_wrap :initform 0)
   (f_color :initform 0)
   (f_outline :initform 0)
   (f_outlineWidth :initform 0)
   (f_shadow :initform nil)
   (f_shadowColor :initform 0)
   (f_distance :initform 0)
   (f_direction :initform 0.0d0)
   (f_drawnLines :initform 0)
   (f_drawnStyles :initform 0)))

(defclass GDRichText_Renderer (JObject)
  ())

(defun GDRichText_Renderer.jnew_0 ()
  (let ((this (make-instance 'GDRichText_Renderer)))
    (JR.rememberOuter this)
    (GDRichText_Renderer.jinit_0 this)
    this))

(defun GDRichText_Renderer.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_paint_5) (defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paint_5 ((this GDRichText_Renderer) _style _graphics _layer _x _y)
  (declare (ignorable this _style _graphics _layer _x _y))
  (let ()
    (block jreturn
            (return-from jreturn nil))))


(defvar GDRichText.jcell_NONE :jnone)
(defun GDRichText.jstatic_NONE ()
  (when (eq GDRichText.jcell_NONE :jnone) (setf GDRichText.jcell_NONE (GDRichText.jnew_0)))
  GDRichText.jcell_NONE)
(defun (setf GDRichText.jstatic_NONE) (value) (setf GDRichText.jcell_NONE value))

(defvar GDRichText.jcell_renderer :jnone)
(defun GDRichText.jstatic_renderer ()
  (when (eq GDRichText.jcell_renderer :jnone) (setf GDRichText.jcell_renderer (GDRichText_Renderer.jnew_0)))
  GDRichText.jcell_renderer)
(defun (setf GDRichText.jstatic_renderer) (value) (setf GDRichText.jcell_renderer value))

(defun GDRichText.jnew_0 ()
  (let ((this (make-instance 'GDRichText)))
    (GDRichText.jinit_0 this)
    this))

(defun GDRichText.jinit_0 (this)
    
    (setf (slot-value this 'f_family) "Arial")
    (setf (slot-value this 'f_align) "left")
    (setf (slot-value this 'f_size) 24)
    (setf (slot-value this 'f_fontScale) 1.0d0)
    (setf (slot-value this 'f_fontPixels) 24.0d0)
    
    
    (setf (slot-value this 'f_color) #xffffff)
    
    
    
    
    
    
    
    
  this)

    
(defun GDRichText.jm_install_1 (_renderer)
  (declare (ignorable _renderer))
  (let ()
    (block jreturn
        (setf (GDRichText.jstatic_renderer) _renderer))))

    
(unless (fboundp 'jm_refreshDimensions_0) (defgeneric jm_refreshDimensions_0 (this)))
(defmethod jm_refreshDimensions_0 ((this GDRichText))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_size) (max 1 (JR.i32 (JR.round (* (JR.lexicalField this 'f_fontPixels) (JR.lexicalField this 'f_fontScale))))))
        (setf (JR.lexicalField this 'f_wrap) (max 0 (JR.i32 (JR.round (* (JR.lexicalField this 'f_naturalWrap) (JR.lexicalField this 'f_fontScale)))))))))

    
(unless (fboundp 'jm_configure_5) (defgeneric jm_configure_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_configure_5 ((this GDRichText) _font _alignment _fontSize _color _width)
  (declare (ignorable this _font _alignment _fontSize _color _width))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_markup) t)
        (setf (JR.lexicalField this 'f_family) _font)
        (setf (JR.lexicalField this 'f_align) _alignment)
        (setf (JR.lexicalField this 'f_size) _fontSize)
        (setf (JR.lexicalField this 'f_fontPixels) (coerce _fontSize 'double-float))
        (setf (JR.lexicalField this 'f_naturalWrap) (coerce _width 'double-float))
        (setf (JR.lexicalField this 'f_color) _color)
        (setf (JR.lexicalField this 'f_wrap) _width))))

    
(unless (fboundp 'jm_configureOutlined_6) (defgeneric jm_configureOutlined_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_configureOutlined_6 ((this GDRichText) _alignment _fontSize _color _width _strokeColor _strokeWidth)
  (declare (ignorable this _alignment _fontSize _color _width _strokeColor _strokeWidth))
  (let ()
    (block jreturn
        (jm_configure_5 this (JR.lexicalField this 'f_family) _alignment _fontSize _color _width)
        (setf (JR.lexicalField this 'f_markup) nil)
        (setf (JR.lexicalField this 'f_outline) (GDRichText.jm_rgb_1 _strokeColor))
        (setf (JR.lexicalField this 'f_outlineWidth) _strokeWidth))))

    
(defun GDRichText.jm_rgb_1 (_value)
  (declare (ignorable _value))
  (let (_first _last)
  (declare (ignorable _first _last))
    (block jreturn
        (if (JR.startsWith _value "#")
            (progn
            (return-from jreturn (Integer.jm_parseInt_2 (JR.substring _value 1) 16))))
        (setf _first (JR.indexOf _value (char-code #\;)))
        (setf _last (JR.lastIndexOf _value (char-code #\;)))
        (if (or (<= _first 0) (= _first _last))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" _value))))
        (return-from jreturn (logior (logior (JR.i32 (ash (Integer.jm_parseInt_1 (JR.substring _value 0 _first)) (logand 16 31))) (JR.i32 (ash (Integer.jm_parseInt_1 (JR.substring _value (JR.i32 (+ _first 1)) _last)) (logand 8 31)))) (Integer.jm_parseInt_1 (JR.substring _value (JR.i32 (+ _last 1)))))))))

    
(unless (fboundp 'jm_paint_4) (defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(defmethod jm_paint_4 ((this GDRichText) _graphics _layer _x _y)
  (declare (ignorable this _graphics _layer _x _y))
  (let ()
    (block jreturn
        (return-from jreturn (jm_paint_5 (GDRichText.jstatic_renderer) this _graphics _layer _x _y)))))


(JR.classPackage "GDRichText" "org.allbinary.game.layer")

