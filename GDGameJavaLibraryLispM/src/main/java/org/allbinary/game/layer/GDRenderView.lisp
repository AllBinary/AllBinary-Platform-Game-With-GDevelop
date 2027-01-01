;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

; Render a camera snapshot into the bounds of an existing sprite at its own draw order. 
(defclass GDRenderView (JObject)
  ((f_layers :initform nil)
   (f_left :initform 0)
   (f_top :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_excluded :initform nil)
   (f_projectPart :initform nil)))

(defvar GDRenderView.jcell_EMPTY :jnone)
(defun GDRenderView.jstatic_EMPTY ()
  (when (eq GDRenderView.jcell_EMPTY :jnone) (setf GDRenderView.jcell_EMPTY (GDRenderView.jnew_0)))
  GDRenderView.jcell_EMPTY)
(defun (setf GDRenderView.jstatic_EMPTY) (value) (setf GDRenderView.jcell_EMPTY value))

(defun GDRenderView.jnew_0 ()
  (let ((this (make-instance 'GDRenderView)))
    (GDRenderView.jinit_0 this)
    this))

(defun GDRenderView.jinit_0 (this)
    (setf (slot-value this 'f_layers) (AllBinaryGameLayerManager.jm_getNullInstance_0))
    
    
    
    
    (setf (slot-value this 'f_excluded) "")
    (setf (slot-value this 'f_projectPart) "")
  this)

    
(unless (fboundp 'jm_showProject_3) (defgeneric jm_showProject_3 (this p1 p2 p3)))
(defmethod jm_showProject_3 ((this GDRenderView) _part _width _height)
  (declare (ignorable this _part _width _height))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_projectPart) _part))))

    
(unless (fboundp 'jm_capture_6) (defgeneric jm_capture_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_capture_6 ((this GDRenderView) _layers _left _top _width _height _excluded)
  (declare (ignorable this _layers _left _top _width _height _excluded))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_layers) _layers)
        (setf (JR.lexicalField this 'f_left) _left)
        (setf (JR.lexicalField this 'f_top) _top)
        (setf (JR.lexicalField this 'f_width) _width)
        (setf (JR.lexicalField this 'f_height) _height)
        (setf (JR.lexicalField this 'f_excluded) _excluded))))

    
(unless (fboundp 'jm_paint_5) (defgeneric jm_paint_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_paint_5 ((this GDRenderView) _graphics _x _y _width _height)
  (declare (ignorable this _graphics _x _y _width _height))
  (let (_color _clipX _clipY _clipW _clipH _projection _saved _mapped _item _i)
  (declare (ignorable _color _clipX _clipY _clipW _clipH _projection _saved _mapped _item _i))
    (block jreturn
        (if (> (length (JR.lexicalField this 'f_projectPart)) 0)
            (progn
            (setf _color (jm_getColor_0 _graphics))
            (jm_paintPart_6 (GDProjectEditor.jm_getInstance_0) _graphics (JR.lexicalField this 'f_projectPart) _x _y (JR.lexicalField this 'f_width) (JR.lexicalField this 'f_height))
            (jm_setColor_1 _graphics _color)
            (return-from jreturn t)))
        (if (or (or (or (<= (JR.lexicalField this 'f_width) 0) (<= (JR.lexicalField this 'f_height) 0)) (<= _width 0)) (<= _height 0))
            (progn
            (return-from jreturn nil)))
        (setf _clipX (jm_getClipX_0 _graphics))
        (setf _clipY (jm_getClipY_0 _graphics))
        (setf _clipW (jm_getClipWidth_0 _graphics))
        (setf _clipH (jm_getClipHeight_0 _graphics))
        (if (or (or (or (>= _x (JR.i32 (+ _clipX _clipW))) (>= _y (JR.i32 (+ _clipY _clipH)))) (<= (JR.i32 (+ _x _width)) _clipX)) (<= (JR.i32 (+ _y _height)) _clipY))
            (progn
            (return-from jreturn t)))
        (setf _projection (GDCameraProjection.jm_getInstance_0))
        (setf _saved (jm_clipViewport_5 _projection _graphics _x _y _width _height))
        (setf _mapped nil)
        (unwind-protect (progn
            (setf _mapped (jm_viewport_5 _projection _graphics _x _y (/ (coerce _width 'single-float) (coerce (JR.lexicalField this 'f_width) 'single-float)) (/ (coerce _height 'single-float) (coerce (JR.lexicalField this 'f_height) 'single-float))))
            (if (not _mapped)
                (progn
                (return-from jreturn nil)))
            (progn
                (setf _i (JR.i32 (- (jm_getSize_0 (JR.lexicalField this 'f_layers)) 1)))
                (block jbreak (loop while (>= _i 0) do
                    (block jcontinue
                (if (not (typep (jm_getLayerAt_1 (JR.lexicalField this 'f_layers) _i) 'GDGameLayer))
                    (progn
                    (return-from jcontinue)))
                (setf _item (jm_getLayerAt_1 (JR.lexicalField this 'f_layers) _i))
                (if (or (or (or (not (jm_isVisible_0 _item)) (jm_isDestroyed_0 _item)) (not (eq (slot-value _item 'f_renderView) (GDRenderView.jstatic_EMPTY)))) (equal (JR.lexicalField this 'f_excluded) (slot-value (slot-value _item 'f_gdObject) 'f_name)))
                    (progn
                    (return-from jcontinue)))
                (jm_paintView_4 _item _graphics (JR.lexicalField this 'f_left) (JR.lexicalField this 'f_top) t))
                    (setf _i (JR.i32 (- _i 1)))))))
            (progn
            (if _mapped
                (progn
                (jm_transform_2 _projection _graphics 1.0d0)))
            (jm_restoreViewport_6 _projection _graphics _saved _clipX _clipY _clipW _clipH)))
        (return-from jreturn t))))


(JR.classPackage "GDRenderView" "org.allbinary.game.layer")

