;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;;
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;;
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;;
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GDGameLayer (MultiPlayerGameLayer)
  ((f_stringUtil :initform nil)
   (f_frameUtil :initform nil)
   (f_scaleFactorFactory :initform nil)
   (f_SCALE_FACTOR :initform 0)
   (f_SCALE_FACTOR2 :initform 0)
   (f_quarterWidth :initform 0)
   (f_quarterHeight :initform 0)
   (f_combatBaseBehaviorP :initform nil)
   (f_initIndexedAnimationInterfaceArrayP :initform nil)
   (f_indexedAnimationInterfaceArrayP :initform nil)
   (f_resetAnimationBehavior :initform nil)
   (f_velocityInterface :initform nil)
   (f_realX :initform 0)
   (f_realY :initform 0)
   (f_dimensionalBehavior :initform nil)
   (f_gameLayerList :initform nil)
   (f_gameLayerDestroyedList :initform nil)
   (f_behaviorList :initform nil)
   (f_rectangleArrayOfArrays :initform nil)
   (f_linkedGDGameLayerList :initform nil)
   (f_tileSurfaces :initform nil)
   (f_spriteMask :initform nil)
   (f_maskSource :initform nil)
   (f_assignment :initform 0)
   (f_maskAssignment :initform 0)
   (f_bitmapText :initform nil)
   (f_rectanglePath :initform nil)
   (f_strokeSurface :initform nil)
   (f_abilities :initform nil)
   (f_score :initform 0.0d0)
   (f_viewControl :initform nil)
   (f_field :initform nil)
   (f_fieldMask :initform nil)
   (f_barMaximum :initform 0)
   (f_barValue :initform 0.0d0)
   (f_scrollView :initform nil)
   (f_buttonEffect :initform nil)
   (f_styledText :initform nil)
   (f_pathOverlay :initform nil)
   (f_emitters :initform nil)
   (f_tiledImage :initform nil)
   (f_mirrored :initform nil)
   (f_unitWidth :initform 0)
   (f_fullWidth :initform 0)
   (f_panelMargins :initform nil)
   (f_panelTiled :initform nil)
   (f_textureOffsetX :initform 0.0d0)
   (f_textureOffsetY :initform 0.0d0)
   (f_worldImage :initform nil)
   (f_recolorizer :initform nil)
   (f_skeleton :initform nil)
   (f_tiledScene :initform nil)
   (f_grid :initform nil)
   (f_pathFrame :initform nil)
   (f_pathOriginX :initform 0.0d0)
   (f_pathOriginY :initform 0.0d0)
   (f_hasPathBox :initform nil)
   (f_pathLeft :initform 0.0d0)
   (f_pathTop :initform 0.0d0)
   (f_pathRight :initform 0.0d0)
   (f_pathBottom :initform 0.0d0)
   (f_sliderAngle :initform 0)
   (f_viewOriginX :initform 0)
   (f_renderView :initform nil)
   (f_lightMap :initform nil)
   (f_selector :initform nil)
   (f_minimap :initform nil)
   (f_chatBubble :initform nil)
   (f_viewOriginY :initform 0)
   (f_viewZoom :initform 0.0d0)
   (f_spriteRasterWidth :initform 0)
   (f_spriteRasterHeight :initform 0)
   (f_projectWidth :initform nil)
   (f_titleMenu :initform nil)
   (f_upgradePicker :initform nil)
   (f_gamepadTester :initform nil)
   (f_weaponHud :initform nil)
   (f_characterSelector :initform nil)
   (f_questPanel :initform nil)
   (f_gameOverDialog :initform nil)
   (f_dialogueBox :initform nil)
   (f_transition :initform nil)
   (f_dialog :initform nil)
   (f_shop :initform nil)
   (f_floatingLabel :initform nil)
   (f_sceneLayerVisible :initform nil)
   (f_gdObject :initform nil)
   (f_primitiveDrawing :initform nil)
   (f_scalableProcessor :initform nil)
   (f_moveProcessor :initform nil)
   (f_processor :initform nil)
   (f_velocityBehavior :initform nil)
   (f_centeredTextBox :initform nil)
   (f_textChangeListener :initform nil)
   (f_placementX :initform 0)
   (f_placementY :initform 0)
   (f_hasPlacement :initform nil)
   (f_timedAnimation :initform 0)
   (f_animationPaused :initform nil)
   (f_pausedFrame :initform 0)
   (f_singleFrameElapsed :initform 0)
   (f_singleFrameDuration :initform 0)
   (f_textEntryActive :initform nil)
   (f_textEntryValue :initform nil)))

(defclass GDGameLayer_MoveProcessor (Processor)
  ((f_gameLayer :initform nil)))

        
(defun GDGameLayer_MoveProcessor.jnew_1 (_gameLayer)
  (declare (ignorable _gameLayer))
  (let ((this (make-instance 'GDGameLayer_MoveProcessor)))
    (JR.rememberOuter this)
    (GDGameLayer_MoveProcessor.jinit_1 this _gameLayer)
    this))

(defun GDGameLayer_MoveProcessor.jinit_1 (this _gameLayer)
  (declare (ignorable this _gameLayer))
  (JR.superInit "Processor" 0 this)
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_gameLayer) _gameLayer)))
  this)

        
