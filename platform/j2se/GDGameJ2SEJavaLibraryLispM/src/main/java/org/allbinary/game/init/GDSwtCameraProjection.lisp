;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.init

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDSwtCameraProjection (GDCameraProjection)
  ())

(defclass GDSwtCameraProjection_WidthGraphics (SwtDisplayGraphics)
  ((f_scale :initform 0.0f0)
   (f_origin :initform 0)))

        
(defun GDSwtCameraProjection_WidthGraphics.jnew_3 (_graphics _scale _origin)
  (declare (ignorable _graphics _scale _origin))
  (let ((this (make-instance 'GDSwtCameraProjection_WidthGraphics)))
    (JR.rememberOuter this)
    (GDSwtCameraProjection_WidthGraphics.jinit_3 this _graphics _scale _origin)
    this))

(defun GDSwtCameraProjection_WidthGraphics.jinit_3 (this _graphics _scale _origin)
  (declare (ignorable this _graphics _scale _origin))
  (let ()
    (block jreturn
            (progn (JR.superInit "SwtDisplayGraphics" 2 this (slot-value _graphics 'f_g) (jm_getImage_0 _graphics))
        
         nil)
            (setf (JR.lexicalField this 'f_scale) _scale)
            (setf (JR.lexicalField this 'f_origin) _origin)))
  this)

        
(unless (fboundp 'jm_drawImage_4) (defgeneric jm_drawImage_4 (this p1 p2 p3 p4)))
(defmethod jm_drawImage_4 ((this GDSwtCameraProjection_WidthGraphics) _image _x _y _anchor)
  (declare (ignorable this _image _x _y _anchor))
  (let (_sourceWidth _height _width _left _dx _dy)
  (declare (ignorable _sourceWidth _height _width _left _dx _dy))
    (block jreturn
            (setf _sourceWidth (jm_getWidth_0 _image))
            (setf _height (jm_getHeight_0 _image))
            (setf _width (JR.round (* (coerce _sourceWidth 'single-float) (JR.lexicalField this 'f_scale))))
            (if (<= _width 0)
                (progn
                (return-from jreturn)))
            (setf _left (JR.i32 (+ (JR.lexicalField this 'f_origin) (JR.round (* (coerce (JR.i32 (- _x (JR.lexicalField this 'f_origin))) 'single-float) (JR.lexicalField this 'f_scale))))))
            (setf _dx (if (/= (logand _anchor (Graphics.jstatic_RIGHT)) 0) _width (if (/= (logand _anchor (Graphics.jstatic_HCENTER)) 0) (JR.idiv _width 2) 0)))
            (setf _dy (if (/= (logand _anchor (Graphics.jstatic_BOTTOM)) 0) _height (if (/= (logand _anchor (Graphics.jstatic_VCENTER)) 0) (JR.idiv _height 2) 0)))
            (jm_drawImage_9 (JR.lexicalField this 'f_g) (jm_getImage_0 _image) 0 0 _sourceWidth _height (JR.i32 (- _left _dx)) (JR.i32 (- _y _dy)) _width _height))))
(JR.inheritStatics "GDSwtCameraProjection_WidthGraphics" "SwtDisplayGraphics")


(defun GDSwtCameraProjection.jnew_0 ()
  (let ((this (make-instance 'GDSwtCameraProjection)))
    (GDSwtCameraProjection.jinit_0 this)
    this))

(defun GDSwtCameraProjection.jinit_0 (this)
  (JR.superInit "GDCameraProjection" 0 this)
  this)

    
(unless (fboundp 'jm_readFrame_4) (defgeneric jm_readFrame_4 (this p1 p2 p3 p4)))
(defmethod jm_readFrame_4 ((this GDSwtCameraProjection) _graphics _pixels _width _height)
  (declare (ignorable this _graphics _pixels _width _height))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_readFrame_4 (call-next-method)))
  (let (_display _image _data _y _red _green _blue _r _g _b _pixel _i)
  (declare (ignorable _display _image _data _y _red _green _blue _r _g _b _pixel _i))
    (block jreturn
        (if (not (typep _graphics 'SwtDisplayGraphics))
            (progn
            (return-from jreturn nil)))
        (setf _display _graphics)
        (if (not (typep (jm_getImage_0 _display) 'SwtMutableImage))
            (progn
            (return-from jreturn nil)))
        (setf _image (jm_getImage_0 _display))
        (if (or (< (jm_getWidth_0 _image) _width) (< (jm_getHeight_0 _image) _height))
            (progn
            (return-from jreturn nil)))
        (setf _data (jm_getImageData_0 (jm_getImage_0 _image)))
        (if (not (slot-value (slot-value _data 'f_palette) 'f_isDirect))
            (progn
            (return-from jreturn nil)))
        (progn
            (setf _y 0)
            (block jbreak (loop while (< _y _height) do
                (block jcontinue
            (jm_getPixels_5 _data 0 _y _width _pixels (JR.i32 (* _y _width))))
                (setf _y (JR.i32 (+ _y 1))))))
        (setf _red (slot-value (slot-value _data 'f_palette) 'f_redMask))
        (setf _green (slot-value (slot-value _data 'f_palette) 'f_greenMask))
        (setf _blue (slot-value (slot-value _data 'f_palette) 'f_blueMask))
        (if (or (or (/= _red #xff0000) (/= _green #xff00)) (/= _blue #xff))
            (progn
            (setf _r (Integer.jm_numberOfTrailingZeros_1 _red))
            (setf _g (Integer.jm_numberOfTrailingZeros_1 _green))
            (setf _b (Integer.jm_numberOfTrailingZeros_1 _blue))
            (progn
                (setf _i 0)
                (block jbreak (loop while (< _i (JR.i32 (* _width _height))) do
                    (block jcontinue
                (setf _pixel (aref _pixels _i))
                (setf (aref _pixels _i) (logior (logior (JR.i32 (ash (JR.urshift (logand _pixel _red) _r) (logand 16 31))) (JR.i32 (ash (JR.urshift (logand _pixel _green) _g) (logand 8 31)))) (JR.urshift (logand _pixel _blue) _b))))
                    (setf _i (JR.i32 (+ _i 1))))))))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_viewport_5) (defgeneric jm_viewport_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_viewport_5 ((this GDSwtCameraProjection) _graphics _x _y _scaleX _scaleY)
  (declare (ignorable this _graphics _x _y _scaleX _scaleY))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_viewport_5 (call-next-method)))
  (let (_transform)
  (declare (ignorable _transform))
    (block jreturn
        (if (not (typep _graphics 'SwtDisplayGraphics))
            (progn
            (return-from jreturn nil)))
        (setf _transform (Transform.jnew_1 (EclipseDisplay.jm_getDefault_0)))
        (unwind-protect (progn
            (jm_setElements_6 _transform _scaleX 0 0 _scaleY _x _y)
            (jm_setTransform_1 (slot-value _graphics 'f_g) _transform))
            (progn
            (jm_dispose_0 _transform)))
        (return-from jreturn t))))

    
(unless (fboundp 'jm_supportsSliderRotation_0) (defgeneric jm_supportsSliderRotation_0 (this)))
(defmethod jm_supportsSliderRotation_0 ((this GDSwtCameraProjection))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(unless (fboundp 'jm_rotateSlider_5) (defgeneric jm_rotateSlider_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_rotateSlider_5 ((this GDSwtCameraProjection) _graphics _zoom _angle _centerX _centerY)
  (declare (ignorable this _graphics _zoom _angle _centerX _centerY))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_rotateSlider_5 (call-next-method)))
  (let (_matrix _swt _util _scale)
  (declare (ignorable _matrix _swt _util _scale))
    (block jreturn
        (if (not (typep _graphics 'SwtDisplayGraphics))
            (progn
            (return-from jreturn)))
        (setf _matrix (Transform.jnew_1 (EclipseDisplay.jm_getDefault_0)))
        (unwind-protect (progn
            (setf _swt _graphics)
            (setf _util (GDUtil.jm_getInstance_0))
            (setf _scale (coerce _zoom 'single-float))
            (jm_setElements_6 _matrix _scale 0 0 _scale (/ (* (coerce (jm_SceneWindowWidth_0 _util) 'single-float) (- 1.0f0 _scale)) 2.0f0) (/ (* (coerce (jm_SceneWindowHeight_0 _util) 'single-float) (- 1.0f0 _scale)) 2.0f0))
            (jm_translate_2 _matrix _centerX _centerY)
            (jm_rotate_1 _matrix _angle)
            (jm_translate_2 _matrix (JR.i32 (- _centerX)) (JR.i32 (- _centerY)))
            (jm_setTransform_1 (slot-value _swt 'f_g) _matrix))
            (progn
            (jm_dispose_0 _matrix))))))

    
(unless (fboundp 'jm_supportsWidthScale_0) (defgeneric jm_supportsWidthScale_0 (this)))
(defmethod jm_supportsWidthScale_0 ((this GDSwtCameraProjection))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(unless (fboundp 'jm_scaleWidth_3) (defgeneric jm_scaleWidth_3 (this p1 p2 p3)))
(defmethod jm_scaleWidth_3 ((this GDSwtCameraProjection) _graphics _widthScale _originX)
  (declare (ignorable this _graphics _widthScale _originX))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_scaleWidth_3 (call-next-method)))
  (let ()
    (block jreturn
        (if (not (typep _graphics 'SwtDisplayGraphics))
            (progn
            (return-from jreturn _graphics)))
        (return-from jreturn (let ((*JR.enclosingInstance* this)) (GDSwtCameraProjection_WidthGraphics.jnew_3 _graphics _widthScale _originX))))))

    
(unless (fboundp 'jm_reflect_4) (defgeneric jm_reflect_4 (this p1 p2 p3 p4)))
(defmethod jm_reflect_4 ((this GDSwtCameraProjection) _graphics _zoom _y _height)
  (declare (ignorable this _graphics _zoom _y _height))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_reflect_4 (call-next-method)))
  (let (_matrix _util _scale)
  (declare (ignorable _matrix _util _scale))
    (block jreturn
        (if (not (typep _graphics 'SwtDisplayGraphics))
            (progn
            (return-from jreturn)))
        (setf _matrix (Transform.jnew_1 (EclipseDisplay.jm_getDefault_0)))
        (unwind-protect (progn
            (setf _util (GDUtil.jm_getInstance_0))
            (setf _scale (coerce _zoom 'single-float))
            (jm_setElements_6 _matrix _scale 0 0 (- _scale) (/ (* (coerce (jm_SceneWindowWidth_0 _util) 'single-float) (- 1.0f0 _scale)) 2.0f0) (+ (/ (* (coerce (jm_SceneWindowHeight_0 _util) 'single-float) (- 1.0f0 _scale)) 2.0f0) (* (coerce (JR.i32 (+ (JR.i32 (* 2 _y)) _height)) 'single-float) _scale)))
            (jm_setTransform_1 (slot-value _graphics 'f_g) _matrix))
            (progn
            (jm_dispose_0 _matrix))))))

    
(unless (fboundp 'jm_transform_2) (defgeneric jm_transform_2 (this p1 p2)))
(defmethod jm_transform_2 ((this GDSwtCameraProjection) _graphics _zoom)
  (declare (ignorable this _graphics _zoom))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_transform_2 (call-next-method)))
  (let (_matrix _util _scale)
  (declare (ignorable _matrix _util _scale))
    (block jreturn
        (if (not (typep _graphics 'SwtDisplayGraphics))
            (progn
            (return-from jreturn)))
        (setf _matrix (Transform.jnew_1 (EclipseDisplay.jm_getDefault_0)))
        (unwind-protect (progn
            (setf _util (GDUtil.jm_getInstance_0))
            (setf _scale (coerce _zoom 'single-float))
            (jm_setElements_6 _matrix _scale 0 0 _scale (/ (* (coerce (jm_SceneWindowWidth_0 _util) 'single-float) (- 1.0f0 _scale)) 2.0f0) (/ (* (coerce (jm_SceneWindowHeight_0 _util) 'single-float) (- 1.0f0 _scale)) 2.0f0))
            (jm_setTransform_1 (slot-value _graphics 'f_g) _matrix))
            (progn
            (jm_dispose_0 _matrix))))))
(JR.inheritStatics "GDSwtCameraProjection" "GDCameraProjection")


(JR.classPackage "GDSwtCameraProjection" "org.allbinary.game.init")

