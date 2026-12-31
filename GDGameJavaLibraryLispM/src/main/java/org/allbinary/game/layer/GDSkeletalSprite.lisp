;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; A single optional animation binding per live layer. 
(defclass GDSkeletalSprite (JObject)
  ((f_fractionalMillis :initform 0.0d0)
   (f_horizontalAnchor :initform 0.0f0)
   (f_verticalAnchor :initform 0.0f0)))

(defclass GDSkeletalSprite_Factory (JObject)
  ())

(defun GDSkeletalSprite_Factory.jnew_0 ()
  (let ((this (make-instance 'GDSkeletalSprite_Factory)))
    (JR.rememberOuter this)
    (GDSkeletalSprite_Factory.jinit_0 this)
    this))

(defun GDSkeletalSprite_Factory.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_create_2) (defgeneric jm_create_2 (this p1 p2)))
(defmethod jm_create_2 ((this GDSkeletalSprite_Factory) _width _height)
  (declare (ignorable this _width _height))
  (let ()
    (block jreturn
            (return-from jreturn (GDSkeletalSprite.jstatic_EMPTY)))))


(defclass GDSkeletalSprite_Texture (JObject)
  ((f_width :initform 0)
   (f_height :initform 0)
   (f_pixels :initform nil)))

        
(defun GDSkeletalSprite_Texture.jnew_1 (_asset)
  (declare (ignorable _asset))
  (let ((this (make-instance 'GDSkeletalSprite_Texture)))
    (JR.rememberOuter this)
    (GDSkeletalSprite_Texture.jinit_1 this _asset)
    this))

(defun GDSkeletalSprite_Texture.jinit_1 (this _asset)
  (declare (ignorable this _asset))
        
        
        
  (let (_source)
  (declare (ignorable _source))
    (block jreturn
            (setf _source (GDWorldImage.jm_load_1 _asset))
            (setf (JR.lexicalField this 'f_width) (jm_getWidth_0 _source))
            (setf (JR.lexicalField this 'f_height) (jm_getHeight_0 _source))
            (setf (JR.lexicalField this 'f_pixels) (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))))
            (jm_getRGB_7 _source (JR.lexicalField this 'f_pixels) 0 (JR.lexicalField this 'f_width) 0 0 (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))))
  this)


(defvar GDSkeletalSprite.jcell_EMPTY :jnone)
(defun GDSkeletalSprite.jstatic_EMPTY ()
  (when (eq GDSkeletalSprite.jcell_EMPTY :jnone) (setf GDSkeletalSprite.jcell_EMPTY (GDSkeletalSprite.jnew_0)))
  GDSkeletalSprite.jcell_EMPTY)
(defun (setf GDSkeletalSprite.jstatic_EMPTY) (value) (setf GDSkeletalSprite.jcell_EMPTY value))

(defvar GDSkeletalSprite.jcell_FACTORIES :jnone)
(defun GDSkeletalSprite.jstatic_FACTORIES ()
  (when (eq GDSkeletalSprite.jcell_FACTORIES :jnone) (setf GDSkeletalSprite.jcell_FACTORIES (HashMap.jnew_0)))
  GDSkeletalSprite.jcell_FACTORIES)
(defun (setf GDSkeletalSprite.jstatic_FACTORIES) (value) (setf GDSkeletalSprite.jcell_FACTORIES value))

(defun GDSkeletalSprite.jnew_0 ()
  (let ((this (make-instance 'GDSkeletalSprite)))
    (GDSkeletalSprite.jinit_0 this)
    this))

(defun GDSkeletalSprite.jinit_0 (this)
    
    
    
  this)

    
(unless (fboundp 'jm_offsetX_1) (defgeneric jm_offsetX_1 (this p1)))
(defmethod jm_offsetX_1 ((this GDSkeletalSprite) _width)
  (declare (ignorable this _width))
  (let ()
    (block jreturn
        (return-from jreturn (JR.round (* (coerce _width 'single-float) (JR.lexicalField this 'f_horizontalAnchor)))))))

    
(unless (fboundp 'jm_offsetY_1) (defgeneric jm_offsetY_1 (this p1)))
(defmethod jm_offsetY_1 ((this GDSkeletalSprite) _height)
  (declare (ignorable this _height))
  (let ()
    (block jreturn
        (return-from jreturn (JR.round (* (coerce _height 'single-float) (JR.lexicalField this 'f_verticalAnchor)))))))

    
(unless (fboundp 'jm_scaledMillis_2) (defgeneric jm_scaledMillis_2 (this p1 p2)))
(defmethod jm_scaledMillis_2 ((this GDSkeletalSprite) _elapsed _speed)
  (declare (ignorable this _elapsed _speed))
  (let (_scaled _whole)
  (declare (ignorable _scaled _whole))
    (block jreturn
        (if (or (<= _elapsed 0) (= _speed 0.0f0))
            (progn
            (return-from jreturn 0)))
        (setf _scaled (+ (JR.lexicalField this 'f_fractionalMillis) (JR.i64 (* _elapsed (abs (coerce _speed 'double-float))))))
        (setf _whole (JR.d2l _scaled))
        (setf (JR.lexicalField this 'f_fractionalMillis) (- _scaled (coerce _whole 'double-float)))
        (return-from jreturn _whole))))

    
(defun GDSkeletalSprite.jm_register_2 (_key _factory)
  (declare (ignorable _key _factory))
  (let ()
    (block jreturn
        (jm_put_2 (GDSkeletalSprite.jstatic_FACTORIES) _key _factory))))

    
(defun GDSkeletalSprite.jm_update_3 (_layer _key _millis)
  (declare (ignorable _layer _key _millis))
  (let (_factory _width _height _clip _pixels _first)
  (declare (ignorable _factory _width _height _clip _pixels _first))
    (block jreturn
        (if (eq (slot-value _layer 'f_skeleton) (GDSkeletalSprite.jstatic_EMPTY))
            (progn
            (setf _factory (jm_get_1 (GDSkeletalSprite.jstatic_FACTORIES) _key))
            (if (null _factory)
                (progn
                (JR.throw (JR.newException "IllegalStateException" (JR.concat "Missing skeletal sprite factory " _key)))))
            (setf _width (slot-value (slot-value _layer 'f_gdObject) 'f_width))
            (setf _height (slot-value (slot-value _layer 'f_gdObject) 'f_height))
            (if (or (<= _width 0) (<= _height 0))
                (progn
                (return-from jreturn)))
            (setf (slot-value _layer 'f_skeleton) (jm_create_2 _factory _width _height))))
        (setf _clip (jm_getAnimationFromIndex_1 (slot-value _layer 'f_gdObject) (slot-value (slot-value _layer 'f_gdObject) 'f_animation)))
        (jm_setMixDuration_1 (slot-value _layer 'f_skeleton) (slot-value (slot-value _layer 'f_gdObject) 'f_animationMixingDuration))
        (setf _pixels (jm_advance_2 (slot-value _layer 'f_skeleton) _clip (if (slot-value _layer 'f_animationPaused) 0 (jm_scaledMillis_2 (slot-value _layer 'f_skeleton) _millis (slot-value (slot-value _layer 'f_gdObject) 'f_timeScale)))))
        (if (/= (length _pixels) 0)
            (progn
            (if (= (length (slot-value _layer 'f_worldImage)) 0)
                (progn
                (setf _first (Image.jm_createRGBImage_4 _pixels (slot-value (slot-value _layer 'f_gdObject) 'f_width) (slot-value (slot-value _layer 'f_gdObject) 'f_height) t))
                (setf (slot-value _layer 'f_worldImage) (vector (GDWorldImage.jnew_1 _first)))))
            (jm_setFrame_1 (aref (slot-value _layer 'f_worldImage) 0) _pixels))))))

    
(unless (fboundp 'jm_setMixDuration_1) (defgeneric jm_setMixDuration_1 (this p1)))
(defmethod jm_setMixDuration_1 ((this GDSkeletalSprite) _seconds)
  (declare (ignorable this _seconds))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_advance_2) (defgeneric jm_advance_2 (this p1 p2)))
(defmethod jm_advance_2 ((this GDSkeletalSprite) _clip _millis)
  (declare (ignorable this _clip _millis))
  (let ()
    (block jreturn
        (return-from jreturn (JR.tagArray "I" (JR.newArray 0 0))))))


(JR.classPackage "GDSkeletalSprite" "org.allbinary.game.layer")

