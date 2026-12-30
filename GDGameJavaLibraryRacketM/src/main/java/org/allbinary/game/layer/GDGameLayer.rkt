#lang racket/base
;;
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;;
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;
;; Created By: Travis Berthelot
;;  
;; Generated Code Do Not Modify
;; package org.allbinary.game.layer

(require racket/class racket/lazy-require
  "../../../../allbinary_java.rkt"
  "../../../../org/allbinary/animation/text/TextChangeListener.rkt"
  "../../../../org/allbinary/canvas/Processor.rkt"
  "../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.rkt"
  "../../../../java/lang/System.rkt"
  "../../../../java/lang/Integer.rkt"
  "../../../../java/lang/Long.rkt"
  "../../../../java/lang/Double.rkt")
(lazy-require ["../../../../javax/microedition/lcdui/Graphics.rkt" (Graphics.jstatic_LEFT Graphics.jstatic_TOP)])
(lazy-require ["../../../../org/allbinary/AndroidUtil.rkt" (AndroidUtil.jm_isAndroid_0)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDPathMotion.rkt" (GDPathMotion.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDTitleMenu.rkt" (GDTitleMenu.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDUpgradePicker.rkt" (GDUpgradePicker.jnew_8 GDUpgradePicker.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDGamepadTester.rkt" (GDGamepadTester.jstatic_NONE)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDWeaponHud.rkt" (GDWeaponHud.jnew_3 GDWeaponHud.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDCharacterSelector.rkt" (GDCharacterSelector.jnew_3 GDCharacterSelector.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDQuestUI.rkt" (GDQuestUI_Panel.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDGameOverDialog.rkt" (GDGameOverDialog.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDDialogueBox.rkt" (GDDialogueBox.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDFlashTransition.rkt" (GDFlashTransition.jstatic_NONE)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDRecolorizer.rkt" (GDRecolorizer.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDSettingsDialog.rkt" (GDSettingsDialog.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/canvas/GDShopDialog.rkt" (GDShopDialog.jm_paintNotice_4 GDShopDialog.jstatic_EMPTY)])
(lazy-require ["../../../../javax/microedition/lcdui/NullGraphics.rkt" (NullGraphics.jstatic_NULL_GRAPHICS)])
(lazy-require ["../../../../org/allbinary/animation/IndexedAnimationBehavior.rkt" (IndexedAnimationBehavior.jclassValue)])
(lazy-require ["../../../../org/allbinary/animation/NullIndexedAnimationFactory.rkt" (NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_ARRAY)])
(lazy-require ["../../../../org/allbinary/animation/NullRotationAnimationFactory.rkt" (NullRotationAnimationFactory.jm_getFactoryInstance_0)])
(lazy-require ["../../../../org/allbinary/animation/text/CustomTextBoxIndexedAnimationFactory.rkt" (CustomTextBoxIndexedAnimationFactory.jclassValue)])
(lazy-require ["../../../../org/allbinary/game/combat/CombatBaseBehavior.rkt" (CombatBaseBehavior.jnew_2)])
(lazy-require ["../../../../org/allbinary/game/combat/damage/DamageableBaseBehavior.rkt" (DamageableBaseBehavior.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior.rkt" (GDDestroyableSimpleBehavior.jnew_1)])
(lazy-require ["../../../../org/allbinary/game/layout/GDVideoTimeline.rkt" (GDVideoTimeline.jstatic_EMPTY)])
(lazy-require ["../../../../org/allbinary/game/physics/velocity/DragVelocityBehavior.rkt" (DragVelocityBehavior.jstatic_instance)])
(lazy-require ["../../../../org/allbinary/logic/string/StringMaker.rkt" (StringMaker.jnew_0)])
(lazy-require ["../../../../org/allbinary/logic/math/ScaleFactorFactory.rkt" (ScaleFactorFactory.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/logic/string/StringUtil.rkt" (StringUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/math/FrameUtil.rkt" (FrameUtil.jm_getInstance_0)])
(lazy-require ["../../../../org/allbinary/media/ScaleProperties.rkt" (ScaleProperties.jnew_0)])
(lazy-require ["../../../../org/allbinary/util/BasicArrayListD.rkt" (BasicArrayListD.jnew_0)])
(lazy-require ["../../../../org/allbinary/graphics/color/BasicColorFactory.rkt" (BasicColorFactory.jm_getInstance_0)])
(lazy-require ["./ResetAnimationBehavior.rkt" (ResetAnimationBehavior.jm_getInstance_0)])
(lazy-require ["./GDTwodBehavior.rkt" (GDTwodBehavior.jnew_1)])
(lazy-require ["./GDBitmapText.rkt" (GDBitmapText.jnew_6 GDBitmapText.jstatic_EMPTY)])
(lazy-require ["./GDRectanglePath.rkt" (GDRectanglePath.jnew_8 GDRectanglePath.jstatic_EMPTY)])
(lazy-require ["./GDStrokeSurface.rkt" (GDStrokeSurface.jstatic_EMPTY)])
(lazy-require ["./GDPrimitiveDrawing.rkt" (GDPrimitiveDrawing.jnew_0)])
(lazy-require ["./GDAbilityBar.rkt" (GDAbilityBar.jnew_10 GDAbilityBar.jstatic_EMPTY)])
(lazy-require ["./GDViewControl.rkt" (GDViewControl.jnew_0 GDViewControl.jstatic_EMPTY)])
(lazy-require ["./GDMarchingField.rkt" (GDMarchingField.jnew_4 GDMarchingField.jstatic_EMPTY)])
(lazy-require ["./GDScrollView.rkt" (GDScrollView.jnew_5 GDScrollView.jstatic_EMPTY)])
(lazy-require ["./GDButtonEffect.rkt" (GDButtonEffect.jstatic_EMPTY)])
(lazy-require ["./GDRichText.rkt" (GDRichText.jnew_0 GDRichText.jstatic_NONE)])
(lazy-require ["./GDWorldImage.rkt" (GDWorldImage.jnew_1)])
(lazy-require ["./GDSkeletalSprite.rkt" (GDSkeletalSprite.jstatic_EMPTY)])
(lazy-require ["./GDTiledScene.rkt" (GDTiledScene.jnew_5 GDTiledScene.jstatic_EMPTY)])
(lazy-require ["./GDMutableGrid.rkt" (GDMutableGrid.jnew_7 GDMutableGrid.jstatic_EMPTY)])
(lazy-require ["./GDCameraProjection.rkt" (GDCameraProjection.jm_getInstance_0)])
(lazy-require ["./GDRenderView.rkt" (GDRenderView.jstatic_EMPTY)])
(lazy-require ["./GDLightMap.rkt" (GDLightMap.jstatic_NONE)])
(lazy-require ["./GDLevelSelector.rkt" (GDLevelSelector.jnew_5 GDLevelSelector.jstatic_NONE)])
(lazy-require ["./GDMinimap.rkt" (GDMinimap.jnew_0 GDMinimap.jstatic_NONE)])
(lazy-require ["./GDChatBubble.rkt" (GDChatBubble.jstatic_NONE)])
(lazy-require ["./ScalableBaseProcessor.rkt" (ScalableBaseProcessor.jm_getInstance_0)])
(lazy-require ["./ResetRotationAnimationBehavior.rkt" (ResetRotationAnimationBehavior.jm_getInstance_0)])
(lazy-require ["./GDThreedBehavior.rkt" (GDThreedBehavior.jnew_2)])
(lazy-require ["./GDIndividualAnimationBehavior.rkt" (GDIndividualAnimationBehavior.jm_hasAnimationEnded_1)])
(lazy-require ["./ScalableProcessor.rkt" (ScalableProcessor.jm_getInstance_0)])
(provide (all-defined-out))
(provide (all-from-out "../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.rkt"))

(define GDGameLayer%
  (class MultiPlayerGameLayer%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDGameLayer")
    (inherit/super jm_paintFirst_1)
    (field [f_stringUtil JR.null])
    (field [f_frameUtil JR.null])
    (field [f_scaleFactorFactory JR.null])
    (field [f_SCALE_FACTOR 0])
    (field [f_SCALE_FACTOR2 0])
    (field [f_quarterWidth 0])
    (field [f_quarterHeight 0])
    (field [f_combatBaseBehaviorP JR.null])
    (field [f_initIndexedAnimationInterfaceArrayP JR.null])
    (field [f_indexedAnimationInterfaceArrayP JR.null])
    (field [f_resetAnimationBehavior JR.null])
    (field [f_velocityInterface JR.null])
    (field [f_realX 0])
    (field [f_realY 0])
    (field [f_dimensionalBehavior JR.null])
    (field [f_gameLayerList JR.null])
    (field [f_gameLayerDestroyedList JR.null])
    (field [f_behaviorList JR.null])
    (field [f_rectangleArrayOfArrays JR.null])
    (field [f_linkedGDGameLayerList JR.null])
    (field [f_tileSurfaces JR.null])
    (field [f_spriteMask JR.null])
    (field [f_maskSource #f])
    (field [f_assignment 0])
    (field [f_maskAssignment 0])
    (field [f_bitmapText JR.null])
    (field [f_rectanglePath JR.null])
    (field [f_strokeSurface JR.null])
    (field [f_abilities JR.null])
    (field [f_score 0.0])
    (field [f_viewControl JR.null])
    (field [f_field JR.null])
    (field [f_fieldMask JR.null])
    (field [f_barMaximum 0])
    (field [f_barValue 0.0])
    (field [f_scrollView JR.null])
    (field [f_buttonEffect JR.null])
    (field [f_styledText JR.null])
    (field [f_pathOverlay JR.null])
    (field [f_emitters JR.null])
    (field [f_tiledImage #f])
    (field [f_mirrored #f])
    (field [f_unitWidth 0])
    (field [f_fullWidth 0])
    (field [f_panelMargins JR.null])
    (field [f_panelTiled #f])
    (field [f_textureOffsetX 0.0])
    (field [f_textureOffsetY 0.0])
    (field [f_worldImage JR.null])
    (field [f_recolorizer JR.null])
    (field [f_skeleton JR.null])
    (field [f_tiledScene JR.null])
    (field [f_grid JR.null])
    (field [f_pathFrame #f])
    (field [f_pathOriginX 0.0])
    (field [f_pathOriginY 0.0])
    (field [f_hasPathBox #f])
    (field [f_pathLeft 0.0])
    (field [f_pathTop 0.0])
    (field [f_pathRight 0.0])
    (field [f_pathBottom 0.0])
    (field [f_sliderAngle 0])
    (field [f_viewOriginX 0])
    (field [f_renderView JR.null])
    (field [f_lightMap JR.null])
    (field [f_selector JR.null])
    (field [f_minimap JR.null])
    (field [f_chatBubble JR.null])
    (field [f_viewOriginY 0])
    (field [f_viewZoom 0.0])
    (field [f_spriteRasterWidth 0])
    (field [f_spriteRasterHeight 0])
    (field [f_projectWidth #f])
    (field [f_titleMenu JR.null])
    (field [f_upgradePicker JR.null])
    (field [f_gamepadTester JR.null])
    (field [f_weaponHud JR.null])
    (field [f_characterSelector JR.null])
    (field [f_questPanel JR.null])
    (field [f_gameOverDialog JR.null])
    (field [f_dialogueBox JR.null])
    (field [f_transition JR.null])
    (field [f_dialog JR.null])
    (field [f_shop JR.null])
    (field [f_floatingLabel JR.null])
    (field [f_sceneLayerVisible #f])
    (field [f_gdObject JR.null])
    (field [f_primitiveDrawing JR.null])
    (field [f_scalableProcessor JR.null])
    (field [f_moveProcessor JR.null])
    (field [f_processor JR.null])
    (field [f_velocityBehavior JR.null])
    (field [f_centeredTextBox #f])
    (field [f_textChangeListener JR.null])
    (field [f_placementX 0])
    (field [f_placementY 0])
    (field [f_hasPlacement #f])
    (field [f_timedAnimation 0])
    (field [f_animationPaused #f])
    (field [f_pausedFrame 0])
    (field [f_singleFrameElapsed 0])
    (field [f_singleFrameDuration 0])
    (field [f_textEntryActive #f])
    (field [f_textEntryValue JR.null])
    (define/public (jm_clipToSprite_3 _source _anchorX _anchorY)
    (let ()
      (let/ec jreturn
        (when (eq? _source this)
            (begin
            (jreturn (void))))
        (JR.set-field! f_spriteMask this _source)
        (JR.set-field! f_maskAssignment this (JR.get-field f_assignment _source))
        (JR.set-field! f_maskSource _source #t)
        (JR.set-field! f_maskAnchorX (JR.get-field f_gdObject _source) _anchorX)
        (JR.set-field! f_maskAnchorY (JR.get-field f_gdObject _source) _anchorY))))
    (define/public (jm_initPathDrawing_4 _absolute _fill _outline _thickness)
    (let ()
      (let/ec jreturn
        (JR.send this jm_initPathDrawing_5 _absolute _fill _outline _thickness #t))))
    (define/public (jm_initPathDrawing_5 _absolute _fill _outline _thickness _clearBetweenFrames)
    (let ([_drawing JR.null])
      (let/ec jreturn
        (set! _drawing (GDPrimitiveDrawing.jnew_0))
        (JR.set-field! f_clearBetweenFrames _drawing _clearBetweenFrames)
        (JR.set-field! f_absolute _drawing _absolute)
        (JR.send _drawing jm_color_2 #t _fill)
        (JR.send _drawing jm_color_2 #f _outline)
        (JR.set-field! f_outlineSize _drawing _thickness)
        (JR.set-field! f_primitiveDrawing this _drawing))))
    (define/public (jm_initRectanglePath_7 _width _height _horizontal _vertical _clockwise _corner _easing)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_rectanglePath this (GDRectanglePath.jnew_8 this _width _height _horizontal _vertical _clockwise _corner _easing)))))
    (define/public (jm_initAbilityBar_10 _atlas _names _width _height _x _y _size _spacing _vertical _keys)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_abilities this (GDAbilityBar.jnew_10 _atlas _names _width _height _x _y _size _spacing _vertical _keys))
        (JR.send (JR.get-field f_gdObject this) jm_updateSize_2 _width _height)
        (JR.send this jm_setWidth_1 _width)
        (JR.send this jm_setHeight_1 _height))))
    (define/public (jm_control_0)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.get-field f_viewControl this) (GDViewControl.jstatic_EMPTY))
            (begin
            (JR.set-field! f_viewControl this (GDViewControl.jnew_0))))
        (jreturn (JR.get-field f_viewControl this)))))
    (define/public (jm_initField_4 _width _height _cellWidth _cellHeight)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_field this (GDMarchingField.jnew_4 _width _height _cellWidth _cellHeight)))))
    (define/public (jm_initResourceBar_2 _maximum _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_barMaximum this _maximum)
        (JR.send this jm_setBarValue_1 _value))))
    (define/public (jm_barValue_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_barValue this)))))
    (define/public (jm_setBarValue_1 _value)
    (let ([_frame JR.null])
      (let/ec jreturn
        (JR.set-field! f_barValue this (max 0 (min _value (JR.get-field f_barMaximum this))))
        (set! _frame (JR.castIntegral 'INT (JR.round JR.d2l (JR.get-field f_barValue this))))
        (when (JR.send (JR.get-field f_gdObject this) jm_setAnimationByIndex_1 _frame)
            (begin
            (JR.send this jm_resetAnimation_0))))))
    (define/public (jm_score_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_score this)))))
    (define/public (jm_setScore_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_score this _value)
        (JR.send (JR.get-field f_bitmapText this) jm_setText_1 (JR.concat "@" (JR.str (if (= _value (JR.toDouble (JR.castIntegral 'LONG _value))) (JR.str (JR.castIntegral 'LONG _value)) (JR.float _value))))))))
    (define/public (jm_initScore_6 _asset _metrics _width _height _rgb _value)
    (let ()
      (let/ec jreturn
        (JR.send this jm_initBitmapText_6 _asset _metrics 1.0 0 #xffffff "")
        (JR.send (JR.get-field f_bitmapText this) jm_colorGlyphs_2 "0123456789-." _rgb)
        (JR.send (JR.get-field f_gdObject this) jm_updateSize_2 _width _height)
        (JR.send this jm_setWidth_1 _width)
        (JR.send this jm_setHeight_1 _height)
        (JR.send this jm_setScore_1 _value))))
    (define/public (jm_initScrollView_5 _asset _width _height _track _thumb)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scrollView this (GDScrollView.jnew_5 _asset _width _height _track _thumb))
        (JR.send (JR.get-field f_gdObject this) jm_updateSize_2 _width _height)
        (JR.send this jm_setWidth_1 _width)
        (JR.send this jm_setHeight_1 _height))))
    (define/public (jm_textStyle_0)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.get-field f_styledText this) (GDRichText.jstatic_NONE))
            (begin
            (JR.set-field! f_styledText this (GDRichText.jnew_0))))
        (jreturn (JR.get-field f_styledText this)))))
    (define/public (jm_setTextGeometry_2 _width _height)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gdObject this) jm_updateSize_2 _width _height)
        (JR.send this jm_setWidth_1 _width)
        (JR.send this jm_setHeight_1 _height))))
    (define/public (jm_initBitmapText_6 _image _metrics _scale _wrap _tint _initial)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.get-field f_bitmapText this) (GDBitmapText.jstatic_EMPTY))
            (begin
            (JR.set-field! f_bitmapText this (GDBitmapText.jnew_6 _image _metrics _scale _wrap _tint _initial)))))))
    (define/public (jm_reflect_4 _source _x _y _opacity)
    (let ([_original JR.null])
      (let/ec jreturn
        (JR.set-field! f_mirrored this #t)
        (set! _original (JR.get-field f_gdObject _source))
        (JR.set-field! f_zOrder (JR.get-field f_gdObject this) (JR.i32 (- (JR.get-field f_zOrder _original) 1)))
        (JR.send this jm_setPosition_3 _x _y (JR.get-field f_zOrder (JR.get-field f_gdObject this)))
        (JR.set-field! f_opacity (JR.get-field f_gdObject this) (max 0 (min 255 _opacity)))
        (JR.set-field! f_scaleX (JR.get-field f_gdObject this) (JR.get-field f_scaleX _original))
        (when (< (JR.get-field f_animation _original) (JR.length (JR.get-field f_initIndexedAnimationInterfaceArrayP this)))
            (begin
            (JR.set-field! f_animation (JR.get-field f_gdObject this) (JR.get-field f_animation _original))
            (JR.send (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) (JR.get-field f_animation _original)) jm_setFrame_1 (JR.send (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP _source) (JR.get-field f_animation _original)) jm_getFrame_0))))
        (JR.send (JR.get-field f_gdObject this) jm_setAngle_2 (JR.castIntegral 'SHORT (JR.i32 (- (JR.send _original jm_Angle_0)))) this)
        (JR.send this jm_updateGDObject_1 0))))
    (define/public (jm_configureUnits_3 _unitWidth _width _height)
    (let ()
      (let/ec jreturn
        (when (= (JR.get-field f_unitWidth this) 0)
            (begin
            (JR.set-field! f_unitWidth this _unitWidth)
            (JR.set-field! f_fullWidth this _width)
            (JR.send (JR.get-field f_gdObject this) jm_updateSize_2 _width _height))))))
    (define/public (jm_setUnits_1 _value)
    (let ()
      (let/ec jreturn
        (when (> (JR.get-field f_unitWidth this) 0)
            (begin
            (JR.send (JR.get-field f_gdObject this) jm_updateSize_2 (JR.castIntegral 'INT (max 0 (min (JR.get-field f_fullWidth this) (* _value (JR.toDouble (JR.get-field f_unitWidth this)))))) (JR.get-field f_height (JR.get-field f_gdObject this))))))))
    (define/public (jm_configurePanel_5 _left _top _right _bottom _tiled)
    (let ()
      (let/ec jreturn
        (when (= (JR.length (JR.get-field f_panelMargins this)) 0)
            (begin
            (JR.set-field! f_panelMargins this (JR.typedArray #\I (vector _left _top _right _bottom)))
            (JR.set-field! f_panelTiled this _tiled))))))
    (define/public (jm_initGrid_7 _image _atlas _columns _rows _size _cells _solid)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_worldImage this (vector (GDWorldImage.jnew_1 _image)))
        (JR.set-field! f_grid this (GDMutableGrid.jnew_7 this _atlas _columns _rows _size _cells _solid)))))
    (define/public (jm_initTiledScene_6 _image _map _mode _index _fps _speed)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_worldImage this (vector (GDWorldImage.jnew_1 _image)))
        (JR.set-field! f_tiledScene this (GDTiledScene.jnew_5 _map _mode _index _fps _speed)))))
    (define/public (jm_pathBox_4 _x1 _y1 _x2 _y2)
    (let ([_sx JR.null][_sy JR.null])
      (let/ec jreturn
        (set! _sx (abs (JR.get-field f_scaleX (JR.get-field f_gdObject this))))
        (set! _sy (abs (JR.get-field f_scaleY (JR.get-field f_gdObject this))))
        (JR.set-field! f_pathLeft this (* (- (JR.toDouble (min _x1 _x2)) (JR.get-field f_pathOriginX this)) _sx))
        (JR.set-field! f_pathTop this (* (- (JR.toDouble (min _y1 _y2)) (JR.get-field f_pathOriginY this)) _sy))
        (JR.set-field! f_pathRight this (* (- (max _x1 _x2) (JR.get-field f_pathOriginX this)) _sx))
        (JR.set-field! f_pathBottom this (* (- (max _y1 _y2) (JR.get-field f_pathOriginY this)) _sy))
        (JR.set-field! f_hasPathBox this #t))))
    (define/public (jm_hasPathBox_0)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.get-field f_hasPathBox this) (= (JR.send (JR.get-field f_gdObject this) jm_Angle_0) 0))))))
    (define/public (jm_pathContact_1 _other)
    (let ()
      (let/ec jreturn
        (jreturn (and (and (and (>= (+ (JR.toDouble (JR.send this jm_getXP_0)) (JR.get-field f_pathRight this)) (+ (JR.send _other jm_getXP_0) (JR.get-field f_pathLeft _other))) (>= (+ (JR.send _other jm_getXP_0) (JR.get-field f_pathRight _other)) (+ (JR.toDouble (JR.send this jm_getXP_0)) (JR.get-field f_pathLeft this)))) (>= (+ (JR.toDouble (JR.send this jm_getYP_0)) (JR.get-field f_pathBottom this)) (+ (JR.send _other jm_getYP_0) (JR.get-field f_pathTop _other)))) (>= (+ (JR.send _other jm_getYP_0) (JR.get-field f_pathBottom _other)) (+ (JR.toDouble (JR.send this jm_getYP_0)) (JR.get-field f_pathTop this))))))))
    (define/public (jm_hasPathOrigin_0)
    (let ()
      (let/ec jreturn
        (jreturn (and (JR.get-field f_pathFrame this) (or (not (= (JR.get-field f_pathOriginX this) 0.0)) (not (= (JR.get-field f_pathOriginY this) 0.0))))))))
    (define/public (jm_spriteOriginX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.round JR.d2i (* (JR.get-field f_pathOriginX this) (abs (JR.get-field f_scaleX (JR.get-field f_gdObject this))))))))))
    (define/public (jm_spriteOriginY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.round JR.d2i (* (JR.get-field f_pathOriginY this) (abs (JR.get-field f_scaleY (JR.get-field f_gdObject this))))))))))
    (define/public (jm_pathContains_2 _x _y)
    (let ([_sx JR.null][_sy JR.null][_dx JR.null][_dy JR.null])
      (let/ec jreturn
        (set! _sx (abs (JR.get-field f_scaleX (JR.get-field f_gdObject this))))
        (set! _sy (abs (JR.get-field f_scaleY (JR.get-field f_gdObject this))))
        (set! _dx (+ (JR.toDouble (JR.i32 (- _x (JR.send this jm_getXP_0)))) (* (JR.get-field f_pathOriginX this) _sx)))
        (set! _dy (+ (JR.toDouble (JR.i32 (- _y (JR.send this jm_getYP_0)))) (* (JR.get-field f_pathOriginY this) _sy)))
        (jreturn (and (and (and (>= _dx 0.0) (< _dx (* (JR.get-field f_width (JR.get-field f_gdObject this)) _sx))) (>= _dy 0.0)) (< _dy (* (JR.get-field f_height (JR.get-field f_gdObject this)) _sy)))))))
    (define/public (jm_pathFrame_3 _frame _originX _originY)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_hasPathBox this #f)
        (JR.set-field! f_worldImage this _frame)
        (JR.set-field! f_pathFrame this #t)
        (JR.set-field! f_pathOriginX this _originX)
        (JR.set-field! f_pathOriginY this _originY))))
    (define/public (jm_setSliderAngle_1 _angle)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_sliderAngle this (if (JR.send (GDCameraProjection.jm_getInstance_0) jm_supportsSliderRotation_0) _angle 0)))))
    (define/public (jm_sliderCoordinate_3 _x _y _horizontal)
    (let ([_centerX JR.null][_centerY JR.null][_angle JR.null][_dx JR.null][_dy JR.null])
      (let/ec jreturn
        (when (= (JR.get-field f_sliderAngle this) 0)
            (begin
            (jreturn (if _horizontal _x _y))))
        (set! _centerX (* (JR.toDouble (JR.i32 (+ (JR.send this jm_getXP_0) (JR.send this jm_getX2_0)))) 0.5))
        (set! _centerY (* (JR.toDouble (JR.i32 (+ (JR.send this jm_getYP_0) (JR.send this jm_getY2_0)))) 0.5))
        (set! _angle (toRadians (JR.get-field f_sliderAngle this)))
        (set! _dx (- (JR.toDouble _x) _centerX))
        (set! _dy (- (JR.toDouble _y) _centerY))
        (jreturn (JR.castIntegral 'INT (JR.round JR.d2l (if _horizontal (+ (+ _centerX (* _dx (cos _angle))) (* _dy (sin _angle))) (+ (- _centerY (* _dx (sin _angle))) (* _dy (cos _angle))))))))))
    (define/public (jm_initSelector_5 _resource _total _unlocked _showStars _positions)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.get-field f_selector this) (GDLevelSelector.jstatic_NONE))
            (begin
            (JR.set-field! f_selector this (GDLevelSelector.jnew_5 _resource _total _unlocked _showStars _positions)))))))
    (define/public (jm_beginMap_13 _follow _round _rotate _padding _range _speed _left _top _areaWidth _areaHeight _shiftX _shiftY _elapsed)
    (let ()
      (let/ec jreturn
        (when (eq? (JR.get-field f_minimap this) (GDMinimap.jstatic_NONE))
            (begin
            (JR.set-field! f_minimap this (GDMinimap.jnew_0))))
        (JR.send (JR.get-field f_minimap this) jm_begin_14 this _follow _round _rotate _padding _range _speed _left _top _areaWidth _areaHeight _shiftX _shiftY _elapsed))))
    (define/public (jm_configureCharacterSelector_3 _labels _bounds _animations)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gdObject this) jm_updateSize_2 (vector-ref _bounds 0) (vector-ref _bounds 1))
        (JR.send this jm_updateSize_0)
        (JR.set-field! f_characterSelector this (GDCharacterSelector.jnew_3 _labels _bounds _animations)))))
    (define/public (jm_configureWeaponHud_3 _width _height _hotkeys)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_width (JR.get-field f_gdObject this) _width)
        (JR.set-field! f_height (JR.get-field f_gdObject this) _height)
        (JR.set-field! f_weaponHud this (GDWeaponHud.jnew_3 _width _height _hotkeys)))))
    (define/public (jm_configureUpgradePicker_8 _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_upgradePicker this (GDUpgradePicker.jnew_8 _title _subtitle _rerollText _rerolls _spacing _pause _darken _escape)))))
    (define/public (jm_configureCenteredText_2 _width _height)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_centeredTextBox this #t)
        (JR.set-field! f_width (JR.get-field f_gdObject this) _width)
        (JR.set-field! f_height (JR.get-field f_gdObject this) _height)
        (JR.send this jm_updateSize_0))))
    (define/public (jm_hitTop_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (JR.send this jm_getYP_0) (if (JR.get-field f_centeredTextBox this) (JR.idiv (JR.get-field f_height (JR.get-field f_gdObject this)) 2) 0)))))))
    (define/public (jm_hitBottom_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.i32 (- (JR.send this jm_getY2_0) (if (JR.get-field f_centeredTextBox this) (JR.idiv (JR.get-field f_height (JR.get-field f_gdObject this)) 2) 0)))))))
    (define/public (jm_configureTextBackdrop_1 _resource)
    (let ()
      (let/ec jreturn
        (JR.send (GDCameraProjection.jm_getInstance_0) jm_textBackdrop_2 this _resource))))
    (define/public (jm_hasCollisionMask_0)
    (let ()
      (let/ec jreturn
        (if (and (and (not (JR.null? (JR.get-field f_rectangleArrayOfArrays this))) (> (JR.length (JR.get-field f_rectangleArrayOfArrays this)) 0)) (> (JR.length (vector-ref (JR.get-field f_rectangleArrayOfArrays this) 0)) 0))
            (begin
            (jreturn #t))
            (begin
            (jreturn #f))))))
    (define/public (jm_setGDObject_1 _gdObject)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.update! (JR.get-field f_assignment this) jold (JR.i32 (+ jold 1)))
        (JR.set-field! f_gamepadTester this (GDGamepadTester.jstatic_NONE))
        (JR.set-field! f_strokeSurface this (GDStrokeSurface.jstatic_EMPTY))
        (when (not (eq? (JR.get-field f_skeleton this) (GDSkeletalSprite.jstatic_EMPTY)))
            (begin
            (JR.set-field! f_skeleton this (GDSkeletalSprite.jstatic_EMPTY))
            (JR.set-field! f_worldImage this (GDGameLayer.jstatic_NO_WORLD_IMAGE))))
        (JR.set-field! f_spriteMask this this)
        (JR.set-field! f_maskSource this #f)
        (set! _size (JR.length (JR.get-field f_initIndexedAnimationInterfaceArrayP this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send this jm_resetFrameTime_1 (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) _index))
            (JR.send (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) _index) jm_setFrame_1 (JR.send (JR.get-field f_frameUtil this) jm_getFrameForAngle_2 (JR.castIntegral 'SHORT 0) 1)))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_angleP _gdObject (JR.get-field f_angleP (JR.get-field f_gdObject this)))
        (JR.send (JR.send (JR.get-field f_dimensionalBehavior this) jm_getAnimationBehavior_0) jm_setAnimationArray_1 (JR.get-field f_initIndexedAnimationInterfaceArrayP this))
        (JR.send this jm_setIndexedAnimationInterfaceArray_1 (JR.get-field f_initIndexedAnimationInterfaceArrayP this))
        (JR.send (JR.get-field f_dimensionalBehavior this) jm_reset_2 this _gdObject)
        (JR.set-field! f_gdObject this _gdObject)
        (JR.set-field! f_animationPaused this #f)
        (JR.set-field! f_projectWidth this #f)
        (JR.set-field! f_recolorizer this (GDRecolorizer.jstatic_EMPTY))
        (JR.set-field! f_mirrored this #f)
        (JR.set-field! f_emitters this (GDGameLayer.jstatic_NO_EMITTERS))
        (JR.send this jm_initPositionXYZ_3 (JR.get-field f_xP (JR.get-field f_gdObject this)) (JR.get-field f_yP (JR.get-field f_gdObject this)) (JR.get-field f_zOrder (JR.get-field f_gdObject this)))
        (JR.send this jm_initPosition_0)
        (JR.send this jm_setDestroyed_1 #f))))
    (define/override (jm_set_1 _gl)
    (let ([_size JR.null][_openGLSurfaceChangedInterface JR.null][_index JR.null])
      (let/ec jreturn
        (set! _size (JR.length (JR.get-field f_initIndexedAnimationInterfaceArrayP this)))
        (set! _openGLSurfaceChangedInterface JR.null)
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _openGLSurfaceChangedInterface (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) _index))
            (JR.send _openGLSurfaceChangedInterface jm_set_1 _gl))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_getVelocityProperties_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_velocityInterface this)))))
    (define/public (jm_setRotation_1 _angleAdjustment)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_dimensionalBehavior this) jm_getAnimationBehavior_0) jm_setRotation_2 this _angleAdjustment))))
    (define/public (jm_getInitIndexedAnimationInterfaceArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_initIndexedAnimationInterfaceArrayP this)))))
    (define/public (jm_setIndexedAnimationInterfaceArray_1 _animationInterface)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_indexedAnimationInterfaceArrayP this _animationInterface))))
    (define/public (jm_getIndexedAnimationInterfaceArray_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_indexedAnimationInterfaceArrayP this)))))
    (define/public (jm_getIndexedAnimationInterface_0)
    (let ()
      (let/ec jreturn
        (jreturn (vector-ref (JR.get-field f_indexedAnimationInterfaceArrayP this) (JR.get-field f_animation (JR.get-field f_gdObject this)))))))
    (define/public (jm_getCombatBaseBehavior_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_combatBaseBehaviorP this)))))
    (define/override (jm_damage_2 _damage _damageType)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_combatBaseBehaviorP this) jm_getDamageableBaseBehavior_0) jm_damage_2 _damage _damageType))))
    (define/override (jm_getDamage_1 _damageType)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.get-field f_combatBaseBehaviorP this) jm_getDamageableBaseBehavior_0) jm_getDamage_1 _damageType)))))
    (define/override (jm_isDestroyed_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send (JR.get-field f_combatBaseBehaviorP this) jm_getDestroyableBaseBehavior_0) jm_isDestroyed_0)))))
    (define/public (jm_setDestroyed_1 _destroyed)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_gameLayerList this) jm_remove_1 this)
        (JR.send (JR.get-field f_gameLayerDestroyedList this) jm_add_1 this)
        (JR.send (JR.send (JR.get-field f_combatBaseBehaviorP this) jm_getDestroyableBaseBehavior_0) jm_setDestroyed_1 _destroyed))))
    (define/override (jm_move_0)
    (let ([_velocityX JR.null][_velocityY JR.null][_scaleFactorValue JR.null][_x JR.null][_y JR.null])
      (let/ec jreturn
        (set! _velocityX (JR.send (JR.send (JR.get-field f_velocityInterface this) jm_getVelocityXBasicDecimalP_0) jm_getUnscaled_0))
        (set! _velocityY (JR.send (JR.send (JR.get-field f_velocityInterface this) jm_getVelocityYBasicDecimalP_0) jm_getUnscaled_0))
        (JR.set-field! f_realX this (JR.i64 (+ (JR.get-field f_realX this) _velocityX)))
        (JR.set-field! f_realY this (JR.i64 (+ (JR.get-field f_realY this) _velocityY)))
        (set! _scaleFactorValue (JR.get-field f_DEFAULT_SCALE_VALUE (JR.get-field f_scaleFactorFactory this)))
        (set! _x (JR.castIntegral 'INT (JR.ldiv (JR.get-field f_realX this) _scaleFactorValue)))
        (set! _y (JR.castIntegral 'INT (JR.ldiv (JR.get-field f_realY this) _scaleFactorValue)))
        (super jm_setPosition_3 _x _y (JR.get-field f_z this)))))
    (define/public (jm_isMovingX_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.idiv (JR.send (JR.send (JR.get-field f_velocityInterface this) jm_getVelocityXBasicDecimalP_0) jm_getScaled_0) (JR.get-field f_SCALE_FACTOR this)))))))
    (define/public (jm_isMovingY_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.castIntegral 'INT (JR.idiv (JR.send (JR.send (JR.get-field f_velocityInterface this) jm_getVelocityYBasicDecimalP_0) jm_getScaled_0) (JR.get-field f_SCALE_FACTOR this)))))))
    (define/override (jm_setPosition_3 _x _y _z)
    (let ([_scaleFactorValue JR.null])
      (let/ec jreturn
        (super jm_setPosition_3 _x _y _z)
        (set! _scaleFactorValue (JR.get-field f_DEFAULT_SCALE_VALUE (ScaleFactorFactory.jm_getInstance_0)))
        (JR.set-field! f_realX this (JR.i32 (* _x _scaleFactorValue)))
        (JR.set-field! f_realY this (JR.i32 (* _y _scaleFactorValue))))))
    (define/public (jm_AddForceUsingPolarCoordinates_3 jp1 jp2 jp3)
      (cond
        [(and (real? jp1) (real? jp2) (real? jp3))
         ((lambda (_angle _length _clearing)
    (let ()
      (let/ec jreturn
        (JR.send this jm_AddForceUsingPolarCoordinates_3 (JR.f32 _angle) (JR.f32 _length) (JR.f32 _clearing))))) jp1 jp2 jp3)]
        [else
         ((lambda (_angle _length _clearing)
    (let ([_adjustedAngle JR.null])
      (let/ec jreturn
        (set! _adjustedAngle (JR.castIntegral 'SHORT _angle))
        (let/ec jbreak (let jloop () (when (> _adjustedAngle 359)
                (let/ec jcontinue
            (set! _adjustedAngle (JR.i16 (JR.i32 (- _adjustedAngle 360))))) (jloop))))
        (let/ec jbreak (let jloop () (when (< _adjustedAngle 0)
                (let/ec jcontinue
            (set! _adjustedAngle (JR.i16 (JR.i32 (+ _adjustedAngle 360))))) (jloop))))
        (JR.set-field! f_forceAngle (JR.get-field f_gdObject this) (JR.castIntegral 'INT _adjustedAngle))
        (JR.send (JR.get-field f_velocityInterface this) jm_setVelocityi_3 (JR.i64 (* (JR.castIntegral 'LONG _length) (JR.get-field f_SCALE_FACTOR2 this))) (JR.castIntegral 'INT _adjustedAngle) 0)
        (when (= _clearing 1.0)
            (begin
            (when (eq? (JR.get-field f_processor this) (JR.get-field f_moveProcessor this))
                (begin
                (JR.set-field! f_processor this (GDGameLayer_MoveAndUpdateProcessor.jnew_2 this this))))))))) jp1 jp2 jp3)]))
    (define/public (jm_linearVelocityAngle_0)
    (let ([_vx JR.null][_vy JR.null])
      (let/ec jreturn
        (set! _vx (JR.send (JR.send (JR.send this jm_getVelocityProperties_0) jm_getVelocityXBasicDecimalP_0) jm_getUnscaled_0))
        (set! _vy (JR.send (JR.send (JR.send this jm_getVelocityProperties_0) jm_getVelocityYBasicDecimalP_0) jm_getUnscaled_0))
        (jreturn (JR.castIntegral 'INT (JR.round JR.d2l (toDegrees (atan2 _vy _vx))))))))
    (define/public (jm_StopForce_0)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_velocityInterface this) jm_setVelocityi_3 0 0 0))))
    (define/public (jm_AddForce_2 jp1 jp2)
      (cond
        [(and (exact-integer? jp1) (exact-integer? jp2))
         ((lambda (_x _y)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send (JR.get-field f_velocityInterface this) jm_getVelocityXBasicDecimalP_0) jm_setint_1 (JR.i32 (* _x (JR.get-field f_SCALE_FACTOR2 this))))
        (JR.send (JR.send (JR.get-field f_velocityInterface this) jm_getVelocityYBasicDecimalP_0) jm_setint_1 (JR.i32 (* _y (JR.get-field f_SCALE_FACTOR2 this))))))) jp1 jp2)]
        [else
         ((lambda (_x _y)
    (let ()
      (let/ec jreturn
        (JR.send this jm_AddForce_2 (JR.castIntegral 'INT (JR.round JR.d2l _x)) (JR.castIntegral 'INT (JR.round JR.d2l _y)))))) jp1 jp2)]))
    (define/public (jm_rememberPlacement_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_placementX this (JR.get-field f_xP (JR.get-field f_gdObject this)))
        (JR.set-field! f_placementY this (JR.get-field f_yP (JR.get-field f_gdObject this)))
        (JR.set-field! f_hasPlacement this #t))))
    (define/public (jm_restorePlacement_0)
    (let ()
      (let/ec jreturn
        (when (not (eq? (JR.get-field f_titleMenu this) (GDTitleMenu.jstatic_EMPTY)))
            (begin
            (JR.send (JR.get-field f_titleMenu this) jm_reset_1 this)))
        (when (not (eq? (JR.get-field f_upgradePicker this) (GDUpgradePicker.jstatic_EMPTY)))
            (begin
            (JR.send (JR.get-field f_upgradePicker this) jm_reset_0)))
        (when (not (eq? (JR.get-field f_characterSelector this) (GDCharacterSelector.jstatic_EMPTY)))
            (begin
            (JR.send (JR.get-field f_characterSelector this) jm_reset_0)))
        (when (not (eq? (JR.get-field f_gameOverDialog this) (GDGameOverDialog.jstatic_EMPTY)))
            (begin
            (JR.send (JR.get-field f_gameOverDialog this) jm_reset_0)))
        (when (not (eq? (JR.get-field f_dialogueBox this) (GDDialogueBox.jstatic_EMPTY)))
            (begin
            (JR.send (JR.get-field f_dialogueBox this) jm_reset_0)))
        (JR.set-field! f_transition this (GDFlashTransition.jstatic_NONE))
        (JR.set-field! f_textEntryActive this #f)
        (JR.set-field! f_textEntryValue this "")
        (when (not (eq? (JR.get-field f_dialog this) (GDSettingsDialog.jstatic_EMPTY)))
            (begin
            (JR.send (JR.get-field f_dialog this) jm_reset_1 this)))
        (when (not (eq? (JR.get-field f_shop this) (GDShopDialog.jstatic_EMPTY)))
            (begin
            (JR.send (JR.get-field f_shop this) jm_reset_1 this)))
        (JR.set-field! f_floatingLabel this "")
        (when (JR.get-field f_hasPlacement this)
            (begin
            (JR.send (JR.get-field f_gdObject this) jm_setX_1 (JR.get-field f_placementX this))
            (JR.send (JR.get-field f_gdObject this) jm_setY_1 (JR.get-field f_placementY this))
            (JR.send this jm_updatePosition_0))))))
    (define/public (jm_updatePosition_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setPosition_3 (JR.get-field f_xP (JR.get-field f_gdObject this)) (JR.get-field f_yP (JR.get-field f_gdObject this)) (JR.get-field f_zOrder (JR.get-field f_gdObject this))))))
    (define/public (jm_updateSize_0)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setWidth_1 (JR.get-field f_width (JR.get-field f_gdObject this)))
        (JR.send this jm_setHeight_1 (JR.get-field f_height (JR.get-field f_gdObject this))))))
    (define/public (jm_process_1 _timeDelta)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_processor this) jm_processt_1 _timeDelta))))
    (define/public (jm_updateGDObject_1 _timeDelta)
    (let ([_opacity JR.null][_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_gdObject this) jm_setX_1 (JR.get-field f_x this))
        (JR.send (JR.get-field f_gdObject this) jm_setY_1 (JR.get-field f_y this))
        (JR.send this jm_updateRotation_1 _timeDelta)
        (set! _opacity (JR.castIntegral 'INT (JR.get-field f_opacity (JR.get-field f_gdObject this))))
        (when (< _opacity 0)
            (begin
            (set! _opacity 0)))
        (set! _size (JR.length (JR.get-field f_initIndexedAnimationInterfaceArrayP this)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (JR.send (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) _index) jm_setAlpha_1 _opacity)
            (JR.send (JR.get-field f_scalableProcessor this) jm_process_2 this (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) _index))
            (when (not (eq? (JR.get-field f_basicColor (JR.get-field f_gdObject this)) (JR.get-field f_NULL_COLOR (BasicColorFactory.jm_getInstance_0))))
                (begin
                (JR.send (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) _index) jm_changeBasicColor_1 (JR.get-field f_basicColor (JR.get-field f_gdObject this))))))
                (set! _index (JR.i32 (+ _index 1))) (jloop))))))))
    (define/public (jm_hasAnimationEnded_0)
    (let ([_current JR.null])
      (let/ec jreturn
        (set! _current (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) (JR.get-field f_animation (JR.get-field f_gdObject this))))
        (jreturn (GDIndividualAnimationBehavior.jm_hasAnimationEnded_1 _current)))))
    (define/public (jm_resetFrameTime_1 _animation)
    (let ([_behavior JR.null])
      (let/ec jreturn
        (when (is-a? (JR.send _animation jm_getAnimationBehavior_0) (IndexedAnimationBehavior.jclassValue))
            (begin
            (set! _behavior (JR.send _animation jm_getAnimationBehavior_0))
            (JR.set-field! f_elapsedTime _behavior 0))))))
    (define/public (jm_pauseAnimation_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pausedFrame this (JR.send (JR.send this jm_getIndexedAnimationInterface_0) jm_getFrame_0))
        (JR.set-field! f_animationPaused this #t))))
    (define/public (jm_changeFrame_1 _frame)
    (let ()
      (let/ec jreturn
        (JR.send (JR.send this jm_getIndexedAnimationInterface_0) jm_setFrame_1 _frame)
        (JR.set-field! f_pausedFrame this _frame))))
    (define/public (jm_advanceSingleFrame_2 _delta _duration)
    (let ()
      (let/ec jreturn
        (when (not (= (JR.get-field f_timedAnimation this) (JR.get-field f_animation (JR.get-field f_gdObject this))))
            (begin
            (JR.set-field! f_timedAnimation this (JR.get-field f_animation (JR.get-field f_gdObject this)))
            (JR.set-field! f_singleFrameElapsed this 0)))
        (JR.set-field! f_singleFrameDuration this _duration)
        (when (and (and (not (JR.get-field f_animationPaused this)) (>= _duration 0)) (< (JR.get-field f_singleFrameElapsed this) _duration))
            (begin
            (JR.update! (JR.get-field f_singleFrameElapsed this) jold (JR.i64 (+ jold (JR.round JR.d2i (JR.i64 (* _delta (abs (JR.toDouble (JR.get-field f_timeScale (JR.get-field f_gdObject this)))))))))))))))
    (define/public (jm_singleFrameEnded_0)
    (let ()
      (let/ec jreturn
        (when (not (= (JR.get-field f_timedAnimation this) (JR.get-field f_animation (JR.get-field f_gdObject this))))
            (begin
            (jreturn #f)))
        (jreturn (and (>= (JR.get-field f_singleFrameDuration this) 0) (>= (JR.get-field f_singleFrameElapsed this) (JR.get-field f_singleFrameDuration this)))))))
    (define/public (jm_resetAnimation_0)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_pausedFrame this 0)
        (JR.set-field! f_timedAnimation this (JR.i32 (- 1)))
        (JR.send this jm_resetFrameTime_1 (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) (JR.get-field f_animation (JR.get-field f_gdObject this))))
        (JR.send (JR.get-field f_resetAnimationBehavior this) jm_resetAnimation_2 (JR.get-field f_indexedAnimationInterfaceArrayP this) (JR.get-field f_animation (JR.get-field f_gdObject this))))))
    (define/public (jm_animate_1 _timeDelta)
    (let ([_current JR.null][_clip JR.null])
      (let/ec jreturn
        (JR.send (JR.get-field f_velocityBehavior this) jm_reduce_3 (JR.get-field f_velocityInterface this) 30 100)
        (if (not (eq? (JR.get-field f_video (JR.get-field f_gdObject this)) (GDVideoTimeline.jstatic_EMPTY)))
            (begin
            (set! _clip (JR.get-field f_video (JR.get-field f_gdObject this)))
            (JR.send _clip jm_advance_1 _timeDelta)
            (JR.set-field! f_animation (JR.get-field f_gdObject this) (JR.send _clip jm_strip_0))
            (JR.send this jm_changeFrame_1 (JR.send _clip jm_offset_0)))
            (if (JR.get-field f_animationPaused this)
            (begin
            (set! _current (JR.send this jm_getIndexedAnimationInterface_0))
            (when (and (and (not (= (JR.send _current jm_getFrame_0) (JR.get-field f_pausedFrame this))) (>= (JR.get-field f_pausedFrame this) 0)) (< (JR.get-field f_pausedFrame this) (JR.send _current jm_getSize_0)))
                (begin
                (JR.send _current jm_setFrame_1 (JR.get-field f_pausedFrame this)))))
            (begin
            (JR.send (JR.send (JR.get-field f_dimensionalBehavior this) jm_getAnimationBehavior_0) jm_animate_3 (JR.get-field f_gdObject this) (JR.get-field f_initIndexedAnimationInterfaceArrayP this) _timeDelta))))
        (JR.send (JR.get-field f_primitiveDrawing this) jm_nextFrame_0))))
    (define/public (jm_updateRotation_1 _timeDelta)
    (let ()
      (let/ec jreturn
        (JR.send (JR.get-field f_dimensionalBehavior this) jm_updateRotation_2 this _timeDelta))))
    (define/public (jm_setScaleWidth_1 _value)
    (let ()
      (let/ec jreturn
        (JR.set-field! f_scaleX (JR.get-field f_gdObject this) _value)
        (JR.set-field! f_projectWidth this (and (JR.send (GDCameraProjection.jm_getInstance_0) jm_supportsWidthScale_0) (eq? (JR.get-field f_scalableProcessor this) (ScalableBaseProcessor.jm_getInstance_0))))
        (when (not (JR.get-field f_projectWidth this))
            (begin
            (JR.send this jm_setScalable_0)
            (JR.send this jm_updateGDObject_1 0)))
        (JR.send this jm_updateSize_0))))
    (define/public (jm_setScalable_0)
    (let ([_size JR.null][_index JR.null])
      (let/ec jreturn
        (JR.set-field! f_projectWidth this #f)
        (when (eq? (JR.get-field f_scalableProcessor this) (ScalableBaseProcessor.jm_getInstance_0))
            (begin
            (set! _size (JR.length (JR.get-field f_initIndexedAnimationInterfaceArrayP this)))
            (begin
                (set! _index 0)
                (let/ec jbreak (let jloop () (when (< _index _size)
                    (let/ec jcontinue
                (JR.send (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) _index) jm_setMaxScale_2 (JR.f32 5.0) (JR.f32 5.0)))
                    (set! _index (JR.i32 (+ _index 1))) (jloop)))))))
        (JR.set-field! f_scalableProcessor this (ScalableProcessor.jm_getInstance_0)))))
    (define/public (jm_isDestination_1 _gdGameLayer)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_AnimationFrameCount_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.send (JR.send this jm_getIndexedAnimationInterface_0) jm_getSize_0)))))
    (define/override (jm_paint_1 _graphics)
    (let ()
      (let/ec jreturn
        (JR.send this jm_paintView_4 _graphics (JR.get-field f_viewOriginX this) (JR.get-field f_viewOriginY this) #f))))
    (define/public (jm_paintView_4 _graphics _originX _originY _captured)
    (let ([_source JR.null][_mask JR.null][_width JR.null][_height JR.null][_x JR.null][_y JR.null][_clipX JR.null][_clipY JR.null][_clipWidth JR.null][_clipHeight JR.null][_projection JR.null][_saved JR.null])
      (let/ec jreturn
        (when (JR.get-field f_maskSource this)
            (begin
            (jreturn (void))))
        (set! _source (JR.get-field f_spriteMask this))
        (when (or (or (eq? _source this) (not (JR.get-field f_maskSource _source))) (not (= (JR.get-field f_assignment _source) (JR.get-field f_maskAssignment this))))
            (begin
            (JR.send this jm_paintContents_4 _graphics _originX _originY _captured)
            (jreturn (void))))
        (set! _mask (JR.get-field f_gdObject _source))
        (set! _width (JR.round JR.d2i (JR.i32 (* (JR.get-field f_width _mask) (abs (JR.get-field f_scaleX _mask))))))
        (set! _height (JR.round JR.d2i (JR.i32 (* (JR.get-field f_height _mask) (abs (JR.get-field f_scaleY _mask))))))
        (when (or (<= _width 0) (<= _height 0))
            (begin
            (jreturn (void))))
        (set! _x (JR.i32 (- (JR.i32 (- (JR.send _source jm_getXP_0) (if _captured _originX (JR.get-field f_viewOriginX _source)))) (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _width) (JR.get-field f_maskAnchorX _mask)))))))
        (set! _y (JR.i32 (- (JR.i32 (- (JR.send _source jm_getYP_0) (if _captured _originY (JR.get-field f_viewOriginY _source)))) (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.toDouble _height) (JR.get-field f_maskAnchorY _mask)))))))
        (set! _clipX (JR.send _graphics jm_getClipX_0))
        (set! _clipY (JR.send _graphics jm_getClipY_0))
        (set! _clipWidth (JR.send _graphics jm_getClipWidth_0))
        (set! _clipHeight (JR.send _graphics jm_getClipHeight_0))
        (set! _projection (GDCameraProjection.jm_getInstance_0))
        (set! _saved (JR.send _projection jm_clipViewport_5 _graphics _x _y _width _height))
        (dynamic-wind void (lambda () (begin
            (JR.send this jm_paintContents_4 _graphics _originX _originY _captured)))
            (lambda ()
            (JR.send _projection jm_restoreViewport_6 _graphics _saved _clipX _clipY _clipWidth _clipHeight))))))
    (define/public (jm_paintContents_4 _graphics _originX _originY _captured)
    (let ([_viewPosition JR.null][_x JR.null][_y JR.null][_zoom JR.null][_projection JR.null][_widthScale JR.null][_spriteGraphics JR.null][_palette JR.null][_fade JR.null][_previousAlpha JR.null][_width JR.null][_height JR.null][_left JR.null][_top JR.null][_clipWidth JR.null][_clipHeight JR.null][_saved JR.null][_transformed JR.null][_text JR.null][_textX JR.null][_textY JR.null][_image JR.null][_rgb JR.null][_opacity JR.null][_sx JR.null][_sy JR.null])
      (let/ec jreturn
        (when (not (JR.get-field f_sceneLayerVisible this))
            (begin
            (jreturn (void))))
        (when (not (= (JR.length (JR.get-field f_transition this)) 0))
            (begin
            (JR.send (vector-ref (JR.get-field f_transition this) 0) jm_paint_1 _graphics)
            (jreturn (void))))
        (when (not (eq? (JR.get-field f_lightMap this) (GDLightMap.jstatic_NONE)))
            (begin
            (JR.send (JR.get-field f_lightMap this) jm_paint_1 _graphics)
            (jreturn (void))))
        (when (not (eq? (JR.get-field f_chatBubble this) (GDChatBubble.jstatic_NONE)))
            (begin
            (JR.send (JR.get-field f_chatBubble this) jm_paint_2 _graphics this)
            (jreturn (void))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "paint" _e)))])
            (super jm_paintFirst_1 _graphics)
            (set! _viewPosition (JR.send this jm_getViewPosition_0))
            (set! _x (JR.i32 (- (JR.send _viewPosition jm_getX_0) _originX)))
            (set! _y (JR.i32 (- (JR.send _viewPosition jm_getY_0) _originY)))
            (when (not (eq? (JR.get-field f_strokeSurface this) (GDStrokeSurface.jstatic_EMPTY)))
                (begin
                (JR.send (JR.get-field f_strokeSurface this) jm_paint_3 _graphics _x _y)
                (jreturn (void))))
            (when (and (and (not _captured) (not (eq? (JR.get-field f_renderView this) (GDRenderView.jstatic_EMPTY)))) (JR.send (JR.get-field f_renderView this) jm_paint_5 _graphics _x _y (JR.get-field f_width (JR.get-field f_gdObject this)) (JR.get-field f_height (JR.get-field f_gdObject this))))
                (begin
                (jreturn (void))))
            (set! _zoom (if _captured 1.0 (JR.get-field f_viewZoom this)))
            (set! _projection (GDCameraProjection.jm_getInstance_0))
            (set! _widthScale (if (JR.get-field f_projectWidth this) (abs (JR.get-field f_scaleX (JR.get-field f_gdObject this))) (JR.f32 1.0)))
            (when (= _widthScale 0.0)
                (begin
                (jreturn (void))))
            (set! _spriteGraphics (if (= _widthScale (JR.f32 1.0)) _graphics (JR.send _projection jm_scaleWidth_3 _graphics _widthScale _x)))
            (if (JR.get-field f_mirrored this)
                (begin
                (JR.send _projection jm_reflect_4 _graphics _zoom _y (JR.get-field f_height (JR.get-field f_gdObject this))))
                (when (not (= _zoom 1.0))
                (begin
                (JR.send _projection jm_transform_2 _graphics _zoom))))
            (when (not (= (JR.get-field f_sliderAngle this) 0))
                (begin
                (JR.send _projection jm_rotateSlider_5 _graphics _zoom (JR.get-field f_sliderAngle this) (JR.i32 (+ _x (JR.idiv (JR.i32 (- (JR.send this jm_getX2_0) (JR.send this jm_getXP_0))) 2))) (JR.i32 (+ _y (JR.idiv (JR.i32 (- (JR.send this jm_getY2_0) (JR.send this jm_getYP_0))) 2))))))
            (set! _palette (JR.get-field f_recolorizer this))
            (set! _fade (and (< (JR.get-field f_opacity (JR.get-field f_gdObject this)) 255) (if (eq? _palette (GDRecolorizer.jstatic_EMPTY)) (= (JR.length (JR.get-field f_worldImage this)) 0) (or (JR.get-field f_tiledImage this) (> (JR.length (JR.get-field f_panelMargins this)) 0)))))
            (set! _previousAlpha (if _fade (JR.send _projection jm_beginOpacity_2 _graphics (max (JR.f32 0.0) (JR.f32 (JR.fdiv (JR.get-field f_opacity (JR.get-field f_gdObject this)) (JR.f32 255.0))))) (JR.f32 1.0)))
            (dynamic-wind void (lambda () (begin
                (when (not (eq? (JR.get-field f_field this) (GDMarchingField.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_field this) jm_paintFill_1 _graphics)))
                (when (and (not (eq? (JR.get-field f_fieldMask this) (GDMarchingField.jstatic_EMPTY))) (> (JR.length (JR.get-field f_worldImage this)) 0))
                    (begin
                    (JR.send (JR.get-field f_fieldMask this) jm_paint_4 _spriteGraphics (vector-ref (JR.get-field f_worldImage this) 0) _x _y)
                    (jreturn (void))))
                (when (not (= (JR.length (JR.get-field f_emitters this)) 0))
                    (begin
                    (JR.send (vector-ref (JR.get-field f_emitters this) 0) jm_paint_3 _graphics _x _y)
                    (jreturn (void))))
                (when (not (eq? (JR.get-field f_pathOverlay this) (GDPathMotion.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_pathOverlay this) jm_paint_4 this _graphics _x _y)))
                (when (not (eq? (JR.get-field f_viewControl this) (GDViewControl.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_viewControl this) jm_paint_3 _graphics _x _y)
                    (jreturn (void))))
                (when (not (eq? (JR.get-field f_dialogueBox this) (GDDialogueBox.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_dialogueBox this) jm_paint_5 _graphics _x _y (JR.get-field f_width (JR.get-field f_gdObject this)) (JR.get-field f_height (JR.get-field f_gdObject this)))
                    (jreturn (void))))
                (when (not (eq? (JR.get-field f_gameOverDialog this) (GDGameOverDialog.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_gameOverDialog this) jm_paint_5 _graphics _x _y (JR.get-field f_width (JR.get-field f_gdObject this)) (JR.get-field f_height (JR.get-field f_gdObject this)))
                    (jreturn (void))))
                (when (not (eq? (JR.get-field f_questPanel this) (GDQuestUI_Panel.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_questPanel this) jm_paint_3 _graphics _x _y)
                    (jreturn (void))))
                (when (not (eq? (JR.get-field f_characterSelector this) (GDCharacterSelector.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_characterSelector this) jm_paint_3 _graphics _x _y)
                    (jreturn (void))))
                (when (not (eq? (JR.get-field f_weaponHud this) (GDWeaponHud.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_weaponHud this) jm_paint_4 _graphics _x _y (JR.currentTimeMillis))
                    (jreturn (void))))
                (when (> (JR.length (JR.get-field f_gamepadTester this)) 0)
                    (begin
                    (JR.send (vector-ref (JR.get-field f_gamepadTester this) 0) jm_paint_4 _graphics this _x _y)
                    (jreturn (void))))
                (when (not (eq? (JR.get-field f_upgradePicker this) (GDUpgradePicker.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_upgradePicker this) jm_paint_5 _graphics _x _y (JR.get-field f_width (JR.get-field f_gdObject this)) (JR.get-field f_height (JR.get-field f_gdObject this)))
                    (jreturn (void))))
                (when (not (eq? (JR.get-field f_abilities this) (GDAbilityBar.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_abilities this) jm_paint_3 _graphics _x _y)
                    (jreturn (void))))
                (when (and (not (eq? (JR.get-field f_buttonEffect this) (GDButtonEffect.jstatic_EMPTY))) (JR.send (JR.get-field f_buttonEffect this) jm_paint_3 _graphics _x _y))
                    (begin
                    (jreturn (void))))
                (when (not (eq? (JR.get-field f_scrollView this) (GDScrollView.jstatic_EMPTY)))
                    (begin
                    (JR.send (JR.get-field f_scrollView this) jm_paint_3 _graphics _x _y)
                    (jreturn (void))))
                (if (and (not (eq? (JR.get-field f_styledText this) (GDRichText.jstatic_NONE))) (JR.send (JR.get-field f_styledText this) jm_paint_4 _graphics this _x _y))
                    (begin
                    (JR.send (JR.get-field f_primitiveDrawing this) jm_paintXY_3 _graphics _x _y))
                    (if (or (> (JR.length (JR.get-field f_worldImage this)) 0) (not (eq? _palette (GDRecolorizer.jstatic_EMPTY))))
                    (begin
                    (set! _image (if (eq? _palette (GDRecolorizer.jstatic_EMPTY)) (vector-ref (JR.get-field f_worldImage this) 0) (JR.send _palette jm_frame_2 (JR.get-field f_animation (JR.get-field f_gdObject this)) (JR.send (JR.send this jm_getIndexedAnimationInterface_0) jm_getFrame_0))))
                    (if (JR.get-field f_pathFrame this)
                        (begin
                        (set! _sx (abs (JR.get-field f_scaleX (JR.get-field f_gdObject this))))
                        (set! _sy (abs (JR.get-field f_scaleY (JR.get-field f_gdObject this))))
                        (JR.send _image jm_draw_6 _graphics (JR.i32 (- _x (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.get-field f_pathOriginX this) _sx))))) (JR.i32 (- _y (JR.castIntegral 'INT (JR.round JR.d2l (* (JR.get-field f_pathOriginY this) _sy))))) (JR.send (JR.get-field f_gdObject this) jm_Angle_0) (JR.round JR.d2i (JR.f32 (* (JR.get-field f_width (JR.get-field f_gdObject this)) _sx))) (JR.round JR.d2i (JR.f32 (* (JR.get-field f_height (JR.get-field f_gdObject this)) _sy)))))
                        (if (> (JR.length (JR.get-field f_panelMargins this)) 0)
                        (begin
                        (JR.send _image jm_panel_7 _graphics _x _y (JR.get-field f_width (JR.get-field f_gdObject this)) (JR.get-field f_height (JR.get-field f_gdObject this)) (JR.get-field f_panelMargins this) (JR.get-field f_panelTiled this)))
                        (if (JR.get-field f_tiledImage this)
                        (begin
                        (JR.send _image jm_tile_8 _graphics _x _y (JR.get-field f_width (JR.get-field f_gdObject this)) (JR.get-field f_height (JR.get-field f_gdObject this)) (JR.castIntegral 'INT (floor (JR.get-field f_textureOffsetX this))) (JR.castIntegral 'INT (floor (JR.get-field f_textureOffsetY this))) (JR.castIntegral 'INT (JR.get-field f_opacity (JR.get-field f_gdObject this)))))
                        (begin
                        (set! _rgb (if (eq? (JR.get-field f_basicColor (JR.get-field f_gdObject this)) (JR.get-field f_NULL_COLOR (BasicColorFactory.jm_getInstance_0))) #xffffff (bitwise-and (JR.valueCall (JR.get-field f_basicColor (JR.get-field f_gdObject this)) 'jm_intValue_0) #xffffff)))
                        (set! _opacity (max 0 (min 255 (JR.castIntegral 'INT (JR.get-field f_opacity (JR.get-field f_gdObject this))))))
                        (if (and (and (and (and (and (and (and (eq? (JR.get-field f_worldImage this) (JR.get-field f_sharedFrame (JR.get-field f_gdObject this))) (> (JR.length (JR.get-field f_worldImage this)) 0)) (eq? _palette (GDRecolorizer.jstatic_EMPTY))) (= _rgb #xffffff)) (= _opacity 255)) (= (JR.send (JR.get-field f_gdObject this) jm_Angle_0) 0)) (= (JR.get-field f_width (JR.get-field f_gdObject this)) (JR.send (JR.send _image jm_getSource_0) jm_getWidth_0))) (= (JR.get-field f_height (JR.get-field f_gdObject this)) (JR.send (JR.send _image jm_getSource_0) jm_getHeight_0)))
                            (begin
                            (JR.send _graphics jm_drawImage_4 (JR.send _image jm_getSource_0) _x _y (JR.bitor (Graphics.jstatic_LEFT) (Graphics.jstatic_TOP))))
                            (begin
                            (JR.send _image jm_draw_7 _graphics (JR.i32 (- _x (JR.send (JR.get-field f_skeleton this) jm_offsetX_1 (JR.get-field f_width (JR.get-field f_gdObject this))))) (JR.i32 (- _y (JR.send (JR.get-field f_skeleton this) jm_offsetY_1 (JR.get-field f_height (JR.get-field f_gdObject this))))) (JR.send (JR.get-field f_gdObject this) jm_Angle_0) (JR.get-field f_width (JR.get-field f_gdObject this)) (JR.get-field f_height (JR.get-field f_gdObject this)) (bitwise-ior (JR.i32 (arithmetic-shift _opacity (bitwise-and 24 31))) _rgb)))))))))
                    (if (eq? (JR.get-field f_bitmapText this) (GDBitmapText.jstatic_EMPTY))
                    (begin
                    (if (JR.get-field f_centeredTextBox this)
                        (begin
                        (set! _text (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) 0))
                        (set! _textX (JR.i32 (+ _x (JR.idiv (JR.i32 (- (JR.get-field f_width (JR.get-field f_gdObject this)) (JR.send _text jm_getWidth_0))) 2))))
                        (set! _textY (JR.i32 (- _y (JR.idiv (JR.send _text jm_getFontHeight_0) 2))))
                        (JR.send (vector-ref (JR.get-field f_indexedAnimationInterfaceArrayP this) (JR.get-field f_animation (JR.get-field f_gdObject this))) jm_paintXY_3 _spriteGraphics _textX _textY))
                        (if (> (JR.get-field f_spriteRasterWidth this) 0)
                        (begin
                        (set! _width (JR.get-field f_width (JR.get-field f_gdObject this)))
                        (set! _height (JR.get-field f_height (JR.get-field f_gdObject this)))
                        (set! _left (JR.send _spriteGraphics jm_getClipX_0))
                        (set! _top (JR.send _spriteGraphics jm_getClipY_0))
                        (set! _clipWidth (JR.send _spriteGraphics jm_getClipWidth_0))
                        (set! _clipHeight (JR.send _spriteGraphics jm_getClipHeight_0))
                        (set! _saved (JR.send _projection jm_clipViewport_5 _spriteGraphics _x _y _width _height))
                        (dynamic-wind void (lambda () (begin
                            (set! _transformed (JR.send _projection jm_viewport_5 _spriteGraphics _x _y (JR.f32 (JR.fdiv (JR.f32 _width) (JR.f32 (JR.get-field f_spriteRasterWidth this)))) (JR.f32 (JR.fdiv (JR.f32 _height) (JR.f32 (JR.get-field f_spriteRasterHeight this))))))
                            (JR.send (vector-ref (JR.get-field f_indexedAnimationInterfaceArrayP this) (JR.get-field f_animation (JR.get-field f_gdObject this))) jm_paintXY_3 _spriteGraphics (if _transformed 0 _x) (if _transformed 0 _y))))
                            (lambda ()
                            (JR.send _projection jm_restoreViewport_6 _spriteGraphics _saved _left _top _clipWidth _clipHeight))))
                        (begin
                        (JR.send (vector-ref (JR.get-field f_indexedAnimationInterfaceArrayP this) (JR.get-field f_animation (JR.get-field f_gdObject this))) jm_paintXY_3 _spriteGraphics _x _y))))
                    (JR.send (JR.get-field f_primitiveDrawing this) jm_paintXY_3 _graphics _x _y))
                    (when (> (JR.get-field f_opacity (JR.get-field f_gdObject this)) 0)
                    (begin
                    (JR.send (JR.get-field f_bitmapText this) jm_paint_3 _graphics _x _y))))))))
                (lambda ()
                (when _fade
                    (begin
                    (JR.send _projection jm_endOpacity_2 _graphics _previousAlpha)))
                (when (or (or (not (= (JR.get-field f_sliderAngle this) 0)) (JR.get-field f_mirrored this)) (not (= _zoom 1.0)))
                    (begin
                    (JR.send _projection jm_transform_2 _graphics 1.0)))))
            (when (not (eq? (JR.get-field f_titleMenu this) (GDTitleMenu.jstatic_EMPTY)))
                (begin
                (JR.send (JR.get-field f_titleMenu this) jm_paint_3 _graphics _x _y)))
            (when (not (eq? (JR.get-field f_dialog this) (GDSettingsDialog.jstatic_EMPTY)))
                (begin
                (JR.send (JR.get-field f_dialog this) jm_paint_3 _graphics _x _y)))
            (when (not (eq? (JR.get-field f_shop this) (GDShopDialog.jstatic_EMPTY)))
                (begin
                (JR.send (JR.get-field f_shop this) jm_paint_3 _graphics _x _y)))
            (when (not (= (string-length (JR.get-field f_floatingLabel this)) 0))
                (begin
                (GDShopDialog.jm_paintNotice_4 _graphics _x _y (JR.get-field f_floatingLabel this))))
            (when (not (eq? (JR.get-field f_selector this) (GDLevelSelector.jstatic_NONE)))
                (begin
                (JR.send (JR.get-field f_selector this) jm_paint_3 _graphics _x _y)))
            (when (not (eq? (JR.get-field f_minimap this) (GDMinimap.jstatic_NONE)))
                (begin
                (JR.send (JR.get-field f_minimap this) jm_paint_3 _graphics _x _y)))
            (when (and (and (and (not _captured) (not (AndroidUtil.jm_isAndroid_0))) (eq? (JR.get-field f_bitmapText this) (GDBitmapText.jstatic_EMPTY))) (= (JR.length (JR.get-field f_worldImage this)) 0))
                (begin
                (JR.send this jm_paintDebug_1 _graphics)))))))
    (define/override (jm_paintThreed_1 _graphics)
    (let ([_viewPosition JR.null][_x JR.null][_y JR.null][_z JR.null])
      (let/ec jreturn
        (when (not (JR.get-field f_sceneLayerVisible this))
            (begin
            (jreturn (void))))
        (with-handlers ([(lambda (jerror) (JR.catches? jerror "Exception")) (lambda (jerror) (let ([_e (JR.caughtThrowable jerror)])
            (JR.send (JR.get-field f_logUtil this) jm_put_4 (JR.get-field f_EXCEPTION (JR.get-field f_commonStrings this)) this "paintThreed" _e)))])
            (set! _viewPosition (JR.send this jm_getViewPosition_0))
            (set! _x (JR.i32 (- (JR.send _viewPosition jm_getX_0) (JR.get-field f_viewOriginX this))))
            (set! _y (JR.i32 (- (JR.send _viewPosition jm_getY_0) (JR.get-field f_viewOriginY this))))
            (set! _z (JR.send _viewPosition jm_getZ_0))
            (JR.send (vector-ref (JR.get-field f_indexedAnimationInterfaceArrayP this) (JR.get-field f_animation (JR.get-field f_gdObject this))) jm_paintThreedXYZ_4 _graphics _x _y _z)
            (JR.send (JR.get-field f_primitiveDrawing this) jm_paintThreedXYZ_4 _graphics _x _y _z)))))
    (define/public (jm_paintPoints_1 _graphics)
    (let ()
      (let/ec jreturn (void))))
    (define/public (jm_paintAngle_2 _angle _graphics)
    (let ([_adjustedAngle JR.null])
      (let/ec jreturn
        (set! _adjustedAngle _angle))))
    (define/override (jm_paintDebug_1 _graphics)
    (let ()
      (let/ec jreturn
        (when (not (JR.get-field f_sceneLayerVisible this))
            (begin
            (jreturn (void))))
        (super jm_paintDebug_1 _graphics)
        (JR.send (JR.send this jm_getCollidableInferface_0) jm_paint_2 this _graphics))))
    (define/public (jm_setBasicColor_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) 0) jm_setBasicColorP_1 _basicColor))))
    (define/public (jm_setBackgroundBasicColor_1 _basicColor)
    (let ()
      (let/ec jreturn
        (JR.send (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) 0) jm_setBackgroundBasicColorP_1 _basicColor))))
    (define/public (jm_setText_1 jp1)
      (cond
        [(and (exact-integer? jp1))
         ((lambda (_value)
    (let ()
      (let/ec jreturn
        (JR.send this jm_setText_1 (JR.str _value))))) jp1)]
        [else
         ((lambda (_text)
    (let ([_textInterface JR.null])
      (let/ec jreturn
        (set! _textInterface (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) 0))
        (if (JR.null? _text)
            (begin
            (JR.send _textInterface jm_setTextWithOnMeasure_2 (JR.get-field f_EMPTY_STRING (JR.get-field f_stringUtil this)) (JR.get-field f_textChangeListener this)))
            (begin
            (JR.send _textInterface jm_setTextWithOnMeasure_2 _text (JR.get-field f_textChangeListener this))))))) jp1)]))
    (define/public (jm_onMeasure_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_Text_0)
    (let ([_textInterface JR.null])
      (let/ec jreturn
        (when (JR.get-field f_textEntryActive this)
            (begin
            (jreturn (JR.get-field f_textEntryValue this))))
        (set! _textInterface (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) 0))
        (jreturn (JR.send _textInterface jm_getText_0)))))
    (define/public (jm_getDimensionalBehavior_0)
    (let ()
      (let/ec jreturn
        (jreturn (JR.get-field f_dimensionalBehavior this)))))
    (define/public (jm_setValue_1 _value)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/public (jm_Value_0)
    (let ()
      (let/ec jreturn
        (raise (JR.newException "RuntimeException")))))
    (define/override (jm_toStringAppend_1 _stringBuffer)
    (let ()
      (let/ec jreturn
        (super jm_toStringAppend_1 _stringBuffer)
        (when (not (JR.null? (JR.get-field f_dimensionalBehavior this)))
            (begin
            (JR.toString (JR.send (JR.get-field f_dimensionalBehavior this) jm_getAnimationBehavior_0))))
        (JR.send _stringBuffer jm_append_1 (JR.send (JR.get-field f_gdObject this) jm_toString_0)))))
    (define/override (jm_toString_0)
    (let ([_stringBuffer JR.null])
      (let/ec jreturn
        (set! _stringBuffer (StringMaker.jnew_0))
        (JR.send this jm_toStringAppend_1 _stringBuffer)
        (jreturn (JR.send _stringBuffer jm_toString_0)))))))
(define (GDGameLayer.jclassValue) GDGameLayer%)
(JR.registerType "GDGameLayer" GDGameLayer%)

(JR.registerClass! GDGameLayer% MultiPlayerGameLayer% #f)

(define GDGameLayer.jcell_HACK_ANIMATION_NAME 'jnone)
(define (GDGameLayer.jstatic_HACK_ANIMATION_NAME)
  (when (eq? GDGameLayer.jcell_HACK_ANIMATION_NAME 'jnone) (set! GDGameLayer.jcell_HACK_ANIMATION_NAME "ttack"))
  GDGameLayer.jcell_HACK_ANIMATION_NAME)
(define (GDGameLayer.jsetstatic_HACK_ANIMATION_NAME value)
  (JR.clinitChain MultiPlayerGameLayer%) (set! GDGameLayer.jcell_HACK_ANIMATION_NAME value))

(define GDGameLayer.jcell_NO_TILE_SURFACES 'jnone)
(define (GDGameLayer.jstatic_NO_TILE_SURFACES)
  (JR.clinitChain MultiPlayerGameLayer%)
  (when (eq? GDGameLayer.jcell_NO_TILE_SURFACES 'jnone) (set! GDGameLayer.jcell_NO_TILE_SURFACES (JR.newTypedArray #\I 0 0)))
  GDGameLayer.jcell_NO_TILE_SURFACES)
(define (GDGameLayer.jsetstatic_NO_TILE_SURFACES value)
  (JR.clinitChain MultiPlayerGameLayer%) (set! GDGameLayer.jcell_NO_TILE_SURFACES value))

(define GDGameLayer.jcell_NO_WORLD_IMAGE 'jnone)
(define (GDGameLayer.jstatic_NO_WORLD_IMAGE)
  (JR.clinitChain MultiPlayerGameLayer%)
  (when (eq? GDGameLayer.jcell_NO_WORLD_IMAGE 'jnone) (set! GDGameLayer.jcell_NO_WORLD_IMAGE (JR.newArray JR.null 0)))
  GDGameLayer.jcell_NO_WORLD_IMAGE)
(define (GDGameLayer.jsetstatic_NO_WORLD_IMAGE value)
  (JR.clinitChain MultiPlayerGameLayer%) (set! GDGameLayer.jcell_NO_WORLD_IMAGE value))

(define GDGameLayer.jcell_SHARED_FRAME_FACTORY 'jnone)
(define (GDGameLayer.jstatic_SHARED_FRAME_FACTORY)
  (JR.clinitChain MultiPlayerGameLayer%)
  (when (eq? GDGameLayer.jcell_SHARED_FRAME_FACTORY 'jnone) (set! GDGameLayer.jcell_SHARED_FRAME_FACTORY (vector (NullRotationAnimationFactory.jm_getFactoryInstance_0))))
  GDGameLayer.jcell_SHARED_FRAME_FACTORY)
(define (GDGameLayer.jsetstatic_SHARED_FRAME_FACTORY value)
  (JR.clinitChain MultiPlayerGameLayer%) (set! GDGameLayer.jcell_SHARED_FRAME_FACTORY value))

(define GDGameLayer.jcell_NO_EMITTERS 'jnone)
(define (GDGameLayer.jstatic_NO_EMITTERS)
  (JR.clinitChain MultiPlayerGameLayer%)
  (when (eq? GDGameLayer.jcell_NO_EMITTERS 'jnone) (set! GDGameLayer.jcell_NO_EMITTERS (JR.newArray JR.null 0)))
  GDGameLayer.jcell_NO_EMITTERS)
(define (GDGameLayer.jsetstatic_NO_EMITTERS value)
  (JR.clinitChain MultiPlayerGameLayer%) (set! GDGameLayer.jcell_NO_EMITTERS value))

(define GDGameLayer.jcell_MAX_ANDROID_SPRITE_EDGE 'jnone)
(define (GDGameLayer.jstatic_MAX_ANDROID_SPRITE_EDGE)
  (when (eq? GDGameLayer.jcell_MAX_ANDROID_SPRITE_EDGE 'jnone) (set! GDGameLayer.jcell_MAX_ANDROID_SPRITE_EDGE 2048))
  GDGameLayer.jcell_MAX_ANDROID_SPRITE_EDGE)
(define (GDGameLayer.jsetstatic_MAX_ANDROID_SPRITE_EDGE value)
  (JR.clinitChain MultiPlayerGameLayer%) (set! GDGameLayer.jcell_MAX_ANDROID_SPRITE_EDGE value))

(define (GDGameLayer.jinit_16 this _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _velocityInterface _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _viewPosition _gdObject _animationBehavior _rotationAdjustment)
  (MultiPlayerGameLayer.jinit_5 this _remoteInfo _groupInterface _gdName _layerInfo _viewPosition)
    (set-field! f_stringUtil this (StringUtil.jm_getInstance_0))
    (set-field! f_frameUtil this (FrameUtil.jm_getInstance_0))
    (set-field! f_scaleFactorFactory this (ScaleFactorFactory.jm_getInstance_0))
    (set-field! f_SCALE_FACTOR this (JR.get-field f_DEFAULT_SCALE_FACTOR (JR.get-field f_scaleFactorFactory this)))
    (set-field! f_SCALE_FACTOR2 this (JR.i32 (* (JR.get-field f_SCALE_FACTOR this) 2)))
    (set-field! f_quarterWidth this (JR.i32 (- (arithmetic-shift (JR.send this jm_getHalfWidth_0) (- (bitwise-and 1 31))) 1)))
    (set-field! f_quarterHeight this (JR.i32 (- (arithmetic-shift (JR.send this jm_getHalfHeight_0) (- (bitwise-and 1 31))) 1)))
    
    
    (set-field! f_indexedAnimationInterfaceArrayP this (NullIndexedAnimationFactory.jstatic_NULL_INDEXED_ANIMATION_ARRAY))
    
    
    
    
    
    
    
    
    
    (set-field! f_linkedGDGameLayerList this (BasicArrayListD.jnew_0))
    (set-field! f_tileSurfaces this (GDGameLayer.jstatic_NO_TILE_SURFACES))
    (set-field! f_spriteMask this this)
    
    
    
    (set-field! f_bitmapText this (GDBitmapText.jstatic_EMPTY))
    (set-field! f_rectanglePath this (GDRectanglePath.jstatic_EMPTY))
    (set-field! f_strokeSurface this (GDStrokeSurface.jstatic_EMPTY))
    (set-field! f_abilities this (GDAbilityBar.jstatic_EMPTY))
    
    (set-field! f_viewControl this (GDViewControl.jstatic_EMPTY))
    (set-field! f_field this (GDMarchingField.jstatic_EMPTY))
    (set-field! f_fieldMask this (GDMarchingField.jstatic_EMPTY))
    
    
    (set-field! f_scrollView this (GDScrollView.jstatic_EMPTY))
    (set-field! f_buttonEffect this (GDButtonEffect.jstatic_EMPTY))
    (set-field! f_styledText this (GDRichText.jstatic_NONE))
    (set-field! f_pathOverlay this (GDPathMotion.jstatic_EMPTY))
    (set-field! f_emitters this (GDGameLayer.jstatic_NO_EMITTERS))
    
    
    
    
    (set-field! f_panelMargins this (JR.newTypedArray #\I 0 0))
    
    
    
    (set-field! f_worldImage this (GDGameLayer.jstatic_NO_WORLD_IMAGE))
    (set-field! f_recolorizer this (GDRecolorizer.jstatic_EMPTY))
    (set-field! f_skeleton this (GDSkeletalSprite.jstatic_EMPTY))
    (set-field! f_tiledScene this (GDTiledScene.jstatic_EMPTY))
    (set-field! f_grid this (GDMutableGrid.jstatic_EMPTY))
    
    
    
    
    
    
    
    
    
    
    (set-field! f_renderView this (GDRenderView.jstatic_EMPTY))
    (set-field! f_lightMap this (GDLightMap.jstatic_NONE))
    (set-field! f_selector this (GDLevelSelector.jstatic_NONE))
    (set-field! f_minimap this (GDMinimap.jstatic_NONE))
    (set-field! f_chatBubble this (GDChatBubble.jstatic_NONE))
    
    (set-field! f_viewZoom this 1.0)
    
    
    
    (set-field! f_titleMenu this (GDTitleMenu.jstatic_EMPTY))
    (set-field! f_upgradePicker this (GDUpgradePicker.jstatic_EMPTY))
    (set-field! f_gamepadTester this (GDGamepadTester.jstatic_NONE))
    (set-field! f_weaponHud this (GDWeaponHud.jstatic_EMPTY))
    (set-field! f_characterSelector this (GDCharacterSelector.jstatic_EMPTY))
    (set-field! f_questPanel this (GDQuestUI_Panel.jstatic_EMPTY))
    (set-field! f_gameOverDialog this (GDGameOverDialog.jstatic_EMPTY))
    (set-field! f_dialogueBox this (GDDialogueBox.jstatic_EMPTY))
    (set-field! f_transition this (GDFlashTransition.jstatic_NONE))
    (set-field! f_dialog this (GDSettingsDialog.jstatic_EMPTY))
    (set-field! f_shop this (GDShopDialog.jstatic_EMPTY))
    (set-field! f_floatingLabel this "")
    (set-field! f_sceneLayerVisible this #t)
    
    
    (set-field! f_scalableProcessor this (ScalableBaseProcessor.jm_getInstance_0))
    (set-field! f_moveProcessor this (GDGameLayer_MoveProcessor.jnew_2 this this))
    (set-field! f_processor this (JR.get-field f_moveProcessor this))
    (set-field! f_velocityBehavior this (DragVelocityBehavior.jstatic_instance))
    
    (set-field! f_textChangeListener this (GDGameLayer_GDTextChangeListener.jnew_2 this this))
    
    
    
    (set-field! f_timedAnimation this (JR.i32 (- 1)))
    
    
    
    
    
    (set-field! f_textEntryValue this "")
    (let ([_factories JR.null][_size JR.null][_spriteProjection JR.null][_rasterLimit JR.null][_targetWidth JR.null][_targetHeight JR.null][_longestSide JR.null][_animationName JR.null][_scaleProperties JR.null][_index JR.null][_animation JR.null][_dimensionalBehavior JR.null])
      (let/ec jreturn
        (void)
        (JR.set-field! f_primitiveDrawing this _primitiveDrawing)
        (JR.set-field! f_gameLayerList this _gameLayerList)
        (JR.set-field! f_gameLayerDestroyedList this _gameLayerDestroyedList)
        (JR.set-field! f_behaviorList this _behaviorList)
        (JR.set-field! f_gdObject this _gdObject)
        (JR.set-field! f_animationPaused this #f)
        (JR.set-field! f_projectWidth this #f)
        (JR.set-field! f_velocityInterface this _velocityInterface)
        (JR.send this jm_initPositionXYZ_3 (JR.get-field f_xP (JR.get-field f_gdObject this)) (JR.get-field f_yP (JR.get-field f_gdObject this)) (JR.get-field f_zOrder (JR.get-field f_gdObject this)))
        (JR.send this jm_initPosition_0)
        (JR.set-field! f_worldImage this (JR.get-field f_sharedFrame _gdObject))
        (set! _factories (if (= (JR.length (JR.get-field f_worldImage this)) 0) _animationInterfaceFactoryInterfaceArray (GDGameLayer.jstatic_SHARED_FRAME_FACTORY)))
        (set! _size (JR.length _factories))
        (set! _spriteProjection (GDCameraProjection.jm_getInstance_0))
        (set! _rasterLimit (if (AndroidUtil.jm_isAndroid_0) (GDGameLayer.jstatic_MAX_ANDROID_SPRITE_EDGE) (Integer.jstatic_MAX_VALUE)))
        (set! _targetWidth (JR.send (JR.get-field f_gdObject this) jm_Width_1 (NullGraphics.jstatic_NULL_GRAPHICS)))
        (set! _targetHeight (JR.send (JR.get-field f_gdObject this) jm_Height_1 (NullGraphics.jstatic_NULL_GRAPHICS)))
        (set! _longestSide (max _targetWidth _targetHeight))
        (if (and (and (> _longestSide _rasterLimit) (> _targetWidth 0)) (> _targetHeight 0))
            (begin
            (JR.set-field! f_spriteRasterWidth this (max 1 (JR.castIntegral 'INT (JR.ldiv (JR.i64 (* (JR.castIntegral 'LONG _targetWidth) _rasterLimit)) _longestSide))))
            (JR.set-field! f_spriteRasterHeight this (max 1 (JR.castIntegral 'INT (JR.ldiv (JR.i64 (* (JR.castIntegral 'LONG _targetHeight) _rasterLimit)) _longestSide)))))
            (begin
            (JR.set-field! f_spriteRasterWidth this 0)
            (JR.set-field! f_spriteRasterHeight this 0)))
        (begin
            (set! _index 0)
            (let/ec jbreak (let jloop () (when (< _index _size)
                (let/ec jcontinue
            (set! _animationName (JR.send (JR.get-field f_gdObject this) jm_getAnimationFromIndex_1 _index))
            (set! _scaleProperties (ScaleProperties.jnew_0))
            (JR.set-field! f_scaleX _scaleProperties (JR.f32 (* (JR.get-field f_initScaleX (JR.get-field f_gdObject this)) (JR.get-field f_customScale (JR.get-field f_gdObject this)))))
            (JR.set-field! f_scaleY _scaleProperties (JR.f32 (* (JR.get-field f_initScaleY (JR.get-field f_gdObject this)) (JR.get-field f_customScale (JR.get-field f_gdObject this)))))
            (JR.set-field! f_scaleWidth _scaleProperties (if (> (JR.get-field f_spriteRasterWidth this) 0) (JR.get-field f_spriteRasterWidth this) _targetWidth))
            (JR.set-field! f_scaleHeight _scaleProperties (if (> (JR.get-field f_spriteRasterHeight this) 0) (JR.get-field f_spriteRasterHeight this) _targetHeight))
            (when (and (and (= (JR.get-field f_spriteRasterWidth this) 0) (not (eq? _animationName (JR.get-field f_EMPTY_STRING (StringUtil.jm_getInstance_0))))) (>= (JR.indexOf _animationName (GDGameLayer.jstatic_HACK_ANIMATION_NAME)) 0))
                (begin
                (JR.set-field! f_shouldScale _scaleProperties #t)))
            (when (not (is-a? (vector-ref _factories _index) (CustomTextBoxIndexedAnimationFactory.jclassValue)))
                (begin
                (JR.send (vector-ref _factories _index) jm_setInitialScale_1 _scaleProperties))))
                (set! _index (JR.i32 (+ _index 1))) (jloop)))))
        (JR.set-field! f_initIndexedAnimationInterfaceArrayP this (JR.send _animationBehavior jm_init_2 (JR.get-field f_gdObject this) _factories))
        (let/ec jbreak (JR.forEach (JR.get-field f_initIndexedAnimationInterfaceArrayP this) (lambda (_animation)
                (let/ec jcontinue
            (JR.send _spriteProjection jm_prepareSprite_1 _animation)))))
        (JR.send this jm_setIndexedAnimationInterfaceArray_1 (JR.get-field f_initIndexedAnimationInterfaceArrayP this))
        (if (and (>= (JR.send (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) 0) jm_getSize_0) 90) _rotationAdjustment)
            (begin
            (JR.set-field! f_resetAnimationBehavior this (ResetRotationAnimationBehavior.jm_getInstance_0)))
            (begin
            (JR.set-field! f_resetAnimationBehavior this (ResetAnimationBehavior.jm_getInstance_0))))
        (JR.send _animationBehavior jm_add_1 this)
        (set! _dimensionalBehavior JR.null)
        (if (and (> (JR.length (JR.get-field f_initIndexedAnimationInterfaceArrayP this)) 0) (JR.send (vector-ref (JR.get-field f_initIndexedAnimationInterfaceArrayP this) 0) jm_isThreed_0))
            (begin
            (set! _dimensionalBehavior (GDThreedBehavior.jnew_2 _animationBehavior (JR.get-field f_initIndexedAnimationInterfaceArrayP this))))
            (begin
            (set! _dimensionalBehavior (GDTwodBehavior.jnew_1 _animationBehavior))))
        (JR.set-field! f_dimensionalBehavior this _dimensionalBehavior)
        (JR.set-field! f_combatBaseBehaviorP this (CombatBaseBehavior.jnew_2 (DamageableBaseBehavior.jm_getInstance_0) (GDDestroyableSimpleBehavior.jnew_1 this)))
        (JR.send (JR.get-field f_dimensionalBehavior this) jm_reset_2 this _gdObject)
        (JR.set-field! f_rectangleArrayOfArrays this _rectangleArrayOfArrays))))
(define (GDGameLayer.jnew_16 _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _velocityInterface _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _viewPosition _gdObject _animationBehavior _rotationAdjustment)
  (JR.clinitChain MultiPlayerGameLayer%)
  (define this (new GDGameLayer% [jclass "GDGameLayer"]))
  (GDGameLayer.jinit_16 this _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _velocityInterface _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _viewPosition _gdObject _animationBehavior _rotationAdjustment)
  this)

(define (GDGameLayer.jm_rectangleCoordinate_2 _owners _property)
  (JR.clinitChain MultiPlayerGameLayer%)
    (let ([_owner JR.null])
      (let/ec jreturn
        (when (= (JR.send _owners jm_size_0) 0)
            (begin
            (jreturn 0)))
        (set! _owner (JR.send _owners jm_get_1 0))
        (jreturn (JR.castIntegral 'INT (JR.round JR.d2l (JR.send (JR.get-field f_rectanglePath _owner) jm_value_1 _property)))))))

(define GDGameLayer_MoveProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDGameLayer_MoveProcessor")
    (field [f_jouter JR.null])
    (field [f_gameLayer JR.null])
    (define/override (jm_processt_1 _timeDelta)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_gameLayer this) jm_move_0))))))
(define (GDGameLayer_MoveProcessor.jclassValue) GDGameLayer_MoveProcessor%)
(JR.registerType "GDGameLayer_MoveProcessor" GDGameLayer_MoveProcessor%)

(JR.registerClass! GDGameLayer_MoveProcessor% Processor% #f)

(define (GDGameLayer_MoveProcessor.jinit_2 this _jouter _gameLayer)
  (Processor.jinit_0 this)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_gameLayer this _gameLayer))))
(define (GDGameLayer_MoveProcessor.jnew_2 _jouter _gameLayer)
  (JR.clinitChain Processor%)
  (define this (new GDGameLayer_MoveProcessor% [jclass "GDGameLayer_MoveProcessor"]))
  (GDGameLayer_MoveProcessor.jinit_2 this _jouter _gameLayer)
  this)


(define GDGameLayer_MoveAndUpdateProcessor%
  (class Processor%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDGameLayer_MoveAndUpdateProcessor")
    (field [f_jouter JR.null])
    (field [f_gameLayer JR.null])
    (define/override (jm_processt_1 _timeDelta)
    (let ()
      (let/ec jreturn
            (JR.send (JR.get-field f_gameLayer this) jm_move_0)
            (JR.send (JR.get-field f_gameLayer this) jm_updateGDObject_1 _timeDelta))))))
(define (GDGameLayer_MoveAndUpdateProcessor.jclassValue) GDGameLayer_MoveAndUpdateProcessor%)
(JR.registerType "GDGameLayer_MoveAndUpdateProcessor" GDGameLayer_MoveAndUpdateProcessor%)

(JR.registerClass! GDGameLayer_MoveAndUpdateProcessor% Processor% #f)

(define (GDGameLayer_MoveAndUpdateProcessor.jinit_2 this _jouter _gameLayer)
  (Processor.jinit_0 this)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_gameLayer this _gameLayer))))
(define (GDGameLayer_MoveAndUpdateProcessor.jnew_2 _jouter _gameLayer)
  (JR.clinitChain Processor%)
  (define this (new GDGameLayer_MoveAndUpdateProcessor% [jclass "GDGameLayer_MoveAndUpdateProcessor"]))
  (GDGameLayer_MoveAndUpdateProcessor.jinit_2 this _jouter _gameLayer)
  this)


(define GDGameLayer_GDTextChangeListener%
  (class TextChangeListener%
    (super-new)
    (define/override (jm_getClass_0) "org.allbinary.game.layer.GDGameLayer_GDTextChangeListener")
    (field [f_jouter JR.null])
    (field [f_gameLayer JR.null])
    (define/override (jm_onMeasure_0)
    (let ()
      (let/ec jreturn
            (when (not (JR.get-field f_centeredTextBox (JR.get-field f_gameLayer this)))
                (begin
                (JR.send (JR.get-field f_gameLayer this) jm_onMeasure_0))))))))
(define (GDGameLayer_GDTextChangeListener.jclassValue) GDGameLayer_GDTextChangeListener%)
(JR.registerType "GDGameLayer_GDTextChangeListener" GDGameLayer_GDTextChangeListener%)

(JR.registerClass! GDGameLayer_GDTextChangeListener% TextChangeListener% #f)

(define (GDGameLayer_GDTextChangeListener.jinit_2 this _jouter _gameLayer)
  (TextChangeListener.jinit_0 this)
        
        
    (let ()
      (let/ec jreturn
            (JR.set-field! f_jouter this _jouter)
            (JR.set-field! f_gameLayer this _gameLayer))))
(define (GDGameLayer_GDTextChangeListener.jnew_2 _jouter _gameLayer)
  (JR.clinitChain TextChangeListener%)
  (define this (new GDGameLayer_GDTextChangeListener% [jclass "GDGameLayer_GDTextChangeListener"]))
  (GDGameLayer_GDTextChangeListener.jinit_2 this _jouter _gameLayer)
  this)