(unless (fboundp 'jm_processt_1) (defgeneric jm_processt_1 (this p1)))
(defmethod jm_processt_1 ((this GDGameLayer_MoveProcessor) _timeDelta)
  (declare (ignorable this _timeDelta))
  (let ()
    (block jreturn
            (jm_move_0 (JR.lexicalField this 'f_gameLayer)))))
(JR.inheritStatics "GDGameLayer_MoveProcessor" "Processor")


(defclass GDGameLayer_MoveAndUpdateProcessor (Processor)
  ((f_gameLayer :initform nil)))

        
(defun GDGameLayer_MoveAndUpdateProcessor.jnew_1 (_gameLayer)
  (declare (ignorable _gameLayer))
  (let ((this (make-instance 'GDGameLayer_MoveAndUpdateProcessor)))
    (JR.rememberOuter this)
    (GDGameLayer_MoveAndUpdateProcessor.jinit_1 this _gameLayer)
    this))

(defun GDGameLayer_MoveAndUpdateProcessor.jinit_1 (this _gameLayer)
  (declare (ignorable this _gameLayer))
  (JR.superInit "Processor" 0 this)
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_gameLayer) _gameLayer)))
  this)

        
(unless (fboundp 'jm_processt_1) (defgeneric jm_processt_1 (this p1)))
(defmethod jm_processt_1 ((this GDGameLayer_MoveAndUpdateProcessor) _timeDelta)
  (declare (ignorable this _timeDelta))
  (let ()
    (block jreturn
            (jm_move_0 (JR.lexicalField this 'f_gameLayer))
            (jm_updateGDObject_1 (JR.lexicalField this 'f_gameLayer) _timeDelta))))
(JR.inheritStatics "GDGameLayer_MoveAndUpdateProcessor" "Processor")


(defclass GDGameLayer_GDTextChangeListener (TextChangeListener)
  ((f_gameLayer :initform nil)))

        
(defun GDGameLayer_GDTextChangeListener.jnew_1 (_gameLayer)
  (declare (ignorable _gameLayer))
  (let ((this (make-instance 'GDGameLayer_GDTextChangeListener)))
    (JR.rememberOuter this)
    (GDGameLayer_GDTextChangeListener.jinit_1 this _gameLayer)
    this))

(defun GDGameLayer_GDTextChangeListener.jinit_1 (this _gameLayer)
  (declare (ignorable this _gameLayer))
  (JR.superInit "TextChangeListener" 0 this)
        
  (let ()
    (block jreturn
            (setf (JR.lexicalField this 'f_gameLayer) _gameLayer)))
  this)

        
(unless (fboundp 'jm_onMeasure_0) (defgeneric jm_onMeasure_0 (this)))
(defmethod jm_onMeasure_0 ((this GDGameLayer_GDTextChangeListener))
  (declare (ignorable this))
  (let ()
    (block jreturn
            (if (not (slot-value (JR.lexicalField this 'f_gameLayer) 'f_centeredTextBox))
                (progn
                (jm_onMeasure_0 (JR.lexicalField this 'f_gameLayer)))))))
(JR.inheritStatics "GDGameLayer_GDTextChangeListener" "TextChangeListener")


(defvar GDGameLayer.jcell_HACK_ANIMATION_NAME :jnone)
(defun GDGameLayer.jstatic_HACK_ANIMATION_NAME ()
  (when (eq GDGameLayer.jcell_HACK_ANIMATION_NAME :jnone) (setf GDGameLayer.jcell_HACK_ANIMATION_NAME "ttack"))
  GDGameLayer.jcell_HACK_ANIMATION_NAME)
(defun (setf GDGameLayer.jstatic_HACK_ANIMATION_NAME) (value) (setf GDGameLayer.jcell_HACK_ANIMATION_NAME value))

(defvar GDGameLayer.jcell_NO_TILE_SURFACES :jnone)
(defun GDGameLayer.jstatic_NO_TILE_SURFACES ()
  (when (eq GDGameLayer.jcell_NO_TILE_SURFACES :jnone) (setf GDGameLayer.jcell_NO_TILE_SURFACES (JR.tagArray "I" (JR.newArray 0 0))))
  GDGameLayer.jcell_NO_TILE_SURFACES)
(defun (setf GDGameLayer.jstatic_NO_TILE_SURFACES) (value) (setf GDGameLayer.jcell_NO_TILE_SURFACES value))

(defvar GDGameLayer.jcell_NO_WORLD_IMAGE :jnone)
(defun GDGameLayer.jstatic_NO_WORLD_IMAGE ()
  (when (eq GDGameLayer.jcell_NO_WORLD_IMAGE :jnone) (setf GDGameLayer.jcell_NO_WORLD_IMAGE (JR.newArray nil 0)))
  GDGameLayer.jcell_NO_WORLD_IMAGE)
(defun (setf GDGameLayer.jstatic_NO_WORLD_IMAGE) (value) (setf GDGameLayer.jcell_NO_WORLD_IMAGE value))

(defvar GDGameLayer.jcell_SHARED_FRAME_FACTORY :jnone)
(defun GDGameLayer.jstatic_SHARED_FRAME_FACTORY ()
  (when (eq GDGameLayer.jcell_SHARED_FRAME_FACTORY :jnone) (setf GDGameLayer.jcell_SHARED_FRAME_FACTORY (vector (NullRotationAnimationFactory.jm_getFactoryInstance_0))))
  GDGameLayer.jcell_SHARED_FRAME_FACTORY)
(defun (setf GDGameLayer.jstatic_SHARED_FRAME_FACTORY) (value) (setf GDGameLayer.jcell_SHARED_FRAME_FACTORY value))

(defvar GDGameLayer.jcell_NO_EMITTERS :jnone)
(defun GDGameLayer.jstatic_NO_EMITTERS ()
  (when (eq GDGameLayer.jcell_NO_EMITTERS :jnone) (setf GDGameLayer.jcell_NO_EMITTERS (JR.newArray nil 0)))
  GDGameLayer.jcell_NO_EMITTERS)
(defun (setf GDGameLayer.jstatic_NO_EMITTERS) (value) (setf GDGameLayer.jcell_NO_EMITTERS value))

(defvar GDGameLayer.jcell_MAX_ANDROID_SPRITE_EDGE :jnone)
(defun GDGameLayer.jstatic_MAX_ANDROID_SPRITE_EDGE ()
  (when (eq GDGameLayer.jcell_MAX_ANDROID_SPRITE_EDGE :jnone) (setf GDGameLayer.jcell_MAX_ANDROID_SPRITE_EDGE 2048))
  GDGameLayer.jcell_MAX_ANDROID_SPRITE_EDGE)
(defun (setf GDGameLayer.jstatic_MAX_ANDROID_SPRITE_EDGE) (value) (setf GDGameLayer.jcell_MAX_ANDROID_SPRITE_EDGE value))

    
(unless (fboundp 'jm_clipToSprite_3) (defgeneric jm_clipToSprite_3 (this p1 p2 p3)))
(defmethod jm_clipToSprite_3 ((this GDGameLayer) _source _anchorX _anchorY)
  (declare (ignorable this _source _anchorX _anchorY))
  (let ()
    (block jreturn
        (if (eq _source this)
            (progn
            (return-from jreturn)))
        (setf (JR.lexicalField this 'f_spriteMask) _source)
        (setf (JR.lexicalField this 'f_maskAssignment) (slot-value _source 'f_assignment))
        (setf (slot-value _source 'f_maskSource) t)
        (setf (slot-value (slot-value _source 'f_gdObject) 'f_maskAnchorX) _anchorX)
        (setf (slot-value (slot-value _source 'f_gdObject) 'f_maskAnchorY) _anchorY))))

    
(unless (fboundp 'jm_initPathDrawing_4) (defgeneric jm_initPathDrawing_4 (this p1 p2 p3 p4)))
(defmethod jm_initPathDrawing_4 ((this GDGameLayer) _absolute _fill _outline _thickness)
  (declare (ignorable this _absolute _fill _outline _thickness))
  (let ()
    (block jreturn
        (jm_initPathDrawing_5 this _absolute _fill _outline _thickness t))))

    
(unless (fboundp 'jm_initPathDrawing_5) (defgeneric jm_initPathDrawing_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_initPathDrawing_5 ((this GDGameLayer) _absolute _fill _outline _thickness _clearBetweenFrames)
  (declare (ignorable this _absolute _fill _outline _thickness _clearBetweenFrames))
  (let (_drawing)
  (declare (ignorable _drawing))
    (block jreturn
        (setf _drawing (GDPrimitiveDrawing.jnew_0))
        (setf (slot-value _drawing 'f_clearBetweenFrames) _clearBetweenFrames)
        (setf (slot-value _drawing 'f_absolute) _absolute)
        (jm_color_2 _drawing t _fill)
        (jm_color_2 _drawing nil _outline)
        (setf (slot-value _drawing 'f_outlineSize) _thickness)
        (setf (JR.lexicalField this 'f_primitiveDrawing) _drawing))))

    
(unless (fboundp 'jm_initRectanglePath_7) (defgeneric jm_initRectanglePath_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_initRectanglePath_7 ((this GDGameLayer) _width _height _horizontal _vertical _clockwise _corner _easing)
  (declare (ignorable this _width _height _horizontal _vertical _clockwise _corner _easing))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_rectanglePath) (GDRectanglePath.jnew_8 this _width _height _horizontal _vertical _clockwise _corner _easing)))))

    
(defun GDGameLayer.jm_rectangleCoordinate_2 (_owners _property)
  (declare (ignorable _owners _property))
  (let (_owner)
  (declare (ignorable _owner))
    (block jreturn
        (if (= (jm_size_0 _owners) 0)
            (progn
            (return-from jreturn 0)))
        (setf _owner (jm_get_1 _owners 0))
        (return-from jreturn (JR.i32 (JR.round (jm_value_1 (slot-value _owner 'f_rectanglePath) _property)))))))

    
(unless (fboundp 'jm_initAbilityBar_10) (defgeneric jm_initAbilityBar_10 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10)))
(defmethod jm_initAbilityBar_10 ((this GDGameLayer) _atlas _names _width _height _x _y _size _spacing _vertical _keys)
  (declare (ignorable this _atlas _names _width _height _x _y _size _spacing _vertical _keys))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_abilities) (GDAbilityBar.jnew_10 _atlas _names _width _height _x _y _size _spacing _vertical _keys))
        (jm_updateSize_2 (JR.lexicalField this 'f_gdObject) _width _height)
        (jm_setWidth_1 this _width)
        (jm_setHeight_1 this _height))))

    
(unless (fboundp 'jm_control_0) (defgeneric jm_control_0 (this)))
(defmethod jm_control_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (eq (JR.lexicalField this 'f_viewControl) (GDViewControl.jstatic_EMPTY))
            (progn
            (setf (JR.lexicalField this 'f_viewControl) (GDViewControl.jnew_0))))
        (return-from jreturn (JR.lexicalField this 'f_viewControl)))))

    
(unless (fboundp 'jm_initField_4) (defgeneric jm_initField_4 (this p1 p2 p3 p4)))
(defmethod jm_initField_4 ((this GDGameLayer) _width _height _cellWidth _cellHeight)
  (declare (ignorable this _width _height _cellWidth _cellHeight))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_field) (GDMarchingField.jnew_4 _width _height _cellWidth _cellHeight)))))

    
(unless (fboundp 'jm_initResourceBar_2) (defgeneric jm_initResourceBar_2 (this p1 p2)))
(defmethod jm_initResourceBar_2 ((this GDGameLayer) _maximum _value)
  (declare (ignorable this _maximum _value))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_barMaximum) _maximum)
        (jm_setBarValue_1 this _value))))

    
(unless (fboundp 'jm_barValue_0) (defgeneric jm_barValue_0 (this)))
(defmethod jm_barValue_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_barValue)))))

    
(unless (fboundp 'jm_setBarValue_1) (defgeneric jm_setBarValue_1 (this p1)))
(defmethod jm_setBarValue_1 ((this GDGameLayer) _value)
  (declare (ignorable this _value))
  (let (_frame)
  (declare (ignorable _frame))
    (block jreturn
        (setf (JR.lexicalField this 'f_barValue) (max 0 (min _value (JR.lexicalField this 'f_barMaximum))))
        (setf _frame (JR.i32 (JR.round (JR.lexicalField this 'f_barValue))))
        (if (jm_setAnimationByIndex_1 (JR.lexicalField this 'f_gdObject) _frame)
            (progn
            (jm_resetAnimation_0 this))))))

    
(unless (fboundp 'jm_score_0) (defgeneric jm_score_0 (this)))
(defmethod jm_score_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_score)))))

    
(unless (fboundp 'jm_setScore_1) (defgeneric jm_setScore_1 (this p1)))
(defmethod jm_setScore_1 ((this GDGameLayer) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_score) _value)
        (jm_setText_1 (JR.lexicalField this 'f_bitmapText) (JR.concat "@" (JR.str (if (= _value (coerce (JR.d2l _value) 'double-float)) (JR.str (JR.d2l _value)) (JR.float _value))))))))

    
(unless (fboundp 'jm_initScore_6) (defgeneric jm_initScore_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_initScore_6 ((this GDGameLayer) _asset _metrics _width _height _rgb _value)
  (declare (ignorable this _asset _metrics _width _height _rgb _value))
  (let ()
    (block jreturn
        (jm_initBitmapText_6 this _asset _metrics 1.0d0 0 #xffffff "")
        (jm_colorGlyphs_2 (JR.lexicalField this 'f_bitmapText) "0123456789-." _rgb)
        (jm_updateSize_2 (JR.lexicalField this 'f_gdObject) _width _height)
        (jm_setWidth_1 this _width)
        (jm_setHeight_1 this _height)
        (jm_setScore_1 this _value))))

    
(unless (fboundp 'jm_initScrollView_5) (defgeneric jm_initScrollView_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_initScrollView_5 ((this GDGameLayer) _asset _width _height _track _thumb)
  (declare (ignorable this _asset _width _height _track _thumb))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_scrollView) (GDScrollView.jnew_5 _asset _width _height _track _thumb))
        (jm_updateSize_2 (JR.lexicalField this 'f_gdObject) _width _height)
        (jm_setWidth_1 this _width)
        (jm_setHeight_1 this _height))))

    
(unless (fboundp 'jm_textStyle_0) (defgeneric jm_textStyle_0 (this)))
(defmethod jm_textStyle_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (eq (JR.lexicalField this 'f_styledText) (GDRichText.jstatic_NONE))
            (progn
            (setf (JR.lexicalField this 'f_styledText) (GDRichText.jnew_0))))
        (return-from jreturn (JR.lexicalField this 'f_styledText)))))

    
(unless (fboundp 'jm_setTextGeometry_2) (defgeneric jm_setTextGeometry_2 (this p1 p2)))
(defmethod jm_setTextGeometry_2 ((this GDGameLayer) _width _height)
  (declare (ignorable this _width _height))
  (let ()
    (block jreturn
        (jm_updateSize_2 (JR.lexicalField this 'f_gdObject) _width _height)
        (jm_setWidth_1 this _width)
        (jm_setHeight_1 this _height))))

    
(unless (fboundp 'jm_initBitmapText_6) (defgeneric jm_initBitmapText_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_initBitmapText_6 ((this GDGameLayer) _image _metrics _scale _wrap _tint _initial)
  (declare (ignorable this _image _metrics _scale _wrap _tint _initial))
  (let ()
    (block jreturn
        (if (eq (JR.lexicalField this 'f_bitmapText) (GDBitmapText.jstatic_EMPTY))
            (progn
            (setf (JR.lexicalField this 'f_bitmapText) (GDBitmapText.jnew_6 _image _metrics _scale _wrap _tint _initial)))))))

    
(unless (fboundp 'jm_reflect_4) (defgeneric jm_reflect_4 (this p1 p2 p3 p4)))
(defmethod jm_reflect_4 ((this GDGameLayer) _source _x _y _opacity)
  (declare (ignorable this _source _x _y _opacity))
  (let (_original)
  (declare (ignorable _original))
    (block jreturn
        (setf (JR.lexicalField this 'f_mirrored) t)
        (setf _original (slot-value _source 'f_gdObject))
        (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_zOrder) (JR.i32 (- (slot-value _original 'f_zOrder) 1)))
        (jm_setPosition_3 this _x _y (slot-value (JR.lexicalField this 'f_gdObject) 'f_zOrder))
        (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_opacity) (max 0 (min 255 _opacity)))
        (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_scaleX) (slot-value _original 'f_scaleX))
        (if (< (slot-value _original 'f_animation) (length (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP)))
            (progn
            (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation) (slot-value _original 'f_animation))
            (jm_setFrame_1 (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) (slot-value _original 'f_animation)) (jm_getFrame_0 (aref (slot-value _source 'f_initIndexedAnimationInterfaceArrayP) (slot-value _original 'f_animation))))))
        (jm_setAngle_2 (JR.lexicalField this 'f_gdObject) (JR.i16 (JR.i32 (- (jm_Angle_0 _original)))) this)
        (jm_updateGDObject_1 this 0))))

    
(unless (fboundp 'jm_configureUnits_3) (defgeneric jm_configureUnits_3 (this p1 p2 p3)))
(defmethod jm_configureUnits_3 ((this GDGameLayer) _unitWidth _width _height)
  (declare (ignorable this _unitWidth _width _height))
  (let ()
    (block jreturn
        (if (= (JR.lexicalField this 'f_unitWidth) 0)
            (progn
            (setf (JR.lexicalField this 'f_unitWidth) _unitWidth)
            (setf (JR.lexicalField this 'f_fullWidth) _width)
            (jm_updateSize_2 (JR.lexicalField this 'f_gdObject) _width _height))))))

    
(unless (fboundp 'jm_setUnits_1) (defgeneric jm_setUnits_1 (this p1)))
(defmethod jm_setUnits_1 ((this GDGameLayer) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (if (> (JR.lexicalField this 'f_unitWidth) 0)
            (progn
            (jm_updateSize_2 (JR.lexicalField this 'f_gdObject) (JR.i32 (max 0 (min (JR.lexicalField this 'f_fullWidth) (* _value (coerce (JR.lexicalField this 'f_unitWidth) 'double-float))))) (slot-value (JR.lexicalField this 'f_gdObject) 'f_height)))))))

    
(unless (fboundp 'jm_configurePanel_5) (defgeneric jm_configurePanel_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_configurePanel_5 ((this GDGameLayer) _left _top _right _bottom _tiled)
  (declare (ignorable this _left _top _right _bottom _tiled))
  (let ()
    (block jreturn
        (if (= (length (JR.lexicalField this 'f_panelMargins)) 0)
            (progn
            (setf (JR.lexicalField this 'f_panelMargins) (vector _left _top _right _bottom))
            (setf (JR.lexicalField this 'f_panelTiled) _tiled))))))

    
(unless (fboundp 'jm_initGrid_7) (defgeneric jm_initGrid_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_initGrid_7 ((this GDGameLayer) _image _atlas _columns _rows _size _cells _solid)
  (declare (ignorable this _image _atlas _columns _rows _size _cells _solid))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_worldImage) (vector (GDWorldImage.jnew_1 _image)))
        (setf (JR.lexicalField this 'f_grid) (GDMutableGrid.jnew_7 this _atlas _columns _rows _size _cells _solid)))))

    
(unless (fboundp 'jm_initTiledScene_6) (defgeneric jm_initTiledScene_6 (this p1 p2 p3 p4 p5 p6)))
(defmethod jm_initTiledScene_6 ((this GDGameLayer) _image _map _mode _index _fps _speed)
  (declare (ignorable this _image _map _mode _index _fps _speed))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_worldImage) (vector (GDWorldImage.jnew_1 _image)))
        (setf (JR.lexicalField this 'f_tiledScene) (GDTiledScene.jnew_5 _map _mode _index _fps _speed)))))

    
(unless (fboundp 'jm_pathBox_4) (defgeneric jm_pathBox_4 (this p1 p2 p3 p4)))
(defmethod jm_pathBox_4 ((this GDGameLayer) _x1 _y1 _x2 _y2)
  (declare (ignorable this _x1 _y1 _x2 _y2))
  (let (_sx _sy)
  (declare (ignorable _sx _sy))
    (block jreturn
        (setf _sx (abs (slot-value (JR.lexicalField this 'f_gdObject) 'f_scaleX)))
        (setf _sy (abs (slot-value (JR.lexicalField this 'f_gdObject) 'f_scaleY)))
        (setf (JR.lexicalField this 'f_pathLeft) (* (- (min _x1 _x2) (JR.lexicalField this 'f_pathOriginX)) _sx))
        (setf (JR.lexicalField this 'f_pathTop) (* (- (min _y1 _y2) (JR.lexicalField this 'f_pathOriginY)) _sy))
        (setf (JR.lexicalField this 'f_pathRight) (* (- (max _x1 _x2) (JR.lexicalField this 'f_pathOriginX)) _sx))
        (setf (JR.lexicalField this 'f_pathBottom) (* (- (max _y1 _y2) (JR.lexicalField this 'f_pathOriginY)) _sy))
        (setf (JR.lexicalField this 'f_hasPathBox) t))))

    
(unless (fboundp 'jm_hasPathBox_0) (defgeneric jm_hasPathBox_0 (this)))
(defmethod jm_hasPathBox_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (and (JR.lexicalField this 'f_hasPathBox) (= (JR.i32 (jm_Angle_0 (JR.lexicalField this 'f_gdObject))) 0))))))

    
(unless (fboundp 'jm_pathContact_1) (defgeneric jm_pathContact_1 (this p1)))
(defmethod jm_pathContact_1 ((this GDGameLayer) _other)
  (declare (ignorable this _other))
  (let ()
    (block jreturn
        (return-from jreturn (and (and (and (>= (+ (coerce (jm_getXP_0 this) 'double-float) (JR.lexicalField this 'f_pathRight)) (JR.i32 (+ (jm_getXP_0 _other) (slot-value _other 'f_pathLeft)))) (>= (JR.i32 (+ (jm_getXP_0 _other) (slot-value _other 'f_pathRight))) (+ (coerce (jm_getXP_0 this) 'double-float) (JR.lexicalField this 'f_pathLeft)))) (>= (+ (coerce (jm_getYP_0 this) 'double-float) (JR.lexicalField this 'f_pathBottom)) (JR.i32 (+ (jm_getYP_0 _other) (slot-value _other 'f_pathTop))))) (>= (JR.i32 (+ (jm_getYP_0 _other) (slot-value _other 'f_pathBottom))) (+ (coerce (jm_getYP_0 this) 'double-float) (JR.lexicalField this 'f_pathTop))))))))

    
(unless (fboundp 'jm_hasPathOrigin_0) (defgeneric jm_hasPathOrigin_0 (this)))
(defmethod jm_hasPathOrigin_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (and (JR.lexicalField this 'f_pathFrame) (or (/= (JR.lexicalField this 'f_pathOriginX) 0.0d0) (/= (JR.lexicalField this 'f_pathOriginY) 0.0d0)))))))

    
(unless (fboundp 'jm_spriteOriginX_0) (defgeneric jm_spriteOriginX_0 (this)))
(defmethod jm_spriteOriginX_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (JR.round (* (JR.lexicalField this 'f_pathOriginX) (abs (slot-value (JR.lexicalField this 'f_gdObject) 'f_scaleX)))))))))

    
(unless (fboundp 'jm_spriteOriginY_0) (defgeneric jm_spriteOriginY_0 (this)))
(defmethod jm_spriteOriginY_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (JR.round (* (JR.lexicalField this 'f_pathOriginY) (abs (slot-value (JR.lexicalField this 'f_gdObject) 'f_scaleY)))))))))

    
(unless (fboundp 'jm_pathContains_2) (defgeneric jm_pathContains_2 (this p1 p2)))
(defmethod jm_pathContains_2 ((this GDGameLayer) _x _y)
  (declare (ignorable this _x _y))
  (let (_sx _sy _dx _dy)
  (declare (ignorable _sx _sy _dx _dy))
    (block jreturn
        (setf _sx (abs (slot-value (JR.lexicalField this 'f_gdObject) 'f_scaleX)))
        (setf _sy (abs (slot-value (JR.lexicalField this 'f_gdObject) 'f_scaleY)))
        (setf _dx (+ (coerce (JR.i32 (- _x (jm_getXP_0 this))) 'double-float) (* (JR.lexicalField this 'f_pathOriginX) _sx)))
        (setf _dy (+ (coerce (JR.i32 (- _y (jm_getYP_0 this))) 'double-float) (* (JR.lexicalField this 'f_pathOriginY) _sy)))
        (return-from jreturn (and (and (and (>= _dx 0.0d0) (< _dx (* (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) _sx))) (>= _dy 0.0d0)) (< _dy (* (slot-value (JR.lexicalField this 'f_gdObject) 'f_height) _sy)))))))

    
(unless (fboundp 'jm_pathFrame_3) (defgeneric jm_pathFrame_3 (this p1 p2 p3)))
(defmethod jm_pathFrame_3 ((this GDGameLayer) _frame _originX _originY)
  (declare (ignorable this _frame _originX _originY))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_hasPathBox) nil)
        (setf (JR.lexicalField this 'f_worldImage) _frame)
        (setf (JR.lexicalField this 'f_pathFrame) t)
        (setf (JR.lexicalField this 'f_pathOriginX) _originX)
        (setf (JR.lexicalField this 'f_pathOriginY) _originY))))

    
(unless (fboundp 'jm_setSliderAngle_1) (defgeneric jm_setSliderAngle_1 (this p1)))
(defmethod jm_setSliderAngle_1 ((this GDGameLayer) _angle)
  (declare (ignorable this _angle))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_sliderAngle) (if (jm_supportsSliderRotation_0 (GDCameraProjection.jm_getInstance_0)) _angle 0)))))

    
(unless (fboundp 'jm_sliderCoordinate_3) (defgeneric jm_sliderCoordinate_3 (this p1 p2 p3)))
(defmethod jm_sliderCoordinate_3 ((this GDGameLayer) _x _y _horizontal)
  (declare (ignorable this _x _y _horizontal))
  (let (_centerX _centerY _angle _dx _dy)
  (declare (ignorable _centerX _centerY _angle _dx _dy))
    (block jreturn
        (if (= (JR.lexicalField this 'f_sliderAngle) 0)
            (progn
            (return-from jreturn (if _horizontal _x _y))))
        (setf _centerX (* (coerce (JR.i32 (+ (jm_getXP_0 this) (jm_getX2_0 this))) 'double-float) 0.5d0))
        (setf _centerY (* (coerce (JR.i32 (+ (jm_getYP_0 this) (jm_getY2_0 this))) 'double-float) 0.5d0))
        (setf _angle (JR.toRadians (JR.lexicalField this 'f_sliderAngle)))
        (setf _dx (- (coerce _x 'double-float) _centerX))
        (setf _dy (- (coerce _y 'double-float) _centerY))
        (return-from jreturn (JR.i32 (JR.round (if _horizontal (+ (+ _centerX (* _dx (cos _angle))) (* _dy (sin _angle))) (+ (- _centerY (* _dx (sin _angle))) (* _dy (cos _angle))))))))))

    
(unless (fboundp 'jm_initSelector_5) (defgeneric jm_initSelector_5 (this p1 p2 p3 p4 p5)))
(defmethod jm_initSelector_5 ((this GDGameLayer) _resource _total _unlocked _showStars _positions)
  (declare (ignorable this _resource _total _unlocked _showStars _positions))
  (let ()
    (block jreturn
        (if (eq (JR.lexicalField this 'f_selector) (GDLevelSelector.jstatic_NONE))
            (progn
            (setf (JR.lexicalField this 'f_selector) (GDLevelSelector.jnew_5 _resource _total _unlocked _showStars _positions)))))))

    
(unless (fboundp 'jm_beginMap_13) (defgeneric jm_beginMap_13 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13)))
(defmethod jm_beginMap_13 ((this GDGameLayer) _follow _round _rotate _padding _range _speed _left _top _areaWidth _areaHeight _shiftX _shiftY _elapsed)
  (declare (ignorable this _follow _round _rotate _padding _range _speed _left _top _areaWidth _areaHeight _shiftX _shiftY _elapsed))
  (let ()
    (block jreturn
        (if (eq (JR.lexicalField this 'f_minimap) (GDMinimap.jstatic_NONE))
            (progn
            (setf (JR.lexicalField this 'f_minimap) (GDMinimap.jnew_0))))
        (jm_begin_14 (JR.lexicalField this 'f_minimap) this _follow _round _rotate _padding _range _speed _left _top _areaWidth _areaHeight _shiftX _shiftY _elapsed))))

    
(unless (fboundp 'jm_configureCharacterSelector_3) (defgeneric jm_configureCharacterSelector_3 (this p1 p2 p3)))
(defmethod jm_configureCharacterSelector_3 ((this GDGameLayer) _labels _bounds _animations)
  (declare (ignorable this _labels _bounds _animations))
  (let ()
    (block jreturn
        (jm_updateSize_2 (JR.lexicalField this 'f_gdObject) (aref _bounds 0) (aref _bounds 1))
        (jm_updateSize_0 this)
        (setf (JR.lexicalField this 'f_characterSelector) (GDCharacterSelector.jnew_3 _labels _bounds _animations)))))

    
(unless (fboundp 'jm_configureWeaponHud_3) (defgeneric jm_configureWeaponHud_3 (this p1 p2 p3)))
(defmethod jm_configureWeaponHud_3 ((this GDGameLayer) _width _height _hotkeys)
  (declare (ignorable this _width _height _hotkeys))
  (let ()
    (block jreturn
        (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) _width)
        (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_height) _height)
        (setf (JR.lexicalField this 'f_weaponHud) (GDWeaponHud.jnew_3 _width _height _hotkeys)))))

    
(unless (fboundp 'jm_configureUpgradePicker_8) (defgeneric jm_configureUpgradePicker_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(defmethod jm_configureUpgradePicker_8 ((this GDGameLayer) _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape)
  (declare (ignorable this _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_upgradePicker) (GDUpgradePicker.jnew_8 _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape)))))

    
(unless (fboundp 'jm_configureCenteredText_2) (defgeneric jm_configureCenteredText_2 (this p1 p2)))
(defmethod jm_configureCenteredText_2 ((this GDGameLayer) _width _height)
  (declare (ignorable this _width _height))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_centeredTextBox) t)
        (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) _width)
        (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_height) _height)
        (jm_updateSize_0 this))))

    
(unless (fboundp 'jm_hitTop_0) (defgeneric jm_hitTop_0 (this)))
(defmethod jm_hitTop_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (jm_getYP_0 this) (if (JR.lexicalField this 'f_centeredTextBox) (JR.idiv (slot-value (JR.lexicalField this 'f_gdObject) 'f_height) 2) 0)))))))

    
(unless (fboundp 'jm_hitBottom_0) (defgeneric jm_hitBottom_0 (this)))
(defmethod jm_hitBottom_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.i32 (- (jm_getY2_0 this) (if (JR.lexicalField this 'f_centeredTextBox) (JR.idiv (slot-value (JR.lexicalField this 'f_gdObject) 'f_height) 2) 0)))))))

    
(unless (fboundp 'jm_configureTextBackdrop_1) (defgeneric jm_configureTextBackdrop_1 (this p1)))
(defmethod jm_configureTextBackdrop_1 ((this GDGameLayer) _resource)
  (declare (ignorable this _resource))
  (let ()
    (block jreturn
        (jm_textBackdrop_2 (GDCameraProjection.jm_getInstance_0) this _resource))))

    
(defun GDGameLayer.jnew_16 (_primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _velocityInterface _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _viewPosition _gdObject _animationBehavior _rotationAdjustment)
  (declare (ignorable _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _velocityInterface _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _viewPosition _gdObject _animationBehavior _rotationAdjustment))
  (let ((this (make-instance 'GDGameLayer)))
    (GDGameLayer.jinit_16 this _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _velocityInterface _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _viewPosition _gdObject _animationBehavior _rotationAdjustment)
    this))

(defun GDGameLayer.jinit_16 (this _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _velocityInterface _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _viewPosition _gdObject _animationBehavior _rotationAdjustment)
  (declare (ignorable this _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _velocityInterface _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _viewPosition _gdObject _animationBehavior _rotationAdjustment))
  (let (_factories _size _spriteProjection _rasterLimit _targetWidth _targetHeight _longestSide _animationName _scaleProperties _index _animation _dimensionalBehavior)
  (declare (ignorable _factories _size _spriteProjection _rasterLimit _targetWidth _targetHeight _longestSide _animationName _scaleProperties _index _animation _dimensionalBehavior))
    (block jreturn
        (progn (JR.superInit "MultiPlayerGameLayer" 5 this _remoteInfo _groupInterface _gdName _layerInfo _viewPosition)
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_frameUtil) (FrameUtil.jm_getInstance_0))
    (setf (slot-value this 'f_scaleFactorFactory) (ScaleFactorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_SCALE_FACTOR) (slot-value (JR.lexicalField this 'f_scaleFactorFactory) 'f_DEFAULT_SCALE_FACTOR))
    (setf (slot-value this 'f_SCALE_FACTOR2) (JR.i32 (* (JR.lexicalField this 'f_SCALE_FACTOR) 2)))
    (setf (slot-value this 'f_quarterWidth) (JR.i32 (- (ash (jm_getHalfWidth_0 this) (- (logand 1 31))) 1)))
    (setf (slot-value this 'f_quarterHeight) (JR.i32 (- (ash (jm_getHalfHeight_0 this) (- (logand 1 31))) 1)))
    
    
    (setf (slot-value this 'f_indexedAnimationInterfaceArrayP) (NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_ARRAY))
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_linkedGDGameLayerList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_tileSurfaces) (GDGameLayer.jstatic_NO_TILE_SURFACES))
    (setf (slot-value this 'f_spriteMask) this)
    
    
    
    (setf (slot-value this 'f_bitmapText) (GDBitmapText.jstatic_EMPTY))
    (setf (slot-value this 'f_rectanglePath) (GDRectanglePath.jstatic_EMPTY))
    (setf (slot-value this 'f_strokeSurface) (GDStrokeSurface.jstatic_EMPTY))
    (setf (slot-value this 'f_abilities) (GDAbilityBar.jstatic_EMPTY))
    
    (setf (slot-value this 'f_viewControl) (GDViewControl.jstatic_EMPTY))
    (setf (slot-value this 'f_field) (GDMarchingField.jstatic_EMPTY))
    (setf (slot-value this 'f_fieldMask) (GDMarchingField.jstatic_EMPTY))
    
    
    (setf (slot-value this 'f_scrollView) (GDScrollView.jstatic_EMPTY))
    (setf (slot-value this 'f_buttonEffect) (GDButtonEffect.jstatic_EMPTY))
    (setf (slot-value this 'f_styledText) (GDRichText.jstatic_NONE))
    (setf (slot-value this 'f_pathOverlay) (GDPathMotion.jstatic_EMPTY))
    (setf (slot-value this 'f_emitters) (GDGameLayer.jstatic_NO_EMITTERS))
    
    
    
    
    (setf (slot-value this 'f_panelMargins) (JR.tagArray "I" (JR.newArray 0 0)))
    
    
    
    (setf (slot-value this 'f_worldImage) (GDGameLayer.jstatic_NO_WORLD_IMAGE))
    (setf (slot-value this 'f_recolorizer) (GDRecolorizer.jstatic_EMPTY))
    (setf (slot-value this 'f_skeleton) (GDSkeletalSprite.jstatic_EMPTY))
    (setf (slot-value this 'f_tiledScene) (GDTiledScene.jstatic_EMPTY))
    (setf (slot-value this 'f_grid) (GDMutableGrid.jstatic_EMPTY))
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_renderView) (GDRenderView.jstatic_EMPTY))
    (setf (slot-value this 'f_lightMap) (GDLightMap.jstatic_NONE))
    (setf (slot-value this 'f_selector) (GDLevelSelector.jstatic_NONE))
    (setf (slot-value this 'f_minimap) (GDMinimap.jstatic_NONE))
    (setf (slot-value this 'f_chatBubble) (GDChatBubble.jstatic_NONE))
    
    (setf (slot-value this 'f_viewZoom) 1.0d0)
    
    
    
    (setf (slot-value this 'f_titleMenu) (GDTitleMenu.jstatic_EMPTY))
    (setf (slot-value this 'f_upgradePicker) (GDUpgradePicker.jstatic_EMPTY))
    (setf (slot-value this 'f_gamepadTester) (GDGamepadTester.jstatic_NONE))
    (setf (slot-value this 'f_weaponHud) (GDWeaponHud.jstatic_EMPTY))
    (setf (slot-value this 'f_characterSelector) (GDCharacterSelector.jstatic_EMPTY))
    (setf (slot-value this 'f_questPanel) (GDQuestUI_Panel.jstatic_EMPTY))
    (setf (slot-value this 'f_gameOverDialog) (GDGameOverDialog.jstatic_EMPTY))
    (setf (slot-value this 'f_dialogueBox) (GDDialogueBox.jstatic_EMPTY))
    (setf (slot-value this 'f_transition) (GDFlashTransition.jstatic_NONE))
    (setf (slot-value this 'f_dialog) (GDSettingsDialog.jstatic_EMPTY))
    (setf (slot-value this 'f_shop) (GDShopDialog.jstatic_EMPTY))
    (setf (slot-value this 'f_floatingLabel) "")
    (setf (slot-value this 'f_sceneLayerVisible) t)
    
    
    (setf (slot-value this 'f_scalableProcessor) (ScalableBaseProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_moveProcessor) (let ((*JR.enclosingInstance* this)) (GDGameLayer_MoveProcessor.jnew_1 this)))
    (setf (slot-value this 'f_processor) (JR.lexicalField this 'f_moveProcessor))
    (setf (slot-value this 'f_velocityBehavior) (DragVelocityBehavior.jstatic_instance))
    
    (setf (slot-value this 'f_textChangeListener) (let ((*JR.enclosingInstance* this)) (GDGameLayer_GDTextChangeListener.jnew_1 this)))
    
    
    
    (setf (slot-value this 'f_timedAnimation) (JR.i32 (- 1)))
    
    
    
    
    
    (setf (slot-value this 'f_textEntryValue) "") nil)
        (setf (JR.lexicalField this 'f_primitiveDrawing) _primitiveDrawing)
        (setf (JR.lexicalField this 'f_gameLayerList) _gameLayerList)
        (setf (JR.lexicalField this 'f_gameLayerDestroyedList) _gameLayerDestroyedList)
        (setf (JR.lexicalField this 'f_behaviorList) _behaviorList)
        (setf (JR.lexicalField this 'f_gdObject) _gdObject)
        (setf (JR.lexicalField this 'f_animationPaused) nil)
        (setf (JR.lexicalField this 'f_projectWidth) nil)
        (setf (JR.lexicalField this 'f_velocityInterface) _velocityInterface)
        (jm_initPositionXYZ_3 this (slot-value (JR.lexicalField this 'f_gdObject) 'f_xP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_yP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_zOrder))
        (jm_initPosition_0 this)
        (setf (JR.lexicalField this 'f_worldImage) (slot-value _gdObject 'f_sharedFrame))
        (setf _factories (if (= (length (JR.lexicalField this 'f_worldImage)) 0) _animationInterfaceFactoryInterfaceArray (GDGameLayer.jstatic_SHARED_FRAME_FACTORY)))
        (setf _size (length _factories))
        (setf _spriteProjection (GDCameraProjection.jm_getInstance_0))
        (setf _rasterLimit (if (AndroidUtil.jm_isAndroid_0) (GDGameLayer.jstatic_MAX_ANDROID_SPRITE_EDGE) (Integer.jstatic_MAX_VALUE)))
        (setf _targetWidth (jm_Width_1 (JR.lexicalField this 'f_gdObject) (NullGraphics.jstatic_NULL_GRAPHICS)))
        (setf _targetHeight (jm_Height_1 (JR.lexicalField this 'f_gdObject) (NullGraphics.jstatic_NULL_GRAPHICS)))
        (setf _longestSide (max _targetWidth _targetHeight))
        (if (and (and (> _longestSide _rasterLimit) (> _targetWidth 0)) (> _targetHeight 0))
            (progn
            (setf (JR.lexicalField this 'f_spriteRasterWidth) (max 1 (JR.i32 (JR.ldiv (JR.i64 (* (JR.i64 _targetWidth) (JR.i64 _rasterLimit))) (JR.i64 _longestSide)))))
            (setf (JR.lexicalField this 'f_spriteRasterHeight) (max 1 (JR.i32 (JR.ldiv (JR.i64 (* (JR.i64 _targetHeight) (JR.i64 _rasterLimit))) (JR.i64 _longestSide))))))
            (progn
            (setf (JR.lexicalField this 'f_spriteRasterWidth) 0)
            (setf (JR.lexicalField this 'f_spriteRasterHeight) 0)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _animationName (jm_getAnimationFromIndex_1 (JR.lexicalField this 'f_gdObject) _index))
            (setf _scaleProperties (ScaleProperties.jnew_0))
            (setf (slot-value _scaleProperties 'f_scaleX) (* (slot-value (JR.lexicalField this 'f_gdObject) 'f_initScaleX) (slot-value (JR.lexicalField this 'f_gdObject) 'f_customScale)))
            (setf (slot-value _scaleProperties 'f_scaleY) (* (slot-value (JR.lexicalField this 'f_gdObject) 'f_initScaleY) (slot-value (JR.lexicalField this 'f_gdObject) 'f_customScale)))
            (setf (slot-value _scaleProperties 'f_scaleWidth) (if (> (JR.lexicalField this 'f_spriteRasterWidth) 0) (JR.lexicalField this 'f_spriteRasterWidth) _targetWidth))
            (setf (slot-value _scaleProperties 'f_scaleHeight) (if (> (JR.lexicalField this 'f_spriteRasterHeight) 0) (JR.lexicalField this 'f_spriteRasterHeight) _targetHeight))
            (if (and (and (= (JR.lexicalField this 'f_spriteRasterWidth) 0) (not (eq _animationName (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))) (>= (JR.indexOf _animationName (GDGameLayer.jstatic_HACK_ANIMATION_NAME)) 0))
                (progn
                (setf (slot-value _scaleProperties 'f_shouldScale) t)))
            (if (not (typep (aref _factories _index) 'CustomTextBoxIndexedAnimationFactory))
                (progn
                (jm_setInitialScale_1 (aref _factories _index) _scaleProperties))))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) (jm_init_2 _animationBehavior (JR.lexicalField this 'f_gdObject) _factories))
        (let* ((jitems (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP)) (jcursor (unless (vectorp jitems) (jm_iterator_0 jitems))) (joffset 0))
        (block jbreak (loop while (if jcursor (jm_hasNext_0 jcursor) (< joffset (length jitems))) do (let ((_animation (if jcursor (jm_next_0 jcursor) (prog1 (aref jitems joffset) (incf joffset)))))
                (block jcontinue
            (jm_prepareSprite_1 _spriteProjection _animation))))))
        (jm_setIndexedAnimationInterfaceArray_1 this (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP))
        (if (and (>= (jm_getSize_0 (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) 0)) 90) _rotationAdjustment)
            (progn
            (setf (JR.lexicalField this 'f_resetAnimationBehavior) (ResetRotationAnimationBehavior.jm_getInstance_0)))
            (progn
            (setf (JR.lexicalField this 'f_resetAnimationBehavior) (ResetAnimationBehavior.jm_getInstance_0))))
        (jm_add_1 _animationBehavior this)
        (setf _dimensionalBehavior nil)
        (if (and (> (length (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP)) 0) (jm_isThreed_0 (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) 0)))
            (progn
            (setf _dimensionalBehavior (GDThreedBehavior.jnew_2 _animationBehavior (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP))))
            (progn
            (setf _dimensionalBehavior (GDTwodBehavior.jnew_1 _animationBehavior))))
        (setf (JR.lexicalField this 'f_dimensionalBehavior) _dimensionalBehavior)
        (setf (JR.lexicalField this 'f_combatBaseBehaviorP) (CombatBaseBehavior.jnew_2 (DamageableBaseBehavior.jm_getInstance_0) (GDDestroyableSimpleBehavior.jnew_1 this)))
        (jm_reset_2 (JR.lexicalField this 'f_dimensionalBehavior) this _gdObject)
        (setf (JR.lexicalField this 'f_rectangleArrayOfArrays) _rectangleArrayOfArrays)))
  this)

    
(unless (fboundp 'jm_hasCollisionMask_0) (defgeneric jm_hasCollisionMask_0 (this)))
(defmethod jm_hasCollisionMask_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (and (and (not (null (JR.lexicalField this 'f_rectangleArrayOfArrays))) (> (length (JR.lexicalField this 'f_rectangleArrayOfArrays)) 0)) (> (length (aref (JR.lexicalField this 'f_rectangleArrayOfArrays) 0)) 0))
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_setGDObject_1) (defgeneric jm_setGDObject_1 (this p1)))
(defmethod jm_setGDObject_1 ((this GDGameLayer) _gdObject)
  (declare (ignorable this _gdObject))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (setf (JR.lexicalField this 'f_assignment) (JR.i32 (+ (JR.lexicalField this 'f_assignment) 1)))
        (setf (JR.lexicalField this 'f_gamepadTester) (GDGamepadTester.jstatic_NONE))
        (setf (JR.lexicalField this 'f_strokeSurface) (GDStrokeSurface.jstatic_EMPTY))
        (if (not (eq (JR.lexicalField this 'f_skeleton) (GDSkeletalSprite.jstatic_EMPTY)))
            (progn
            (setf (JR.lexicalField this 'f_skeleton) (GDSkeletalSprite.jstatic_EMPTY))
            (setf (JR.lexicalField this 'f_worldImage) (GDGameLayer.jstatic_NO_WORLD_IMAGE))))
        (setf (JR.lexicalField this 'f_spriteMask) this)
        (setf (JR.lexicalField this 'f_maskSource) nil)
        (setf _size (length (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_resetFrameTime_1 this (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) _index))
            (jm_setFrame_1 (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) _index) (jm_getFrameForAngle_2 (JR.lexicalField this 'f_frameUtil) (JR.i16 0) 1)))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (slot-value _gdObject 'f_angleP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_angleP))
        (jm_setAnimationArray_1 (jm_getAnimationBehavior_0 (JR.lexicalField this 'f_dimensionalBehavior)) (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP))
        (jm_setIndexedAnimationInterfaceArray_1 this (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP))
        (jm_reset_2 (JR.lexicalField this 'f_dimensionalBehavior) this _gdObject)
        (setf (JR.lexicalField this 'f_gdObject) _gdObject)
        (setf (JR.lexicalField this 'f_animationPaused) nil)
        (setf (JR.lexicalField this 'f_projectWidth) nil)
        (setf (JR.lexicalField this 'f_recolorizer) (GDRecolorizer.jstatic_EMPTY))
        (setf (JR.lexicalField this 'f_mirrored) nil)
        (setf (JR.lexicalField this 'f_emitters) (GDGameLayer.jstatic_NO_EMITTERS))
        (jm_initPositionXYZ_3 this (slot-value (JR.lexicalField this 'f_gdObject) 'f_xP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_yP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_zOrder))
        (jm_initPosition_0 this)
        (jm_setDestroyed_1 this nil))))

    
(unless (fboundp 'jm_set_1) (defgeneric jm_set_1 (this p1)))
(defmethod jm_set_1 ((this GDGameLayer) _gl)
  (declare (ignorable this _gl))
  (let (_size _openGLSurfaceChangedInterface _index)
  (declare (ignorable _size _openGLSurfaceChangedInterface _index))
    (block jreturn
        (setf _size (length (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP)))
        (setf _openGLSurfaceChangedInterface nil)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _openGLSurfaceChangedInterface (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) _index))
            (jm_set_1 _openGLSurfaceChangedInterface _gl))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_getVelocityProperties_0) (defgeneric jm_getVelocityProperties_0 (this)))
(defmethod jm_getVelocityProperties_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_velocityInterface)))))

    
(unless (fboundp 'jm_setRotation_1) (defgeneric jm_setRotation_1 (this p1)))
(defmethod jm_setRotation_1 ((this GDGameLayer) _angleAdjustment)
  (declare (ignorable this _angleAdjustment))
  (let ()
    (block jreturn
        (jm_setRotation_2 (jm_getAnimationBehavior_0 (JR.lexicalField this 'f_dimensionalBehavior)) this _angleAdjustment))))

    
(unless (fboundp 'jm_getInitIndexedAnimationInterfaceArray_0) (defgeneric jm_getInitIndexedAnimationInterfaceArray_0 (this)))
(defmethod jm_getInitIndexedAnimationInterfaceArray_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP)))))

    
(unless (fboundp 'jm_setIndexedAnimationInterfaceArray_1) (defgeneric jm_setIndexedAnimationInterfaceArray_1 (this p1)))
(defmethod jm_setIndexedAnimationInterfaceArray_1 ((this GDGameLayer) _animationInterface)
  (declare (ignorable this _animationInterface))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_indexedAnimationInterfaceArrayP) _animationInterface))))

    
(unless (fboundp 'jm_getIndexedAnimationInterfaceArray_0) (defgeneric jm_getIndexedAnimationInterfaceArray_0 (this)))
(defmethod jm_getIndexedAnimationInterfaceArray_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_indexedAnimationInterfaceArrayP)))))

    
(unless (fboundp 'jm_getIndexedAnimationInterface_0) (defgeneric jm_getIndexedAnimationInterface_0 (this)))
(defmethod jm_getIndexedAnimationInterface_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (aref (JR.lexicalField this 'f_indexedAnimationInterfaceArrayP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation))))))

    
(unless (fboundp 'jm_getCombatBaseBehavior_0) (defgeneric jm_getCombatBaseBehavior_0 (this)))
(defmethod jm_getCombatBaseBehavior_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_combatBaseBehaviorP)))))

    
(unless (fboundp 'jm_damage_2) (defgeneric jm_damage_2 (this p1 p2)))
(defmethod jm_damage_2 ((this GDGameLayer) _damage _damageType)
  (declare (ignorable this _damage _damageType))
  (let ()
    (block jreturn
        (jm_damage_2 (jm_getDamageableBaseBehavior_0 (JR.lexicalField this 'f_combatBaseBehaviorP)) _damage _damageType))))

    
(unless (fboundp 'jm_getDamage_1) (defgeneric jm_getDamage_1 (this p1)))
(defmethod jm_getDamage_1 ((this GDGameLayer) _damageType)
  (declare (ignorable this _damageType))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getDamage_1 (jm_getDamageableBaseBehavior_0 (JR.lexicalField this 'f_combatBaseBehaviorP)) _damageType)))))

    
(unless (fboundp 'jm_isDestroyed_0) (defgeneric jm_isDestroyed_0 (this)))
(defmethod jm_isDestroyed_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_isDestroyed_0 (jm_getDestroyableBaseBehavior_0 (JR.lexicalField this 'f_combatBaseBehaviorP)))))))

    
(unless (fboundp 'jm_setDestroyed_1) (defgeneric jm_setDestroyed_1 (this p1)))
(defmethod jm_setDestroyed_1 ((this GDGameLayer) _destroyed)
  (declare (ignorable this _destroyed))
  (let ()
    (block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_gameLayerList) this)
        (jm_add_1 (JR.lexicalField this 'f_gameLayerDestroyedList) this)
        (jm_setDestroyed_1 (jm_getDestroyableBaseBehavior_0 (JR.lexicalField this 'f_combatBaseBehaviorP)) _destroyed))))

    
(unless (fboundp 'jm_move_0) (defgeneric jm_move_0 (this)))
(defmethod jm_move_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let (_velocityX _velocityY _scaleFactorValue _x _y)
  (declare (ignorable _velocityX _velocityY _scaleFactorValue _x _y))
    (block jreturn
        (setf _velocityX (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface))))
        (setf _velocityY (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface))))
        (setf (JR.lexicalField this 'f_realX) (JR.i64 (+ (JR.lexicalField this 'f_realX) _velocityX)))
        (setf (JR.lexicalField this 'f_realY) (JR.i64 (+ (JR.lexicalField this 'f_realY) _velocityY)))
        (setf _scaleFactorValue (slot-value (JR.lexicalField this 'f_scaleFactorFactory) 'f_DEFAULT_SCALE_VALUE))
        (setf _x (JR.i32 (JR.ldiv (JR.lexicalField this 'f_realX) (JR.i64 _scaleFactorValue))))
        (setf _y (JR.i32 (JR.ldiv (JR.lexicalField this 'f_realY) (JR.i64 _scaleFactorValue))))
        (JR.superCall (quote MultiPlayerGameLayer) (function jm_setPosition_3) this _x _y (JR.lexicalField this 'f_z)))))

    
(unless (fboundp 'jm_isMovingX_0) (defgeneric jm_isMovingX_0 (this)))
(defmethod jm_isMovingX_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.idiv (jm_getScaled_0 (jm_getVelocityXBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface))) (JR.lexicalField this 'f_SCALE_FACTOR))))))

    
(unless (fboundp 'jm_isMovingY_0) (defgeneric jm_isMovingY_0 (this)))
(defmethod jm_isMovingY_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.idiv (jm_getScaled_0 (jm_getVelocityYBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface))) (JR.lexicalField this 'f_SCALE_FACTOR))))))

    
(unless (fboundp 'jm_setPosition_3) (defgeneric jm_setPosition_3 (this p1 p2 p3)))
(defmethod jm_setPosition_3 ((this GDGameLayer) _x _y _z)
  (declare (ignorable this _x _y _z))
  (let (_scaleFactorValue)
  (declare (ignorable _scaleFactorValue))
    (block jreturn
        (JR.superCall (quote MultiPlayerGameLayer) (function jm_setPosition_3) this _x _y _z)
        (setf _scaleFactorValue (slot-value (ScaleFactorFactory.jm_getInstance_0) 'f_DEFAULT_SCALE_VALUE))
        (setf (JR.lexicalField this 'f_realX) (JR.i64 (JR.i32 (* _x _scaleFactorValue))))
        (setf (JR.lexicalField this 'f_realY) (JR.i64 (JR.i32 (* _y _scaleFactorValue)))))))

    
(JR.defmethod jm_AddForceUsingPolarCoordinates_3 ((this GDGameLayer) _angle _length _clearing)
  (JR.overload (list
    (list (lambda ( _angle _length _clearing) 
  (let ()
    (block jreturn
        (jm_AddForceUsingPolarCoordinates_3 this (coerce _angle 'single-float) (coerce _length 'single-float) (coerce _clearing 'single-float))))) (list "D" "D" "D"))
    (list (lambda ( _angle _length _clearing) 
  (let (_adjustedAngle)
  (declare (ignorable _adjustedAngle))
    (block jreturn
        (setf _adjustedAngle (JR.i16 (JR.d2i _angle)))
        (block jbreak (loop while (> (JR.i32 _adjustedAngle) 359) do
                (block jcontinue
            (setf _adjustedAngle (JR.i16 (JR.i32 (- _adjustedAngle 360)))))))
        (block jbreak (loop while (< (JR.i32 _adjustedAngle) 0) do
                (block jcontinue
            (setf _adjustedAngle (JR.i16 (JR.i32 (+ _adjustedAngle 360)))))))
        (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_forceAngle) (JR.i32 _adjustedAngle))
        (jm_setVelocityi_3 (JR.lexicalField this 'f_velocityInterface) (JR.i64 (* (JR.d2l _length) (JR.i64 (JR.lexicalField this 'f_SCALE_FACTOR2)))) (JR.i32 _adjustedAngle) 0)
        (if (= _clearing 1.0f0)
            (progn
            (if (eq (JR.lexicalField this 'f_processor) (JR.lexicalField this 'f_moveProcessor))
                (progn
                (setf (JR.lexicalField this 'f_processor) (let ((*JR.enclosingInstance* this)) (GDGameLayer_MoveAndUpdateProcessor.jnew_1 this)))))))))) (list "F" "F" "F"))) _angle _length _clearing))

    
    
(unless (fboundp 'jm_linearVelocityAngle_0) (defgeneric jm_linearVelocityAngle_0 (this)))
(defmethod jm_linearVelocityAngle_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let (_vx _vy)
  (declare (ignorable _vx _vy))
    (block jreturn
        (setf _vx (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 this))))
        (setf _vy (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 this))))
        (return-from jreturn (JR.i32 (JR.round (JR.toDegrees (atan _vy _vx))))))))

    
(unless (fboundp 'jm_StopForce_0) (defgeneric jm_StopForce_0 (this)))
(defmethod jm_StopForce_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setVelocityi_3 (JR.lexicalField this 'f_velocityInterface) 0 0 0))))

    
(JR.defmethod jm_AddForce_2 ((this GDGameLayer) _x _y)
  (JR.overload (list
    (list (lambda ( _x _y) 
  (let ()
    (block jreturn
        (jm_AddForce_2 this (JR.i32 (JR.round _x)) (JR.i32 (JR.round _y)))))) (list "D" "D"))
    (list (lambda ( _x _y) 
  (let ()
    (block jreturn
        (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface)) (JR.i32 (* _x (JR.lexicalField this 'f_SCALE_FACTOR2))))
        (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 (JR.lexicalField this 'f_velocityInterface)) (JR.i32 (* _y (JR.lexicalField this 'f_SCALE_FACTOR2))))))) (list "I" "I"))) _x _y))

    
    
(unless (fboundp 'jm_rememberPlacement_0) (defgeneric jm_rememberPlacement_0 (this)))
(defmethod jm_rememberPlacement_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_placementX) (slot-value (JR.lexicalField this 'f_gdObject) 'f_xP))
        (setf (JR.lexicalField this 'f_placementY) (slot-value (JR.lexicalField this 'f_gdObject) 'f_yP))
        (setf (JR.lexicalField this 'f_hasPlacement) t))))

    
(unless (fboundp 'jm_restorePlacement_0) (defgeneric jm_restorePlacement_0 (this)))
(defmethod jm_restorePlacement_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (not (eq (JR.lexicalField this 'f_titleMenu) (GDTitleMenu.jstatic_EMPTY)))
            (progn
            (jm_reset_1 (JR.lexicalField this 'f_titleMenu) this)))
        (if (not (eq (JR.lexicalField this 'f_upgradePicker) (GDUpgradePicker.jstatic_EMPTY)))
            (progn
            (jm_reset_0 (JR.lexicalField this 'f_upgradePicker))))
        (if (not (eq (JR.lexicalField this 'f_characterSelector) (GDCharacterSelector.jstatic_EMPTY)))
            (progn
            (jm_reset_0 (JR.lexicalField this 'f_characterSelector))))
        (if (not (eq (JR.lexicalField this 'f_gameOverDialog) (GDGameOverDialog.jstatic_EMPTY)))
            (progn
            (jm_reset_0 (JR.lexicalField this 'f_gameOverDialog))))
        (if (not (eq (JR.lexicalField this 'f_dialogueBox) (GDDialogueBox.jstatic_EMPTY)))
            (progn
            (jm_reset_0 (JR.lexicalField this 'f_dialogueBox))))
        (setf (JR.lexicalField this 'f_transition) (GDFlashTransition.jstatic_NONE))
        (setf (JR.lexicalField this 'f_textEntryActive) nil)
        (setf (JR.lexicalField this 'f_textEntryValue) "")
        (if (not (eq (JR.lexicalField this 'f_dialog) (GDSettingsDialog.jstatic_EMPTY)))
            (progn
            (jm_reset_1 (JR.lexicalField this 'f_dialog) this)))
        (if (not (eq (JR.lexicalField this 'f_shop) (GDShopDialog.jstatic_EMPTY)))
            (progn
            (jm_reset_1 (JR.lexicalField this 'f_shop) this)))
        (setf (JR.lexicalField this 'f_floatingLabel) "")
        (if (JR.lexicalField this 'f_hasPlacement)
            (progn
            (jm_setX_1 (JR.lexicalField this 'f_gdObject) (JR.lexicalField this 'f_placementX))
            (jm_setY_1 (JR.lexicalField this 'f_gdObject) (JR.lexicalField this 'f_placementY))
            (jm_updatePosition_0 this))))))

    
(unless (fboundp 'jm_updatePosition_0) (defgeneric jm_updatePosition_0 (this)))
(defmethod jm_updatePosition_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setPosition_3 this (slot-value (JR.lexicalField this 'f_gdObject) 'f_xP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_yP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_zOrder)))))

    
(unless (fboundp 'jm_updateSize_0) (defgeneric jm_updateSize_0 (this)))
(defmethod jm_updateSize_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setWidth_1 this (slot-value (JR.lexicalField this 'f_gdObject) 'f_width))
        (jm_setHeight_1 this (slot-value (JR.lexicalField this 'f_gdObject) 'f_height)))))

    
(unless (fboundp 'jm_process_1) (defgeneric jm_process_1 (this p1)))
(defmethod jm_process_1 ((this GDGameLayer) _timeDelta)
  (declare (ignorable this _timeDelta))
  (let ()
    (block jreturn
        (jm_processt_1 (JR.lexicalField this 'f_processor) _timeDelta))))

    
(unless (fboundp 'jm_updateGDObject_1) (defgeneric jm_updateGDObject_1 (this p1)))
(defmethod jm_updateGDObject_1 ((this GDGameLayer) _timeDelta)
  (declare (ignorable this _timeDelta))
  (let (_opacity _size _index)
  (declare (ignorable _opacity _size _index))
    (block jreturn
        (jm_setX_1 (JR.lexicalField this 'f_gdObject) (JR.lexicalField this 'f_x))
        (jm_setY_1 (JR.lexicalField this 'f_gdObject) (JR.lexicalField this 'f_y))
        (jm_updateRotation_1 this _timeDelta)
        (setf _opacity (JR.i32 (slot-value (JR.lexicalField this 'f_gdObject) 'f_opacity)))
        (if (< _opacity 0)
            (progn
            (setf _opacity 0)))
        (setf _size (length (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_setAlpha_1 (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) _index) _opacity)
            (jm_process_2 (JR.lexicalField this 'f_scalableProcessor) this (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) _index))
            (if (not (eq (slot-value (JR.lexicalField this 'f_gdObject) 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_NULL_COLOR)))
                (progn
                (jm_changeBasicColor_1 (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) _index) (slot-value (JR.lexicalField this 'f_gdObject) 'f_basicColor)))))
                (setf _index (JR.i32 (+ _index 1)))))))))

    
(unless (fboundp 'jm_hasAnimationEnded_0) (defgeneric jm_hasAnimationEnded_0 (this)))
(defmethod jm_hasAnimationEnded_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let (_current)
  (declare (ignorable _current))
    (block jreturn
        (setf _current (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation)))
        (return-from jreturn (GDIndividualAnimationBehavior.jm_hasAnimationEnded_1 _current)))))

    
(unless (fboundp 'jm_resetFrameTime_1) (defgeneric jm_resetFrameTime_1 (this p1)))
(defmethod jm_resetFrameTime_1 ((this GDGameLayer) _animation)
  (declare (ignorable this _animation))
  (let (_behavior)
  (declare (ignorable _behavior))
    (block jreturn
        (if (typep (jm_getAnimationBehavior_0 _animation) 'IndexedAnimationBehavior)
            (progn
            (setf _behavior (jm_getAnimationBehavior_0 _animation))
            (setf (slot-value _behavior 'f_elapsedTime) 0))))))

    
(unless (fboundp 'jm_pauseAnimation_0) (defgeneric jm_pauseAnimation_0 (this)))
(defmethod jm_pauseAnimation_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_pausedFrame) (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 this)))
        (setf (JR.lexicalField this 'f_animationPaused) t))))

    
(unless (fboundp 'jm_changeFrame_1) (defgeneric jm_changeFrame_1 (this p1)))
(defmethod jm_changeFrame_1 ((this GDGameLayer) _frame)
  (declare (ignorable this _frame))
  (let ()
    (block jreturn
        (jm_setFrame_1 (jm_getIndexedAnimationInterface_0 this) _frame)
        (setf (JR.lexicalField this 'f_pausedFrame) _frame))))

    
(unless (fboundp 'jm_advanceSingleFrame_2) (defgeneric jm_advanceSingleFrame_2 (this p1 p2)))
(defmethod jm_advanceSingleFrame_2 ((this GDGameLayer) _delta _duration)
  (declare (ignorable this _delta _duration))
  (let ()
    (block jreturn
        (if (/= (JR.lexicalField this 'f_timedAnimation) (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation))
            (progn
            (setf (JR.lexicalField this 'f_timedAnimation) (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation))
            (setf (JR.lexicalField this 'f_singleFrameElapsed) 0)))
        (setf (JR.lexicalField this 'f_singleFrameDuration) _duration)
        (if (and (and (not (JR.lexicalField this 'f_animationPaused)) (>= _duration 0)) (< (JR.lexicalField this 'f_singleFrameElapsed) (JR.i64 _duration)))
            (progn
            (setf (JR.lexicalField this 'f_singleFrameElapsed) (JR.i64 (+ (JR.lexicalField this 'f_singleFrameElapsed) (JR.round (JR.i64 (* _delta (abs (coerce (slot-value (JR.lexicalField this 'f_gdObject) 'f_timeScale) 'double-float)))))))))))))

    
(unless (fboundp 'jm_singleFrameEnded_0) (defgeneric jm_singleFrameEnded_0 (this)))
(defmethod jm_singleFrameEnded_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (if (/= (JR.lexicalField this 'f_timedAnimation) (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation))
            (progn
            (return-from jreturn nil)))
        (return-from jreturn (and (>= (JR.lexicalField this 'f_singleFrameDuration) 0) (>= (JR.lexicalField this 'f_singleFrameElapsed) (JR.i64 (JR.lexicalField this 'f_singleFrameDuration))))))))

    
(unless (fboundp 'jm_resetAnimation_0) (defgeneric jm_resetAnimation_0 (this)))
(defmethod jm_resetAnimation_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (setf (JR.lexicalField this 'f_pausedFrame) 0)
        (setf (JR.lexicalField this 'f_timedAnimation) (JR.i32 (- 1)))
        (jm_resetFrameTime_1 this (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation)))
        (jm_resetAnimation_2 (JR.lexicalField this 'f_resetAnimationBehavior) (JR.lexicalField this 'f_indexedAnimationInterfaceArrayP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation)))))

    
(unless (fboundp 'jm_animate_1) (defgeneric jm_animate_1 (this p1)))
(defmethod jm_animate_1 ((this GDGameLayer) _timeDelta)
  (declare (ignorable this _timeDelta))
  (let (_current _clip)
  (declare (ignorable _current _clip))
    (block jreturn
        (jm_reduce_3 (JR.lexicalField this 'f_velocityBehavior) (JR.lexicalField this 'f_velocityInterface) 30 100)
        (if (not (eq (slot-value (JR.lexicalField this 'f_gdObject) 'f_video) (GDVideoTimeline.jstatic_EMPTY)))
            (progn
            (setf _clip (slot-value (JR.lexicalField this 'f_gdObject) 'f_video))
            (jm_advance_1 _clip _timeDelta)
            (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation) (jm_strip_0 _clip))
            (jm_changeFrame_1 this (jm_offset_0 _clip)))
            (if (JR.lexicalField this 'f_animationPaused)
            (progn
            (setf _current (jm_getIndexedAnimationInterface_0 this))
            (if (and (and (/= (jm_getFrame_0 _current) (JR.lexicalField this 'f_pausedFrame)) (>= (JR.lexicalField this 'f_pausedFrame) 0)) (< (JR.lexicalField this 'f_pausedFrame) (jm_getSize_0 _current)))
                (progn
                (jm_setFrame_1 _current (JR.lexicalField this 'f_pausedFrame)))))
            (progn
            (jm_animate_3 (jm_getAnimationBehavior_0 (JR.lexicalField this 'f_dimensionalBehavior)) (JR.lexicalField this 'f_gdObject) (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) _timeDelta))))
        (jm_nextFrame_0 (JR.lexicalField this 'f_primitiveDrawing)))))

    
(unless (fboundp 'jm_updateRotation_1) (defgeneric jm_updateRotation_1 (this p1)))
(defmethod jm_updateRotation_1 ((this GDGameLayer) _timeDelta)
  (declare (ignorable this _timeDelta))
  (let ()
    (block jreturn
        (jm_updateRotation_2 (JR.lexicalField this 'f_dimensionalBehavior) this _timeDelta))))

    
(unless (fboundp 'jm_setScaleWidth_1) (defgeneric jm_setScaleWidth_1 (this p1)))
(defmethod jm_setScaleWidth_1 ((this GDGameLayer) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (setf (slot-value (JR.lexicalField this 'f_gdObject) 'f_scaleX) _value)
        (setf (JR.lexicalField this 'f_projectWidth) (and (jm_supportsWidthScale_0 (GDCameraProjection.jm_getInstance_0)) (eq (JR.lexicalField this 'f_scalableProcessor) (ScalableBaseProcessor.jm_getInstance_0))))
        (if (not (JR.lexicalField this 'f_projectWidth))
            (progn
            (jm_setScalable_0 this)
            (jm_updateGDObject_1 this 0)))
        (jm_updateSize_0 this))))

    
(unless (fboundp 'jm_setScalable_0) (defgeneric jm_setScalable_0 (this)))
(defmethod jm_setScalable_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (setf (JR.lexicalField this 'f_projectWidth) nil)
        (if (eq (JR.lexicalField this 'f_scalableProcessor) (ScalableBaseProcessor.jm_getInstance_0))
            (progn
            (setf _size (length (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (jm_setMaxScale_2 (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) _index) 5.0f0 5.0f0))
                    (setf _index (JR.i32 (+ _index 1))))))))
        (setf (JR.lexicalField this 'f_scalableProcessor) (ScalableProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_isDestination_1) (defgeneric jm_isDestination_1 (this p1)))
(defmethod jm_isDestination_1 ((this GDGameLayer) _gdGameLayer)
  (declare (ignorable this _gdGameLayer))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_AnimationFrameCount_0) (defgeneric jm_AnimationFrameCount_0 (this)))
(defmethod jm_AnimationFrameCount_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (jm_getSize_0 (jm_getIndexedAnimationInterface_0 this))))))

    
(unless (fboundp 'jm_paint_1) (defgeneric jm_paint_1 (this p1)))
(defmethod jm_paint_1 ((this GDGameLayer) _graphics)
  (declare (ignorable this _graphics))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paint_1 (call-next-method)))
  (let ()
    (block jreturn
        (jm_paintView_4 this _graphics (JR.lexicalField this 'f_viewOriginX) (JR.lexicalField this 'f_viewOriginY) nil))))

    
(unless (fboundp 'jm_paintView_4) (defgeneric jm_paintView_4 (this p1 p2 p3 p4)))
(defmethod jm_paintView_4 ((this GDGameLayer) _graphics _originX _originY _captured)
  (declare (ignorable this _graphics _originX _originY _captured))
  (let (_source _mask _width _height _x _y _clipX _clipY _clipWidth _clipHeight _projection _saved)
  (declare (ignorable _source _mask _width _height _x _y _clipX _clipY _clipWidth _clipHeight _projection _saved))
    (block jreturn
        (if (JR.lexicalField this 'f_maskSource)
            (progn
            (return-from jreturn)))
        (setf _source (JR.lexicalField this 'f_spriteMask))
        (if (or (or (eq _source this) (not (slot-value _source 'f_maskSource))) (not (eq (slot-value _source 'f_assignment) (JR.lexicalField this 'f_maskAssignment))))
            (progn
            (jm_paintContents_4 this _graphics _originX _originY _captured)
            (return-from jreturn)))
        (setf _mask (slot-value _source 'f_gdObject))
        (setf _width (JR.round (JR.i32 (* (slot-value _mask 'f_width) (abs (slot-value _mask 'f_scaleX))))))
        (setf _height (JR.round (JR.i32 (* (slot-value _mask 'f_height) (abs (slot-value _mask 'f_scaleY))))))
        (if (or (<= _width 0) (<= _height 0))
            (progn
            (return-from jreturn)))
        (setf _x (JR.i32 (- (JR.i32 (- (jm_getXP_0 _source) (if _captured _originX (slot-value _source 'f_viewOriginX)))) (JR.i32 (JR.round (* (coerce _width 'double-float) (slot-value _mask 'f_maskAnchorX)))))))
        (setf _y (JR.i32 (- (JR.i32 (- (jm_getYP_0 _source) (if _captured _originY (slot-value _source 'f_viewOriginY)))) (JR.i32 (JR.round (* (coerce _height 'double-float) (slot-value _mask 'f_maskAnchorY)))))))
        (setf _clipX (jm_getClipX_0 _graphics))
        (setf _clipY (jm_getClipY_0 _graphics))
        (setf _clipWidth (jm_getClipWidth_0 _graphics))
        (setf _clipHeight (jm_getClipHeight_0 _graphics))
        (setf _projection (GDCameraProjection.jm_getInstance_0))
        (setf _saved (jm_clipViewport_5 _projection _graphics _x _y _width _height))
        (unwind-protect (progn
            (jm_paintContents_4 this _graphics _originX _originY _captured))
            (progn
            (jm_restoreViewport_6 _projection _graphics _saved _clipX _clipY _clipWidth _clipHeight))))))

    
(unless (fboundp 'jm_paintContents_4) (defgeneric jm_paintContents_4 (this p1 p2 p3 p4)))
(defmethod jm_paintContents_4 ((this GDGameLayer) _graphics _originX _originY _captured)
  (declare (ignorable this _graphics _originX _originY _captured))
  (let (_viewPosition _x _y _zoom _projection _widthScale _spriteGraphics _palette _fade _previousAlpha _width _height _left _top _clipWidth _clipHeight _saved _transformed _text _textX _textY _image _rgb _opacity _sx _sy)
  (declare (ignorable _viewPosition _x _y _zoom _projection _widthScale _spriteGraphics _palette _fade _previousAlpha _width _height _left _top _clipWidth _clipHeight _saved _transformed _text _textX _textY _image _rgb _opacity _sx _sy))
    (block jreturn
        (if (not (JR.lexicalField this 'f_sceneLayerVisible))
            (progn
            (return-from jreturn)))
        (if (/= (length (JR.lexicalField this 'f_transition)) 0)
            (progn
            (jm_paint_1 (aref (JR.lexicalField this 'f_transition) 0) _graphics)
            (return-from jreturn)))
        (if (not (eq (JR.lexicalField this 'f_lightMap) (GDLightMap.jstatic_NONE)))
            (progn
            (jm_paint_1 (JR.lexicalField this 'f_lightMap) _graphics)
            (return-from jreturn)))
        (if (not (eq (JR.lexicalField this 'f_chatBubble) (GDChatBubble.jstatic_NONE)))
            (progn
            (jm_paint_2 (JR.lexicalField this 'f_chatBubble) _graphics this)
            (return-from jreturn)))
        (handler-case (progn
            (JR.superCall (quote MultiPlayerGameLayer) (function jm_paintFirst_1) this _graphics)
            (setf _viewPosition (jm_getViewPosition_0 this))
            (setf _x (JR.i32 (- (jm_getX_0 _viewPosition) _originX)))
            (setf _y (JR.i32 (- (jm_getY_0 _viewPosition) _originY)))
            (if (not (eq (JR.lexicalField this 'f_strokeSurface) (GDStrokeSurface.jstatic_EMPTY)))
                (progn
                (jm_paint_3 (JR.lexicalField this 'f_strokeSurface) _graphics _x _y)
                (return-from jreturn)))
            (if (and (and (not _captured) (not (eq (JR.lexicalField this 'f_renderView) (GDRenderView.jstatic_EMPTY)))) (jm_paint_5 (JR.lexicalField this 'f_renderView) _graphics _x _y (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) (slot-value (JR.lexicalField this 'f_gdObject) 'f_height)))
                (progn
                (return-from jreturn)))
            (setf _zoom (if _captured 1.0d0 (JR.lexicalField this 'f_viewZoom)))
            (setf _projection (GDCameraProjection.jm_getInstance_0))
            (setf _widthScale (if (JR.lexicalField this 'f_projectWidth) (abs (slot-value (JR.lexicalField this 'f_gdObject) 'f_scaleX)) 1.0f0))
            (if (= _widthScale 0.0f0)
                (progn
                (return-from jreturn)))
            (setf _spriteGraphics (if (= _widthScale 1.0f0) _graphics (jm_scaleWidth_3 _projection _graphics _widthScale _x)))
            (if (JR.lexicalField this 'f_mirrored)
                (progn
                (jm_reflect_4 _projection _graphics _zoom _y (slot-value (JR.lexicalField this 'f_gdObject) 'f_height)))
                (if (/= _zoom 1.0d0)
                (progn
                (jm_transform_2 _projection _graphics _zoom))))
            (if (/= (JR.lexicalField this 'f_sliderAngle) 0)
                (progn
                (jm_rotateSlider_5 _projection _graphics _zoom (JR.lexicalField this 'f_sliderAngle) (JR.i32 (+ _x (JR.idiv (JR.i32 (- (jm_getX2_0 this) (jm_getXP_0 this))) 2))) (JR.i32 (+ _y (JR.idiv (JR.i32 (- (jm_getY2_0 this) (jm_getYP_0 this))) 2))))))
            (setf _palette (JR.lexicalField this 'f_recolorizer))
            (setf _fade (and (< (slot-value (JR.lexicalField this 'f_gdObject) 'f_opacity) 255) (if (eq _palette (GDRecolorizer.jstatic_EMPTY)) (= (length (JR.lexicalField this 'f_worldImage)) 0) (or (JR.lexicalField this 'f_tiledImage) (> (length (JR.lexicalField this 'f_panelMargins)) 0)))))
            (setf _previousAlpha (if _fade (jm_beginOpacity_2 _projection _graphics (max 0f0 (/ (slot-value (JR.lexicalField this 'f_gdObject) 'f_opacity) 255f0))) 1f0))
            (unwind-protect (progn
                (if (not (eq (JR.lexicalField this 'f_field) (GDMarchingField.jstatic_EMPTY)))
                    (progn
                    (jm_paintFill_1 (JR.lexicalField this 'f_field) _graphics)))
                (if (and (not (eq (JR.lexicalField this 'f_fieldMask) (GDMarchingField.jstatic_EMPTY))) (> (length (JR.lexicalField this 'f_worldImage)) 0))
                    (progn
                    (jm_paint_4 (JR.lexicalField this 'f_fieldMask) _spriteGraphics (aref (JR.lexicalField this 'f_worldImage) 0) _x _y)
                    (return-from jreturn)))
                (if (/= (length (JR.lexicalField this 'f_emitters)) 0)
                    (progn
                    (jm_paint_3 (aref (JR.lexicalField this 'f_emitters) 0) _graphics _x _y)
                    (return-from jreturn)))
                (if (not (eq (JR.lexicalField this 'f_pathOverlay) (GDPathMotion.jstatic_EMPTY)))
                    (progn
                    (jm_paint_4 (JR.lexicalField this 'f_pathOverlay) this _graphics _x _y)))
                (if (not (eq (JR.lexicalField this 'f_viewControl) (GDViewControl.jstatic_EMPTY)))
                    (progn
                    (jm_paint_3 (JR.lexicalField this 'f_viewControl) _graphics _x _y)
                    (return-from jreturn)))
                (if (not (eq (JR.lexicalField this 'f_dialogueBox) (GDDialogueBox.jstatic_EMPTY)))
                    (progn
                    (jm_paint_5 (JR.lexicalField this 'f_dialogueBox) _graphics _x _y (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) (slot-value (JR.lexicalField this 'f_gdObject) 'f_height))
                    (return-from jreturn)))
                (if (not (eq (JR.lexicalField this 'f_gameOverDialog) (GDGameOverDialog.jstatic_EMPTY)))
                    (progn
                    (jm_paint_5 (JR.lexicalField this 'f_gameOverDialog) _graphics _x _y (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) (slot-value (JR.lexicalField this 'f_gdObject) 'f_height))
                    (return-from jreturn)))
                (if (not (eq (JR.lexicalField this 'f_questPanel) (GDQuestUI_Panel.jstatic_EMPTY)))
                    (progn
                    (jm_paint_3 (JR.lexicalField this 'f_questPanel) _graphics _x _y)
                    (return-from jreturn)))
                (if (not (eq (JR.lexicalField this 'f_characterSelector) (GDCharacterSelector.jstatic_EMPTY)))
                    (progn
                    (jm_paint_3 (JR.lexicalField this 'f_characterSelector) _graphics _x _y)
                    (return-from jreturn)))
                (if (not (eq (JR.lexicalField this 'f_weaponHud) (GDWeaponHud.jstatic_EMPTY)))
                    (progn
                    (jm_paint_4 (JR.lexicalField this 'f_weaponHud) _graphics _x _y (JR.currentTimeMillis))
                    (return-from jreturn)))
                (if (> (length (JR.lexicalField this 'f_gamepadTester)) 0)
                    (progn
                    (jm_paint_4 (aref (JR.lexicalField this 'f_gamepadTester) 0) _graphics this _x _y)
                    (return-from jreturn)))
                (if (not (eq (JR.lexicalField this 'f_upgradePicker) (GDUpgradePicker.jstatic_EMPTY)))
                    (progn
                    (jm_paint_5 (JR.lexicalField this 'f_upgradePicker) _graphics _x _y (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) (slot-value (JR.lexicalField this 'f_gdObject) 'f_height))
                    (return-from jreturn)))
                (if (not (eq (JR.lexicalField this 'f_abilities) (GDAbilityBar.jstatic_EMPTY)))
                    (progn
                    (jm_paint_3 (JR.lexicalField this 'f_abilities) _graphics _x _y)
                    (return-from jreturn)))
                (if (and (not (eq (JR.lexicalField this 'f_buttonEffect) (GDButtonEffect.jstatic_EMPTY))) (jm_paint_3 (JR.lexicalField this 'f_buttonEffect) _graphics _x _y))
                    (progn
                    (return-from jreturn)))
                (if (not (eq (JR.lexicalField this 'f_scrollView) (GDScrollView.jstatic_EMPTY)))
                    (progn
                    (jm_paint_3 (JR.lexicalField this 'f_scrollView) _graphics _x _y)
                    (return-from jreturn)))
                (if (and (not (eq (JR.lexicalField this 'f_styledText) (GDRichText.jstatic_NONE))) (jm_paint_4 (JR.lexicalField this 'f_styledText) _graphics this _x _y))
                    (progn
                    (jm_paintXY_3 (JR.lexicalField this 'f_primitiveDrawing) _graphics _x _y))
                    (if (or (> (length (JR.lexicalField this 'f_worldImage)) 0) (not (eq _palette (GDRecolorizer.jstatic_EMPTY))))
                    (progn
                    (setf _image (if (eq _palette (GDRecolorizer.jstatic_EMPTY)) (aref (JR.lexicalField this 'f_worldImage) 0) (jm_frame_2 _palette (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation) (jm_getFrame_0 (jm_getIndexedAnimationInterface_0 this)))))
                    (if (JR.lexicalField this 'f_pathFrame)
                        (progn
                        (setf _sx (abs (slot-value (JR.lexicalField this 'f_gdObject) 'f_scaleX)))
                        (setf _sy (abs (slot-value (JR.lexicalField this 'f_gdObject) 'f_scaleY)))
                        (jm_draw_6 _image _graphics (JR.i32 (- _x (JR.i32 (JR.round (* (JR.lexicalField this 'f_pathOriginX) (coerce _sx 'double-float)))))) (JR.i32 (- _y (JR.i32 (JR.round (* (JR.lexicalField this 'f_pathOriginY) (coerce _sy 'double-float)))))) (jm_Angle_0 (JR.lexicalField this 'f_gdObject)) (JR.round (* (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) _sx)) (JR.round (* (slot-value (JR.lexicalField this 'f_gdObject) 'f_height) _sy))))
                        (if (> (length (JR.lexicalField this 'f_panelMargins)) 0)
                        (progn
                        (jm_panel_7 _image _graphics _x _y (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) (slot-value (JR.lexicalField this 'f_gdObject) 'f_height) (JR.lexicalField this 'f_panelMargins) (JR.lexicalField this 'f_panelTiled)))
                        (if (JR.lexicalField this 'f_tiledImage)
                        (progn
                        (jm_tile_8 _image _graphics _x _y (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) (slot-value (JR.lexicalField this 'f_gdObject) 'f_height) (JR.i32 (ffloor (JR.lexicalField this 'f_textureOffsetX))) (JR.i32 (ffloor (JR.lexicalField this 'f_textureOffsetY))) (JR.i32 (slot-value (JR.lexicalField this 'f_gdObject) 'f_opacity))))
                        (progn
                        (setf _rgb (if (eq (slot-value (JR.lexicalField this 'f_gdObject) 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_NULL_COLOR)) #xffffff (logand (jm_intValue_0 (slot-value (JR.lexicalField this 'f_gdObject) 'f_basicColor)) #xffffff)))
                        (setf _opacity (max 0 (min 255 (JR.i32 (slot-value (JR.lexicalField this 'f_gdObject) 'f_opacity)))))
                        (if (and (and (and (and (and (and (and (eq (JR.lexicalField this 'f_worldImage) (slot-value (JR.lexicalField this 'f_gdObject) 'f_sharedFrame)) (> (length (JR.lexicalField this 'f_worldImage)) 0)) (eq _palette (GDRecolorizer.jstatic_EMPTY))) (= _rgb #xffffff)) (= _opacity 255)) (= (JR.i32 (jm_Angle_0 (JR.lexicalField this 'f_gdObject))) 0)) (eq (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) (jm_getWidth_0 (jm_getSource_0 _image)))) (eq (slot-value (JR.lexicalField this 'f_gdObject) 'f_height) (jm_getHeight_0 (jm_getSource_0 _image))))
                            (progn
                            (jm_drawImage_4 _graphics (jm_getSource_0 _image) _x _y (logior (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP))))
                            (progn
                            (jm_draw_7 _image _graphics (JR.i32 (- _x (jm_offsetX_1 (JR.lexicalField this 'f_skeleton) (slot-value (JR.lexicalField this 'f_gdObject) 'f_width)))) (JR.i32 (- _y (jm_offsetY_1 (JR.lexicalField this 'f_skeleton) (slot-value (JR.lexicalField this 'f_gdObject) 'f_height)))) (jm_Angle_0 (JR.lexicalField this 'f_gdObject)) (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) (slot-value (JR.lexicalField this 'f_gdObject) 'f_height) (logior (JR.i32 (ash _opacity (logand 24 31))) _rgb)))))))))
                    (if (eq (JR.lexicalField this 'f_bitmapText) (GDBitmapText.jstatic_EMPTY))
                    (progn
                    (if (JR.lexicalField this 'f_centeredTextBox)
                        (progn
                        (setf _text (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) 0))
                        (setf _textX (JR.i32 (+ _x (JR.idiv (JR.i32 (- (slot-value (JR.lexicalField this 'f_gdObject) 'f_width) (jm_getWidth_0 _text))) 2))))
                        (setf _textY (JR.i32 (- _y (JR.idiv (jm_getFontHeight_0 _text) 2))))
                        (jm_paintXY_3 (aref (JR.lexicalField this 'f_indexedAnimationInterfaceArrayP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation)) _spriteGraphics _textX _textY))
                        (if (> (JR.lexicalField this 'f_spriteRasterWidth) 0)
                        (progn
                        (setf _width (slot-value (JR.lexicalField this 'f_gdObject) 'f_width))
                        (setf _height (slot-value (JR.lexicalField this 'f_gdObject) 'f_height))
                        (setf _left (jm_getClipX_0 _spriteGraphics))
                        (setf _top (jm_getClipY_0 _spriteGraphics))
                        (setf _clipWidth (jm_getClipWidth_0 _spriteGraphics))
                        (setf _clipHeight (jm_getClipHeight_0 _spriteGraphics))
                        (setf _saved (jm_clipViewport_5 _projection _spriteGraphics _x _y _width _height))
                        (unwind-protect (progn
                            (setf _transformed (jm_viewport_5 _projection _spriteGraphics _x _y (/ (coerce _width 'single-float) (coerce (JR.lexicalField this 'f_spriteRasterWidth) 'single-float)) (/ (coerce _height 'single-float) (coerce (JR.lexicalField this 'f_spriteRasterHeight) 'single-float))))
                            (jm_paintXY_3 (aref (JR.lexicalField this 'f_indexedAnimationInterfaceArrayP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation)) _spriteGraphics (if _transformed 0 _x) (if _transformed 0 _y)))
                            (progn
                            (jm_restoreViewport_6 _projection _spriteGraphics _saved _left _top _clipWidth _clipHeight))))
                        (progn
                        (jm_paintXY_3 (aref (JR.lexicalField this 'f_indexedAnimationInterfaceArrayP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation)) _spriteGraphics _x _y))))
                    (jm_paintXY_3 (JR.lexicalField this 'f_primitiveDrawing) _graphics _x _y))
                    (if (> (slot-value (JR.lexicalField this 'f_gdObject) 'f_opacity) 0)
                    (progn
                    (jm_paint_3 (JR.lexicalField this 'f_bitmapText) _graphics _x _y)))))))
                (progn
                (if _fade
                    (progn
                    (jm_endOpacity_2 _projection _graphics _previousAlpha)))
                (if (or (or (/= (JR.lexicalField this 'f_sliderAngle) 0) (JR.lexicalField this 'f_mirrored)) (/= _zoom 1.0d0))
                    (progn
                    (jm_transform_2 _projection _graphics 1.0d0)))))
            (if (not (eq (JR.lexicalField this 'f_titleMenu) (GDTitleMenu.jstatic_EMPTY)))
                (progn
                (jm_paint_3 (JR.lexicalField this 'f_titleMenu) _graphics _x _y)))
            (if (not (eq (JR.lexicalField this 'f_dialog) (GDSettingsDialog.jstatic_EMPTY)))
                (progn
                (jm_paint_3 (JR.lexicalField this 'f_dialog) _graphics _x _y)))
            (if (not (eq (JR.lexicalField this 'f_shop) (GDShopDialog.jstatic_EMPTY)))
                (progn
                (jm_paint_3 (JR.lexicalField this 'f_shop) _graphics _x _y)))
            (if (not (= (length (JR.lexicalField this 'f_floatingLabel)) 0))
                (progn
                (GDShopDialog.jm_paintNotice_4 _graphics _x _y (JR.lexicalField this 'f_floatingLabel))))
            (if (not (eq (JR.lexicalField this 'f_selector) (GDLevelSelector.jstatic_NONE)))
                (progn
                (jm_paint_3 (JR.lexicalField this 'f_selector) _graphics _x _y)))
            (if (not (eq (JR.lexicalField this 'f_minimap) (GDMinimap.jstatic_NONE)))
                (progn
                (jm_paint_3 (JR.lexicalField this 'f_minimap) _graphics _x _y)))
            (if (and (and (and (not _captured) (not (AndroidUtil.jm_isAndroid_0))) (eq (JR.lexicalField this 'f_bitmapText) (GDBitmapText.jstatic_EMPTY))) (= (length (JR.lexicalField this 'f_worldImage)) 0))
                (progn
                (jm_paintDebug_1 this _graphics)))) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "paint" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_paintThreed_1) (defgeneric jm_paintThreed_1 (this p1)))
(defmethod jm_paintThreed_1 ((this GDGameLayer) _graphics)
  (declare (ignorable this _graphics))
  (let (_viewPosition _x _y _z)
  (declare (ignorable _viewPosition _x _y _z))
    (block jreturn
        (if (not (JR.lexicalField this 'f_sceneLayerVisible))
            (progn
            (return-from jreturn)))
        (handler-case (progn
            (setf _viewPosition (jm_getViewPosition_0 this))
            (setf _x (JR.i32 (- (jm_getX_0 _viewPosition) (JR.lexicalField this 'f_viewOriginX))))
            (setf _y (JR.i32 (- (jm_getY_0 _viewPosition) (JR.lexicalField this 'f_viewOriginY))))
            (setf _z (jm_getZ_0 _viewPosition))
            (jm_paintThreedXYZ_4 (aref (JR.lexicalField this 'f_indexedAnimationInterfaceArrayP) (slot-value (JR.lexicalField this 'f_gdObject) 'f_animation)) _graphics _x _y _z)
            (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_primitiveDrawing) _graphics _x _y _z)) (error (jcaught) (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "paintThreed" _e))) (t (error jcaught))))))))

    
(unless (fboundp 'jm_paintPoints_1) (defgeneric jm_paintPoints_1 (this p1)))
(defmethod jm_paintPoints_1 ((this GDGameLayer) _graphics)
  (declare (ignorable this _graphics))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_paintAngle_2) (defgeneric jm_paintAngle_2 (this p1 p2)))
(defmethod jm_paintAngle_2 ((this GDGameLayer) _angle _graphics)
  (declare (ignorable this _angle _graphics))
  (let (_adjustedAngle)
  (declare (ignorable _adjustedAngle))
    (block jreturn
        (setf _adjustedAngle (JR.i32 _angle)))))

    
(unless (fboundp 'jm_paintDebug_1) (defgeneric jm_paintDebug_1 (this p1)))
(defmethod jm_paintDebug_1 ((this GDGameLayer) _graphics)
  (declare (ignorable this _graphics))
  (when (and _graphics (next-method-p) (find-class 'Graphics nil) (not (typep _graphics 'Graphics))) (return-from jm_paintDebug_1 (call-next-method)))
  (let ()
    (block jreturn
        (if (not (JR.lexicalField this 'f_sceneLayerVisible))
            (progn
            (return-from jreturn)))
        (JR.superCall (quote MultiPlayerGameLayer) (function jm_paintDebug_1) this _graphics)
        (jm_paint_2 (jm_getCollidableInferface_0 this) this _graphics))))

    
(unless (fboundp 'jm_setBasicColor_1) (defgeneric jm_setBasicColor_1 (this p1)))
(defmethod jm_setBasicColor_1 ((this GDGameLayer) _basicColor)
  (declare (ignorable this _basicColor))
  (let ()
    (block jreturn
        (jm_setBasicColorP_1 (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) 0) _basicColor))))

    
(unless (fboundp 'jm_setBackgroundBasicColor_1) (defgeneric jm_setBackgroundBasicColor_1 (this p1)))
(defmethod jm_setBackgroundBasicColor_1 ((this GDGameLayer) _basicColor)
  (declare (ignorable this _basicColor))
  (let ()
    (block jreturn
        (jm_setBackgroundBasicColorP_1 (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) 0) _basicColor))))

    
(JR.defmethod jm_setText_1 ((this GDGameLayer) _value)
  (JR.overload (list
    (list (lambda ( _value) 
  (let ()
    (block jreturn
        (jm_setText_1 this (JR.str _value))))) (list "I"))
    (list (lambda ( _text) 
  (let (_textInterface)
  (declare (ignorable _textInterface))
    (block jreturn
        (setf _textInterface (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) 0))
        (if (null _text)
            (progn
            (jm_setTextWithOnMeasure_2 _textInterface (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING) (JR.lexicalField this 'f_textChangeListener)))
            (progn
            (jm_setTextWithOnMeasure_2 _textInterface _text (JR.lexicalField this 'f_textChangeListener))))))) (list "S"))) _value))

    
    
(unless (fboundp 'jm_onMeasure_0) (defgeneric jm_onMeasure_0 (this)))
(defmethod jm_onMeasure_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_Text_0) (defgeneric jm_Text_0 (this)))
(defmethod jm_Text_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let (_textInterface)
  (declare (ignorable _textInterface))
    (block jreturn
        (if (JR.lexicalField this 'f_textEntryActive)
            (progn
            (return-from jreturn (JR.lexicalField this 'f_textEntryValue))))
        (setf _textInterface (aref (JR.lexicalField this 'f_initIndexedAnimationInterfaceArrayP) 0))
        (return-from jreturn (jm_getText_0 _textInterface)))))

    
(unless (fboundp 'jm_getDimensionalBehavior_0) (defgeneric jm_getDimensionalBehavior_0 (this)))
(defmethod jm_getDimensionalBehavior_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.lexicalField this 'f_dimensionalBehavior)))))

    
(unless (fboundp 'jm_setValue_1) (defgeneric jm_setValue_1 (this p1)))
(defmethod jm_setValue_1 ((this GDGameLayer) _value)
  (declare (ignorable this _value))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_Value_0) (defgeneric jm_Value_0 (this)))
(defmethod jm_Value_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_toStringAppend_1) (defgeneric jm_toStringAppend_1 (this p1)))
(defmethod jm_toStringAppend_1 ((this GDGameLayer) _stringBuffer)
  (declare (ignorable this _stringBuffer))
  (let ()
    (block jreturn
        (JR.superCall (quote MultiPlayerGameLayer) (function jm_toStringAppend_1) this _stringBuffer)
        (if (not (null (JR.lexicalField this 'f_dimensionalBehavior)))
            (progn
            (JR.toString (jm_getAnimationBehavior_0 (JR.lexicalField this 'f_dimensionalBehavior)))))
        (jm_append_1 _stringBuffer (jm_toString_0 (JR.lexicalField this 'f_gdObject))))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this GDGameLayer))
  (declare (ignorable this))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_toStringAppend_1 this _stringBuffer)
        (return-from jreturn (jm_toString_0 _stringBuffer)))))
(JR.inheritStatics "GDGameLayer" "MultiPlayerGameLayer")


(JR.classPackage "GDGameLayer" "org.allbinary.game.layer")

