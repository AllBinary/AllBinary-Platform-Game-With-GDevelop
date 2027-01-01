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

(ns GDGameLayer)

(JR/register 'GDGameLayer 'MultiPlayerGameLayer '[])

(def jsv_HACK_ANIMATION_NAME (atom nil))
(def jsv_NO_TILE_SURFACES (atom nil))
(def jsv_NO_WORLD_IMAGE (atom nil))
(def jsv_SHARED_FRAME_FACTORY (atom nil))
(def jsv_NO_EMITTERS (atom nil))
(def jsv_MAX_ANDROID_SPRITE_EDGE (atom 0))
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_HACK_ANIMATION_NAME [] (JR/ensure-init jclinit-state jclinit) @jsv_HACK_ANIMATION_NAME)
(defn jstatic_set_HACK_ANIMATION_NAME [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_HACK_ANIMATION_NAME v))
(defn jstatic_NO_TILE_SURFACES [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_TILE_SURFACES)
(defn jstatic_set_NO_TILE_SURFACES [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_TILE_SURFACES v))
(defn jstatic_NO_WORLD_IMAGE [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_WORLD_IMAGE)
(defn jstatic_set_NO_WORLD_IMAGE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_WORLD_IMAGE v))
(defn jstatic_SHARED_FRAME_FACTORY [] (JR/ensure-init jclinit-state jclinit) @jsv_SHARED_FRAME_FACTORY)
(defn jstatic_set_SHARED_FRAME_FACTORY [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_SHARED_FRAME_FACTORY v))
(defn jstatic_NO_EMITTERS [] (JR/ensure-init jclinit-state jclinit) @jsv_NO_EMITTERS)
(defn jstatic_set_NO_EMITTERS [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_NO_EMITTERS v))
(defn jstatic_MAX_ANDROID_SPRITE_EDGE [] (JR/ensure-init jclinit-state jclinit) @jsv_MAX_ANDROID_SPRITE_EDGE)
(defn jstatic_set_MAX_ANDROID_SPRITE_EDGE [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_MAX_ANDROID_SPRITE_EDGE v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_HACK_ANIMATION_NAME "ttack")
    (reset! jsv_NO_TILE_SURFACES (JR/anew "INT" 1 0))
    (reset! jsv_NO_WORLD_IMAGE (JR/anew "Object" 1 0))
    (reset! jsv_SHARED_FRAME_FACTORY (JR/afrom "Object" 1 [(JR/scall 'NullRotationAnimationFactory :jm_getFactoryInstance_0)]))
    (reset! jsv_NO_EMITTERS (JR/anew "Object" 1 0))
    (reset! jsv_MAX_ANDROID_SPRITE_EDGE 2048)
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :stringUtil nil)
  (JR/fdefault this :frameUtil nil)
  (JR/fdefault this :scaleFactorFactory nil)
  (JR/fdefault this :SCALE_FACTOR 0)
  (JR/fdefault this :SCALE_FACTOR2 0)
  (JR/fdefault this :quarterWidth 0)
  (JR/fdefault this :quarterHeight 0)
  (JR/fdefault this :combatBaseBehaviorP nil)
  (JR/fdefault this :initIndexedAnimationInterfaceArrayP nil)
  (JR/fdefault this :indexedAnimationInterfaceArrayP nil)
  (JR/fdefault this :resetAnimationBehavior nil)
  (JR/fdefault this :velocityInterface nil)
  (JR/fdefault this :realX 0)
  (JR/fdefault this :realY 0)
  (JR/fdefault this :dimensionalBehavior nil)
  (JR/fdefault this :gameLayerList nil)
  (JR/fdefault this :gameLayerDestroyedList nil)
  (JR/fdefault this :behaviorList nil)
  (JR/fdefault this :rectangleArrayOfArrays nil)
  (JR/fdefault this :linkedGDGameLayerList nil)
  (JR/fdefault this :tileSurfaces nil)
  (JR/fdefault this :spriteMask nil)
  (JR/fdefault this :maskSource false)
  (JR/fdefault this :assignment 0)
  (JR/fdefault this :maskAssignment 0)
  (JR/fdefault this :bitmapText nil)
  (JR/fdefault this :rectanglePath nil)
  (JR/fdefault this :strokeSurface nil)
  (JR/fdefault this :abilities nil)
  (JR/fdefault this :score 0.0)
  (JR/fdefault this :viewControl nil)
  (JR/fdefault this :field nil)
  (JR/fdefault this :fieldMask nil)
  (JR/fdefault this :barMaximum 0)
  (JR/fdefault this :barValue 0.0)
  (JR/fdefault this :scrollView nil)
  (JR/fdefault this :buttonEffect nil)
  (JR/fdefault this :styledText nil)
  (JR/fdefault this :pathOverlay nil)
  (JR/fdefault this :emitters nil)
  (JR/fdefault this :tiledImage false)
  (JR/fdefault this :mirrored false)
  (JR/fdefault this :unitWidth 0)
  (JR/fdefault this :fullWidth 0)
  (JR/fdefault this :panelMargins nil)
  (JR/fdefault this :panelTiled false)
  (JR/fdefault this :textureOffsetX 0.0)
  (JR/fdefault this :textureOffsetY 0.0)
  (JR/fdefault this :worldImage nil)
  (JR/fdefault this :recolorizer nil)
  (JR/fdefault this :skeleton nil)
  (JR/fdefault this :tiledScene nil)
  (JR/fdefault this :grid nil)
  (JR/fdefault this :pathFrame false)
  (JR/fdefault this :pathOriginX 0.0)
  (JR/fdefault this :pathOriginY 0.0)
  (JR/fdefault this :hasPathBox false)
  (JR/fdefault this :pathLeft 0.0)
  (JR/fdefault this :pathTop 0.0)
  (JR/fdefault this :pathRight 0.0)
  (JR/fdefault this :pathBottom 0.0)
  (JR/fdefault this :sliderAngle 0)
  (JR/fdefault this :viewOriginX 0)
  (JR/fdefault this :renderView nil)
  (JR/fdefault this :lightMap nil)
  (JR/fdefault this :selector nil)
  (JR/fdefault this :minimap nil)
  (JR/fdefault this :chatBubble nil)
  (JR/fdefault this :viewOriginY 0)
  (JR/fdefault this :viewZoom 0.0)
  (JR/fdefault this :spriteRasterWidth 0)
  (JR/fdefault this :spriteRasterHeight 0)
  (JR/fdefault this :projectWidth false)
  (JR/fdefault this :titleMenu nil)
  (JR/fdefault this :upgradePicker nil)
  (JR/fdefault this :gamepadTester nil)
  (JR/fdefault this :weaponHud nil)
  (JR/fdefault this :characterSelector nil)
  (JR/fdefault this :questPanel nil)
  (JR/fdefault this :gameOverDialog nil)
  (JR/fdefault this :dialogueBox nil)
  (JR/fdefault this :transition nil)
  (JR/fdefault this :dialog nil)
  (JR/fdefault this :shop nil)
  (JR/fdefault this :floatingLabel nil)
  (JR/fdefault this :sceneLayerVisible false)
  (JR/fdefault this :gdObject nil)
  (JR/fdefault this :primitiveDrawing nil)
  (JR/fdefault this :scalableProcessor nil)
  (JR/fdefault this :moveProcessor nil)
  (JR/fdefault this :processor nil)
  (JR/fdefault this :velocityBehavior nil)
  (JR/fdefault this :centeredTextBox false)
  (JR/fdefault this :textChangeListener nil)
  (JR/fdefault this :placementX 0)
  (JR/fdefault this :placementY 0)
  (JR/fdefault this :hasPlacement false)
  (JR/fdefault this :timedAnimation 0)
  (JR/fdefault this :animationPaused false)
  (JR/fdefault this :pausedFrame 0)
  (JR/fdefault this :singleFrameElapsed 0)
  (JR/fdefault this :singleFrameDuration 0)
  (JR/fdefault this :textEntryActive false)
  (JR/fdefault this :textEntryValue nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :frameUtil (JR/scall 'FrameUtil :jm_getInstance_0))
    (JR/fset this :scaleFactorFactory (JR/scall 'ScaleFactorFactory :jm_getInstance_0))
    (JR/fset this :SCALE_FACTOR (JR/fget (JR/fget this :scaleFactorFactory) :DEFAULT_SCALE_FACTOR))
    (JR/fset this :SCALE_FACTOR2 (unchecked-int (unchecked-multiply (JR/fget this :SCALE_FACTOR) 2)))
    (JR/fset this :quarterWidth (unchecked-int (unchecked-subtract (JR/ishr (JR/invoke this :jm_getHalfWidth_0) 1) 1)))
    (JR/fset this :quarterHeight (unchecked-int (unchecked-subtract (JR/ishr (JR/invoke this :jm_getHalfHeight_0) 1) 1)))
    (JR/fset this :indexedAnimationInterfaceArrayP (JR/sget 'NullIndexedAnimationFactory "NULL_INDEXED_ANIMATION_ARRAY"))
    (JR/fset this :linkedGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :tileSurfaces (GDGameLayer/jstatic_NO_TILE_SURFACES))
    (JR/fset this :spriteMask this)
    (JR/fset this :bitmapText (JR/sget 'GDBitmapText "EMPTY"))
    (JR/fset this :rectanglePath (JR/sget 'GDRectanglePath "EMPTY"))
    (JR/fset this :strokeSurface (JR/sget 'GDStrokeSurface "EMPTY"))
    (JR/fset this :abilities (JR/sget 'GDAbilityBar "EMPTY"))
    (JR/fset this :viewControl (JR/sget 'GDViewControl "EMPTY"))
    (JR/fset this :field (JR/sget 'GDMarchingField "EMPTY"))
    (JR/fset this :fieldMask (JR/sget 'GDMarchingField "EMPTY"))
    (JR/fset this :scrollView (JR/sget 'GDScrollView "EMPTY"))
    (JR/fset this :buttonEffect (JR/sget 'GDButtonEffect "EMPTY"))
    (JR/fset this :styledText (JR/sget 'GDRichText "NONE"))
    (JR/fset this :pathOverlay (JR/sget 'GDPathMotion "EMPTY"))
    (JR/fset this :emitters (GDGameLayer/jstatic_NO_EMITTERS))
    (JR/fset this :panelMargins (JR/anew "INT" 1 0))
    (JR/fset this :worldImage (GDGameLayer/jstatic_NO_WORLD_IMAGE))
    (JR/fset this :recolorizer (JR/sget 'GDRecolorizer "EMPTY"))
    (JR/fset this :skeleton (JR/sget 'GDSkeletalSprite "EMPTY"))
    (JR/fset this :tiledScene (JR/sget 'GDTiledScene "EMPTY"))
    (JR/fset this :grid (JR/sget 'GDMutableGrid "EMPTY"))
    (JR/fset this :renderView (JR/sget 'GDRenderView "EMPTY"))
    (JR/fset this :lightMap (JR/sget 'GDLightMap "NONE"))
    (JR/fset this :selector (JR/sget 'GDLevelSelector "NONE"))
    (JR/fset this :minimap (JR/sget 'GDMinimap "NONE"))
    (JR/fset this :chatBubble (JR/sget 'GDChatBubble "NONE"))
    (JR/fset this :viewZoom 1.0)
    (JR/fset this :titleMenu (JR/sget 'GDTitleMenu "EMPTY"))
    (JR/fset this :upgradePicker (JR/sget 'GDUpgradePicker "EMPTY"))
    (JR/fset this :gamepadTester (JR/sget 'GDGamepadTester "NONE"))
    (JR/fset this :weaponHud (JR/sget 'GDWeaponHud "EMPTY"))
    (JR/fset this :characterSelector (JR/sget 'GDCharacterSelector "EMPTY"))
    (JR/fset this :questPanel (JR/sget 'GDQuestUI_Panel "EMPTY"))
    (JR/fset this :gameOverDialog (JR/sget 'GDGameOverDialog "EMPTY"))
    (JR/fset this :dialogueBox (JR/sget 'GDDialogueBox "EMPTY"))
    (JR/fset this :transition (JR/sget 'GDFlashTransition "NONE"))
    (JR/fset this :dialog (JR/sget 'GDSettingsDialog "EMPTY"))
    (JR/fset this :shop (JR/sget 'GDShopDialog "EMPTY"))
    (JR/fset this :floatingLabel "")
    (JR/fset this :sceneLayerVisible true)
    (JR/fset this :scalableProcessor (JR/scall 'ScalableBaseProcessor :jm_getInstance_0))
    (JR/fset this :moveProcessor (GDGameLayer_MoveProcessor/jnew_1 this this))
    (JR/fset this :processor (JR/fget this :moveProcessor))
    (JR/fset this :velocityBehavior (JR/sget 'DragVelocityBehavior "instance"))
    (JR/fset this :textChangeListener (GDGameLayer_GDTextChangeListener/jnew_1 this this))
    (JR/fset this :timedAnimation (unchecked-int (unchecked-negate (JR/c2i 1))))
    (JR/fset this :textEntryValue "")
  this)

    
(defn jm_clipToSprite_3 [this p_source p_anchorX p_anchorY]
  (let [ l_source p_source l_anchorX p_anchorX l_anchorY p_anchorY](JR/method
        (if (JR/eq l_source this)
            (do
            (JR/jreturn)))
        (JR/fset this :spriteMask l_source)
        (JR/fset this :maskAssignment (JR/fget l_source :assignment))
        (JR/fset l_source :maskSource true)
        (JR/fset (JR/fget l_source :gdObject) :maskAnchorX l_anchorX)
        (JR/fset (JR/fget l_source :gdObject) :maskAnchorY l_anchorY))))
(JR/signature 'GDGameLayer :jm_clipToSprite_3 "Lorg/allbinary/game/layer/GDGameLayer;DD" 'jm_clipToSprite_3)

    
(defn jm_initPathDrawing_4 [this p_absolute p_fill p_outline p_thickness]
  (let [ l_absolute p_absolute l_fill p_fill l_outline p_outline l_thickness p_thickness]
        (JR/invoke this :jm_initPathDrawing_5 l_absolute l_fill l_outline l_thickness true)))
(JR/signature 'GDGameLayer :jm_initPathDrawing_4 "ZIII" 'jm_initPathDrawing_4)

    
(defn jm_initPathDrawing_5 [this p_absolute p_fill p_outline p_thickness p_clearBetweenFrames]
  (let [ l_absolute p_absolute l_fill p_fill l_outline p_outline l_thickness p_thickness l_clearBetweenFrames p_clearBetweenFrames l_drawing (volatile! nil)]
        (vreset! l_drawing (GDPrimitiveDrawing/jnew_0))
        (JR/fset @l_drawing :clearBetweenFrames l_clearBetweenFrames)
        (JR/fset @l_drawing :absolute l_absolute)
        (JR/invoke @l_drawing :jm_color_2 true l_fill)
        (JR/invoke @l_drawing :jm_color_2 false l_outline)
        (JR/fset @l_drawing :outlineSize l_thickness)
        (JR/fset this :primitiveDrawing @l_drawing)))
(JR/signature 'GDGameLayer :jm_initPathDrawing_5 "ZIIIZ" 'jm_initPathDrawing_5)

    
(defn jm_initRectanglePath_7 [this p_width p_height p_horizontal p_vertical p_clockwise p_corner p_easing]
  (let [ l_width p_width l_height p_height l_horizontal p_horizontal l_vertical p_vertical l_clockwise p_clockwise l_corner p_corner l_easing p_easing]
        (JR/fset this :rectanglePath (GDRectanglePath/jnew_8 this l_width l_height l_horizontal l_vertical l_clockwise l_corner l_easing))))
(JR/signature 'GDGameLayer :jm_initRectanglePath_7 "DDDDZLjava/lang/String;Ljava/lang/String;" 'jm_initRectanglePath_7)

    
(defn jm_rectangleCoordinate_2 [p_owners p_property]
  (let [this nil l_owners p_owners l_property p_property l_owner (volatile! nil)](JR/method
        (if (== (JR/invoke l_owners :jm_size_0) 0)
            (do
            (JR/jreturn 0)))
        (vreset! l_owner (JR/invoke l_owners :jm_get_1 0))
        (JR/i32 (java.lang.Math/round (double (JR/invoke (JR/fget @l_owner :rectanglePath) :jm_value_1 l_property)))))))

    
(defn jm_initAbilityBar_10 [this p_atlas p_names p_width p_height p_x p_y p_size p_spacing p_vertical p_keys]
  (let [ l_atlas p_atlas l_names p_names l_width p_width l_height p_height l_x p_x l_y p_y l_size p_size l_spacing p_spacing l_vertical p_vertical l_keys p_keys]
        (JR/fset this :abilities (GDAbilityBar/jnew_10 l_atlas l_names l_width l_height l_x l_y l_size l_spacing l_vertical l_keys))
        (JR/invoke (JR/fget this :gdObject) :jm_updateSize_2 l_width l_height)
        (JR/invoke this :jm_setWidth_1 l_width)
        (JR/invoke this :jm_setHeight_1 l_height)))
(JR/signature 'GDGameLayer :jm_initAbilityBar_10 "Ljava/lang/String;Ljava/lang/String;IIIIIIZZ" 'jm_initAbilityBar_10)

    
(defn jm_control_0 [this]
  (let []
        (if (JR/eq (JR/fget this :viewControl) (JR/sget 'GDViewControl "EMPTY"))
            (do
            (JR/fset this :viewControl (GDViewControl/jnew_0))))
        (JR/fget this :viewControl)))

    
(defn jm_initField_4 [this p_width p_height p_cellWidth p_cellHeight]
  (let [ l_width p_width l_height p_height l_cellWidth p_cellWidth l_cellHeight p_cellHeight]
        (JR/fset this :field (GDMarchingField/jnew_4 l_width l_height l_cellWidth l_cellHeight))))
(JR/signature 'GDGameLayer :jm_initField_4 "IIII" 'jm_initField_4)

    
(defn jm_initResourceBar_2 [this p_maximum p_value]
  (let [ l_maximum p_maximum l_value p_value]
        (JR/fset this :barMaximum l_maximum)
        (JR/invoke this :jm_setBarValue_1 l_value)))
(JR/signature 'GDGameLayer :jm_initResourceBar_2 "ID" 'jm_initResourceBar_2)

    
(defn jm_barValue_0 [this]
  (let []
        (JR/fget this :barValue)))

    
(defn jm_setBarValue_1 [this p_value]
  (let [ l_value p_value l_frame (volatile! nil)]
        (JR/fset this :barValue (max 0 (min l_value (JR/fget this :barMaximum))))
        (vreset! l_frame (JR/i32 (java.lang.Math/round (double (JR/fget this :barValue)))))
        (if (JR/invoke (JR/fget this :gdObject) :jm_setAnimationByIndex_1 @l_frame)
            (do
            (JR/invoke this :jm_resetAnimation_0)))))
(JR/signature 'GDGameLayer :jm_setBarValue_1 "D" 'jm_setBarValue_1)

    
(defn jm_score_0 [this]
  (let []
        (JR/fget this :score)))

    
(defn jm_setScore_1 [this p_value]
  (let [ l_value p_value]
        (JR/fset this :score l_value)
        (JR/invoke (JR/fget this :bitmapText) :jm_setText_1 (str (JR/s "@") (JR/s (if (== l_value (double (JR/c2i (JR/d2l l_value)))) (JR/s (JR/d2l l_value)) (JR/s l_value)))))))
(JR/signature 'GDGameLayer :jm_setScore_1 "D" 'jm_setScore_1)

    
(defn jm_initScore_6 [this p_asset p_metrics p_width p_height p_rgb p_value]
  (let [ l_asset p_asset l_metrics p_metrics l_width p_width l_height p_height l_rgb p_rgb l_value p_value]
        (JR/invoke this :jm_initBitmapText_6 l_asset l_metrics 1.0 0 (unchecked-int 0xffffff) "")
        (JR/invoke (JR/fget this :bitmapText) :jm_colorGlyphs_2 "0123456789-." l_rgb)
        (JR/invoke (JR/fget this :gdObject) :jm_updateSize_2 l_width l_height)
        (JR/invoke this :jm_setWidth_1 l_width)
        (JR/invoke this :jm_setHeight_1 l_height)
        (JR/invoke this :jm_setScore_1 l_value)))
(JR/signature 'GDGameLayer :jm_initScore_6 "Ljava/lang/String;Ljava/lang/String;IIID" 'jm_initScore_6)

    
(defn jm_initScrollView_5 [this p_asset p_width p_height p_track p_thumb]
  (let [ l_asset p_asset l_width p_width l_height p_height l_track p_track l_thumb p_thumb]
        (JR/fset this :scrollView (GDScrollView/jnew_5 l_asset l_width l_height l_track l_thumb))
        (JR/invoke (JR/fget this :gdObject) :jm_updateSize_2 l_width l_height)
        (JR/invoke this :jm_setWidth_1 l_width)
        (JR/invoke this :jm_setHeight_1 l_height)))
(JR/signature 'GDGameLayer :jm_initScrollView_5 "Ljava/lang/String;IIII" 'jm_initScrollView_5)

    
(defn jm_textStyle_0 [this]
  (let []
        (if (JR/eq (JR/fget this :styledText) (JR/sget 'GDRichText "NONE"))
            (do
            (JR/fset this :styledText (GDRichText/jnew_0))))
        (JR/fget this :styledText)))

    
(defn jm_setTextGeometry_2 [this p_width p_height]
  (let [ l_width p_width l_height p_height]
        (JR/invoke (JR/fget this :gdObject) :jm_updateSize_2 l_width l_height)
        (JR/invoke this :jm_setWidth_1 l_width)
        (JR/invoke this :jm_setHeight_1 l_height)))
(JR/signature 'GDGameLayer :jm_setTextGeometry_2 "II" 'jm_setTextGeometry_2)

    
(defn jm_initBitmapText_6 [this p_image p_metrics p_scale p_wrap p_tint p_initial]
  (let [ l_image p_image l_metrics p_metrics l_scale p_scale l_wrap p_wrap l_tint p_tint l_initial p_initial]
        (if (JR/eq (JR/fget this :bitmapText) (JR/sget 'GDBitmapText "EMPTY"))
            (do
            (JR/fset this :bitmapText (GDBitmapText/jnew_6 l_image l_metrics l_scale l_wrap l_tint l_initial))))))
(JR/signature 'GDGameLayer :jm_initBitmapText_6 "Ljava/lang/String;Ljava/lang/String;DIILjava/lang/String;" 'jm_initBitmapText_6)

    
(defn jm_reflect_4 [this p_source p_x p_y p_opacity]
  (let [ l_source p_source l_x p_x l_y p_y l_opacity p_opacity l_original (volatile! nil)]
        (JR/fset this :mirrored true)
        (vreset! l_original (JR/fget l_source :gdObject))
        (JR/fset (JR/fget this :gdObject) :zOrder (unchecked-int (unchecked-subtract (JR/fget @l_original :zOrder) 1)))
        (JR/invoke this :jm_setPosition_3 l_x l_y (JR/fget (JR/fget this :gdObject) :zOrder))
        (JR/fset (JR/fget this :gdObject) :opacity (max 0 (min 255 l_opacity)))
        (JR/fset (JR/fget this :gdObject) :scaleX (JR/fget @l_original :scaleX))
        (if (< (JR/fget @l_original :animation) (JR/alen (JR/fget this :initIndexedAnimationInterfaceArrayP)))
            (do
            (JR/fset (JR/fget this :gdObject) :animation (JR/fget @l_original :animation))
            (JR/invoke (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) (JR/fget @l_original :animation)) :jm_setFrame_1 (JR/invoke (JR/aget* (JR/fget l_source :initIndexedAnimationInterfaceArrayP) (JR/fget @l_original :animation)) :jm_getFrame_0))))
        (JR/invoke (JR/fget this :gdObject) :jm_setAngle_2 (JR/i16 (unchecked-int (unchecked-negate (JR/c2i (JR/invoke @l_original :jm_Angle_0))))) this)
        (JR/invoke this :jm_updateGDObject_1 0)))
(JR/signature 'GDGameLayer :jm_reflect_4 "Lorg/allbinary/game/layer/GDGameLayer;III" 'jm_reflect_4)

    
(defn jm_configureUnits_3 [this p_unitWidth p_width p_height]
  (let [ l_unitWidth p_unitWidth l_width p_width l_height p_height]
        (if (== (JR/fget this :unitWidth) 0)
            (do
            (JR/fset this :unitWidth l_unitWidth)
            (JR/fset this :fullWidth l_width)
            (JR/invoke (JR/fget this :gdObject) :jm_updateSize_2 l_width l_height)))))
(JR/signature 'GDGameLayer :jm_configureUnits_3 "III" 'jm_configureUnits_3)

    
(defn jm_setUnits_1 [this p_value]
  (let [ l_value p_value]
        (if (> (JR/fget this :unitWidth) 0)
            (do
            (JR/invoke (JR/fget this :gdObject) :jm_updateSize_2 (JR/i32 (max 0 (min (JR/fget this :fullWidth) (* l_value (double (JR/c2i (JR/fget this :unitWidth))))))) (JR/fget (JR/fget this :gdObject) :height))))))
(JR/signature 'GDGameLayer :jm_setUnits_1 "D" 'jm_setUnits_1)

    
(defn jm_configurePanel_5 [this p_left p_top p_right p_bottom p_tiled]
  (let [ l_left p_left l_top p_top l_right p_right l_bottom p_bottom l_tiled p_tiled]
        (if (== (JR/alen (JR/fget this :panelMargins)) 0)
            (do
            (JR/fset this :panelMargins (JR/afrom "INT" 1 [l_left l_top l_right l_bottom]))
            (JR/fset this :panelTiled l_tiled)))))
(JR/signature 'GDGameLayer :jm_configurePanel_5 "IIIIZ" 'jm_configurePanel_5)

    
(defn jm_initGrid_7 [this p_image p_atlas p_columns p_rows p_size p_cells p_solid]
  (let [ l_image p_image l_atlas p_atlas l_columns p_columns l_rows p_rows l_size p_size l_cells p_cells l_solid p_solid]
        (JR/fset this :worldImage (JR/afrom "Object" 1 [(GDWorldImage/jnew_1 l_image)]))
        (JR/fset this :grid (GDMutableGrid/jnew_7 this l_atlas l_columns l_rows l_size l_cells l_solid))))
(JR/signature 'GDGameLayer :jm_initGrid_7 "Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;" 'jm_initGrid_7)

    
(defn jm_initTiledScene_6 [this p_image p_map p_mode p_index p_fps p_speed]
  (let [ l_image p_image l_map p_map l_mode p_mode l_index p_index l_fps p_fps l_speed p_speed]
        (JR/fset this :worldImage (JR/afrom "Object" 1 [(GDWorldImage/jnew_1 l_image)]))
        (JR/fset this :tiledScene (GDTiledScene/jnew_5 l_map l_mode l_index l_fps l_speed))))
(JR/signature 'GDGameLayer :jm_initTiledScene_6 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IDD" 'jm_initTiledScene_6)

    
(defn jm_pathBox_4 [this p_x1 p_y1 p_x2 p_y2]
  (let [ l_x1 p_x1 l_y1 p_y1 l_x2 p_x2 l_y2 p_y2 l_sx (volatile! nil) l_sy (volatile! nil)]
        (vreset! l_sx (abs (JR/fget (JR/fget this :gdObject) :scaleX)))
        (vreset! l_sy (abs (JR/fget (JR/fget this :gdObject) :scaleY)))
        (JR/fset this :pathLeft (* (- (min l_x1 l_x2) (JR/fget this :pathOriginX)) @l_sx))
        (JR/fset this :pathTop (* (- (min l_y1 l_y2) (JR/fget this :pathOriginY)) @l_sy))
        (JR/fset this :pathRight (* (- (max l_x1 l_x2) (JR/fget this :pathOriginX)) @l_sx))
        (JR/fset this :pathBottom (* (- (max l_y1 l_y2) (JR/fget this :pathOriginY)) @l_sy))
        (JR/fset this :hasPathBox true)))
(JR/signature 'GDGameLayer :jm_pathBox_4 "IIII" 'jm_pathBox_4)

    
(defn jm_hasPathBox_0 [this]
  (let []
        (and (JR/fget this :hasPathBox) (== (JR/invoke (JR/fget this :gdObject) :jm_Angle_0) 0))))

    
(defn jm_pathContact_1 [this p_other]
  (let [ l_other p_other]
        (and (and (and (>= (JR/add (double (JR/c2i (JR/invoke this :jm_getXP_0))) (JR/fget this :pathRight)) (JR/add (JR/invoke l_other :jm_getXP_0) (JR/fget l_other :pathLeft))) (>= (JR/add (JR/invoke l_other :jm_getXP_0) (JR/fget l_other :pathRight)) (JR/add (double (JR/c2i (JR/invoke this :jm_getXP_0))) (JR/fget this :pathLeft)))) (>= (JR/add (double (JR/c2i (JR/invoke this :jm_getYP_0))) (JR/fget this :pathBottom)) (JR/add (JR/invoke l_other :jm_getYP_0) (JR/fget l_other :pathTop)))) (>= (JR/add (JR/invoke l_other :jm_getYP_0) (JR/fget l_other :pathBottom)) (JR/add (double (JR/c2i (JR/invoke this :jm_getYP_0))) (JR/fget this :pathTop))))))
(JR/signature 'GDGameLayer :jm_pathContact_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_pathContact_1)

    
(defn jm_hasPathOrigin_0 [this]
  (let []
        (and (JR/fget this :pathFrame) (or (not (== (JR/fget this :pathOriginX) 0.0)) (not (== (JR/fget this :pathOriginY) 0.0))))))

    
(defn jm_spriteOriginX_0 [this]
  (let []
        (JR/i32 (java.lang.Math/round (double (* (JR/fget this :pathOriginX) (abs (JR/fget (JR/fget this :gdObject) :scaleX))))))))

    
(defn jm_spriteOriginY_0 [this]
  (let []
        (JR/i32 (java.lang.Math/round (double (* (JR/fget this :pathOriginY) (abs (JR/fget (JR/fget this :gdObject) :scaleY))))))))

    
(defn jm_pathContains_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y l_sx (volatile! nil) l_sy (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil)]
        (vreset! l_sx (abs (JR/fget (JR/fget this :gdObject) :scaleX)))
        (vreset! l_sy (abs (JR/fget (JR/fget this :gdObject) :scaleY)))
        (vreset! l_dx (JR/add (double (JR/c2i (unchecked-int (unchecked-subtract l_x (JR/invoke this :jm_getXP_0))))) (* (JR/fget this :pathOriginX) @l_sx)))
        (vreset! l_dy (JR/add (double (JR/c2i (unchecked-int (unchecked-subtract l_y (JR/invoke this :jm_getYP_0))))) (* (JR/fget this :pathOriginY) @l_sy)))
        (and (and (and (>= @l_dx 0.0) (< @l_dx (* (JR/fget (JR/fget this :gdObject) :width) @l_sx))) (>= @l_dy 0.0)) (< @l_dy (* (JR/fget (JR/fget this :gdObject) :height) @l_sy)))))
(JR/signature 'GDGameLayer :jm_pathContains_2 "II" 'jm_pathContains_2)

    
(defn jm_pathFrame_3 [this p_frame p_originX p_originY]
  (let [ l_frame p_frame l_originX p_originX l_originY p_originY]
        (JR/fset this :hasPathBox false)
        (JR/fset this :worldImage l_frame)
        (JR/fset this :pathFrame true)
        (JR/fset this :pathOriginX l_originX)
        (JR/fset this :pathOriginY l_originY)))
(JR/signature 'GDGameLayer :jm_pathFrame_3 "[Lorg/allbinary/game/layer/GDWorldImage;DD" 'jm_pathFrame_3)

    
(defn jm_setSliderAngle_1 [this p_angle]
  (let [ l_angle p_angle]
        (JR/fset this :sliderAngle (if (JR/invoke (JR/scall 'GDCameraProjection :jm_getInstance_0) :jm_supportsSliderRotation_0) l_angle 0))))
(JR/signature 'GDGameLayer :jm_setSliderAngle_1 "I" 'jm_setSliderAngle_1)

    
(defn jm_sliderCoordinate_3 [this p_x p_y p_horizontal]
  (let [ l_x p_x l_y p_y l_horizontal p_horizontal l_centerX (volatile! nil) l_centerY (volatile! nil) l_angle (volatile! nil) l_dx (volatile! nil) l_dy (volatile! nil)](JR/method
        (if (== (JR/fget this :sliderAngle) 0)
            (do
            (JR/jreturn (if l_horizontal l_x l_y))))
        (vreset! l_centerX (* (double (JR/c2i (unchecked-int (unchecked-add (JR/invoke this :jm_getXP_0) (JR/invoke this :jm_getX2_0))))) 0.5))
        (vreset! l_centerY (* (double (JR/c2i (unchecked-int (unchecked-add (JR/invoke this :jm_getYP_0) (JR/invoke this :jm_getY2_0))))) 0.5))
        (vreset! l_angle (java.lang.Math/toRadians (double (JR/fget this :sliderAngle))))
        (vreset! l_dx (- (double (JR/c2i l_x)) @l_centerX))
        (vreset! l_dy (- (double (JR/c2i l_y)) @l_centerY))
        (JR/i32 (java.lang.Math/round (double (if l_horizontal (JR/add (JR/add @l_centerX (* @l_dx (java.lang.Math/cos (double @l_angle)))) (* @l_dy (java.lang.Math/sin (double @l_angle)))) (JR/add (- @l_centerY (* @l_dx (java.lang.Math/sin (double @l_angle)))) (* @l_dy (java.lang.Math/cos (double @l_angle)))))))))))
(JR/signature 'GDGameLayer :jm_sliderCoordinate_3 "IIZ" 'jm_sliderCoordinate_3)

    
(defn jm_initSelector_5 [this p_resource p_total p_unlocked p_showStars p_positions]
  (let [ l_resource p_resource l_total p_total l_unlocked p_unlocked l_showStars p_showStars l_positions p_positions]
        (if (JR/eq (JR/fget this :selector) (JR/sget 'GDLevelSelector "NONE"))
            (do
            (JR/fset this :selector (GDLevelSelector/jnew_5 l_resource l_total l_unlocked l_showStars l_positions))))))
(JR/signature 'GDGameLayer :jm_initSelector_5 "Ljava/lang/String;IIZ[I" 'jm_initSelector_5)

    
(defn jm_beginMap_13 [this p_follow p_round p_rotate p_padding p_range p_speed p_left p_top p_areaWidth p_areaHeight p_shiftX p_shiftY p_elapsed]
  (let [ l_follow p_follow l_round p_round l_rotate p_rotate l_padding p_padding l_range p_range l_speed p_speed l_left p_left l_top p_top l_areaWidth p_areaWidth l_areaHeight p_areaHeight l_shiftX p_shiftX l_shiftY p_shiftY l_elapsed p_elapsed]
        (if (JR/eq (JR/fget this :minimap) (JR/sget 'GDMinimap "NONE"))
            (do
            (JR/fset this :minimap (GDMinimap/jnew_0))))
        (JR/invoke (JR/fget this :minimap) :jm_begin_14 this l_follow l_round l_rotate l_padding l_range l_speed l_left l_top l_areaWidth l_areaHeight l_shiftX l_shiftY l_elapsed)))
(JR/signature 'GDGameLayer :jm_beginMap_13 "ZZZDDDDDDDIIJ" 'jm_beginMap_13)

    
(defn jm_configureCharacterSelector_3 [this p_labels p_bounds p_animations]
  (let [ l_labels p_labels l_bounds p_bounds l_animations p_animations]
        (JR/invoke (JR/fget this :gdObject) :jm_updateSize_2 (JR/aget* l_bounds 0) (JR/aget* l_bounds 1))
        (JR/invoke this :jm_updateSize_0)
        (JR/fset this :characterSelector (GDCharacterSelector/jnew_3 l_labels l_bounds l_animations))))
(JR/signature 'GDGameLayer :jm_configureCharacterSelector_3 "[Ljava/lang/String;[I[[Ljava/lang/String;" 'jm_configureCharacterSelector_3)

    
(defn jm_configureWeaponHud_3 [this p_width p_height p_hotkeys]
  (let [ l_width p_width l_height p_height l_hotkeys p_hotkeys]
        (JR/fset (JR/fget this :gdObject) :width l_width)
        (JR/fset (JR/fget this :gdObject) :height l_height)
        (JR/fset this :weaponHud (GDWeaponHud/jnew_3 l_width l_height l_hotkeys))))
(JR/signature 'GDGameLayer :jm_configureWeaponHud_3 "IIZ" 'jm_configureWeaponHud_3)

    
(defn jm_configureUpgradePicker_8 [this p_title p_subtitle p_rerollText p_rerolls p_spacing p_pause p_darken p_escape]
  (let [ l_title p_title l_subtitle p_subtitle l_rerollText p_rerollText l_rerolls p_rerolls l_spacing p_spacing l_pause p_pause l_darken p_darken l_escape p_escape]
        (JR/fset this :upgradePicker (GDUpgradePicker/jnew_8 l_title l_subtitle l_rerollText l_rerolls l_spacing l_pause l_darken l_escape))))
(JR/signature 'GDGameLayer :jm_configureUpgradePicker_8 "Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZZZ" 'jm_configureUpgradePicker_8)

    
(defn jm_configureCenteredText_2 [this p_width p_height]
  (let [ l_width p_width l_height p_height]
        (JR/fset this :centeredTextBox true)
        (JR/fset (JR/fget this :gdObject) :width l_width)
        (JR/fset (JR/fget this :gdObject) :height l_height)
        (JR/invoke this :jm_updateSize_0)))
(JR/signature 'GDGameLayer :jm_configureCenteredText_2 "II" 'jm_configureCenteredText_2)

    
(defn jm_hitTop_0 [this]
  (let []
        (- (JR/invoke this :jm_getYP_0) (if (JR/fget this :centeredTextBox) (JR/div (JR/fget (JR/fget this :gdObject) :height) 2) 0))))

    
(defn jm_hitBottom_0 [this]
  (let []
        (- (JR/invoke this :jm_getY2_0) (if (JR/fget this :centeredTextBox) (JR/div (JR/fget (JR/fget this :gdObject) :height) 2) 0))))

    
(defn jm_configureTextBackdrop_1 [this p_resource]
  (let [ l_resource p_resource]
        (JR/invoke (JR/scall 'GDCameraProjection :jm_getInstance_0) :jm_textBackdrop_2 this l_resource)))
(JR/signature 'GDGameLayer :jm_configureTextBackdrop_1 "Ljava/lang/String;" 'jm_configureTextBackdrop_1)

    
(defn jinit_16 [this p_primitiveDrawing p_gameLayerList p_gameLayerDestroyedList p_behaviorList p_velocityInterface p_remoteInfo p_groupInterface p_gdName p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_viewPosition p_gdObject p_animationBehavior p_rotationAdjustment]
  (let [ l_primitiveDrawing p_primitiveDrawing l_gameLayerList p_gameLayerList l_gameLayerDestroyedList p_gameLayerDestroyedList l_behaviorList p_behaviorList l_velocityInterface p_velocityInterface l_remoteInfo p_remoteInfo l_groupInterface p_groupInterface l_gdName p_gdName l_animationInterfaceFactoryInterfaceArray p_animationInterfaceFactoryInterfaceArray l_proceduralAnimationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray l_layerInfo p_layerInfo l_rectangleArrayOfArrays p_rectangleArrayOfArrays l_viewPosition p_viewPosition l_gdObject p_gdObject l_animationBehavior p_animationBehavior l_rotationAdjustment p_rotationAdjustment l_factories (volatile! nil) l_size (volatile! nil) l_spriteProjection (volatile! nil) l_rasterLimit (volatile! nil) l_targetWidth (volatile! nil) l_targetHeight (volatile! nil) l_longestSide (volatile! nil) l_animationName (volatile! nil) l_scaleProperties (volatile! nil) l_index (volatile! nil) l_ (volatile! nil) l_animation (volatile! nil) l_dimensionalBehavior (volatile! nil)]
        (MultiPlayerGameLayer/jinit_5 this l_remoteInfo l_groupInterface l_gdName l_layerInfo l_viewPosition) (jinitfields this)
        (JR/fset this :primitiveDrawing l_primitiveDrawing)
        (JR/fset this :gameLayerList l_gameLayerList)
        (JR/fset this :gameLayerDestroyedList l_gameLayerDestroyedList)
        (JR/fset this :behaviorList l_behaviorList)
        (JR/fset this :gdObject l_gdObject)
        (JR/fset this :animationPaused false)
        (JR/fset this :projectWidth false)
        (JR/fset this :velocityInterface l_velocityInterface)
        (JR/invoke this :jm_initPositionXYZ_3 (JR/fget (JR/fget this :gdObject) :xP) (JR/fget (JR/fget this :gdObject) :yP) (JR/fget (JR/fget this :gdObject) :zOrder))
        (JR/invoke this :jm_initPosition_0)
        (JR/fset this :worldImage (JR/fget l_gdObject :sharedFrame))
        (vreset! l_factories (if (== (JR/alen (JR/fget this :worldImage)) 0) l_animationInterfaceFactoryInterfaceArray (GDGameLayer/jstatic_SHARED_FRAME_FACTORY)))
        (vreset! l_size (JR/alen @l_factories))
        (vreset! l_spriteProjection (JR/scall 'GDCameraProjection :jm_getInstance_0))
        (vreset! l_rasterLimit (if (JR/scall 'AndroidUtil :jm_isAndroid_0) (GDGameLayer/jstatic_MAX_ANDROID_SPRITE_EDGE) java.lang.Integer/MAX_VALUE))
        (vreset! l_targetWidth (JR/invoke (JR/fget this :gdObject) :jm_Width_1 (JR/sget 'NullGraphics "NULL_GRAPHICS")))
        (vreset! l_targetHeight (JR/invoke (JR/fget this :gdObject) :jm_Height_1 (JR/sget 'NullGraphics "NULL_GRAPHICS")))
        (vreset! l_longestSide (max @l_targetWidth @l_targetHeight))
        (if (and (and (> @l_longestSide @l_rasterLimit) (> @l_targetWidth 0)) (> @l_targetHeight 0))
            (do
            (JR/fset this :spriteRasterWidth (max 1 (JR/i32 (JR/ldiv (unchecked-multiply @l_targetWidth @l_rasterLimit) @l_longestSide))))
            (JR/fset this :spriteRasterHeight (max 1 (JR/i32 (JR/ldiv (unchecked-multiply @l_targetHeight @l_rasterLimit) @l_longestSide)))))
            (do
            (JR/fset this :spriteRasterWidth 0)
            (JR/fset this :spriteRasterHeight 0)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_animationName (JR/invoke (JR/fget this :gdObject) :jm_getAnimationFromIndex_1 @l_index))
            (vreset! l_scaleProperties (ScaleProperties/jnew_0))
            (JR/fset @l_scaleProperties :scaleX (* (JR/fget (JR/fget this :gdObject) :initScaleX) (JR/fget (JR/fget this :gdObject) :customScale)))
            (JR/fset @l_scaleProperties :scaleY (* (JR/fget (JR/fget this :gdObject) :initScaleY) (JR/fget (JR/fget this :gdObject) :customScale)))
            (JR/fset @l_scaleProperties :scaleWidth (if (> (JR/fget this :spriteRasterWidth) 0) (JR/fget this :spriteRasterWidth) @l_targetWidth))
            (JR/fset @l_scaleProperties :scaleHeight (if (> (JR/fget this :spriteRasterHeight) 0) (JR/fget this :spriteRasterHeight) @l_targetHeight))
            (if (and (and (== (JR/fget this :spriteRasterWidth) 0) (not (JR/eq @l_animationName (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING)))) (>= (JR/invoke @l_animationName :jm_indexOf_1 (GDGameLayer/jstatic_HACK_ANIMATION_NAME)) 0))
                (do
                (JR/fset @l_scaleProperties :shouldScale true)))
            (if (not (JR/instance-of (JR/aget* @l_factories @l_index) 'CustomTextBoxIndexedAnimationFactory))
                (do
                (JR/invoke (JR/aget* @l_factories @l_index) :jm_setInitialScale_1 @l_scaleProperties)))))
        (JR/fset this :initIndexedAnimationInterfaceArrayP (JR/invoke l_animationBehavior :jm_init_2 (JR/fget this :gdObject) @l_factories))
        (let [jfe_N122590 (JR/fget this :initIndexedAnimationInterfaceArrayP) jfi_N122590 (volatile! 0)]
            (JR/jfor false false (< @jfi_N122590 (JR/alen jfe_N122590)) (vswap! jfi_N122590 inc) (vreset! l_animation (JR/aget* jfe_N122590 @jfi_N122590))
            (JR/invoke @l_spriteProjection :jm_prepareSprite_1 @l_animation)))
        (JR/invoke this :jm_setIndexedAnimationInterfaceArray_1 (JR/fget this :initIndexedAnimationInterfaceArrayP))
        (if (and (>= (JR/invoke (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) 0) :jm_getSize_0) 90) l_rotationAdjustment)
            (do
            (JR/fset this :resetAnimationBehavior (JR/scall 'ResetRotationAnimationBehavior :jm_getInstance_0)))
            (do
            (JR/fset this :resetAnimationBehavior (JR/scall 'ResetAnimationBehavior :jm_getInstance_0))))
        (JR/invoke l_animationBehavior :jm_add_1 this)
        (vreset! l_dimensionalBehavior nil)
        (if (and (> (JR/alen (JR/fget this :initIndexedAnimationInterfaceArrayP)) 0) (JR/invoke (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) 0) :jm_isThreed_0))
            (do
            (vreset! l_dimensionalBehavior (GDThreedBehavior/jnew_2 l_animationBehavior (JR/fget this :initIndexedAnimationInterfaceArrayP))))
            (do
            (vreset! l_dimensionalBehavior (GDTwodBehavior/jnew_1 l_animationBehavior))))
        (JR/fset this :dimensionalBehavior @l_dimensionalBehavior)
        (JR/fset this :combatBaseBehaviorP (CombatBaseBehavior/jnew_2 (JR/scall 'DamageableBaseBehavior :jm_getInstance_0) (GDDestroyableSimpleBehavior/jnew_1 this)))
        (JR/invoke (JR/fget this :dimensionalBehavior) :jm_reset_2 this l_gdObject)
        (JR/fset this :rectangleArrayOfArrays l_rectangleArrayOfArrays))
  this)

(defn jnew_16 [p_primitiveDrawing p_gameLayerList p_gameLayerDestroyedList p_behaviorList p_velocityInterface p_remoteInfo p_groupInterface p_gdName p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_viewPosition p_gdObject p_animationBehavior p_rotationAdjustment ]
  (let [o (JR/alloc 'GDGameLayer)] (jinit_16 o p_primitiveDrawing p_gameLayerList p_gameLayerDestroyedList p_behaviorList p_velocityInterface p_remoteInfo p_groupInterface p_gdName p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_viewPosition p_gdObject p_animationBehavior p_rotationAdjustment) o))

    
(defn jm_hasCollisionMask_0 [this]
  (let []
        (if (and (and (some? (JR/fget this :rectangleArrayOfArrays)) (> (JR/alen (JR/fget this :rectangleArrayOfArrays)) 0)) (> (JR/alen (JR/aget* (JR/fget this :rectangleArrayOfArrays) 0)) 0))
            (do
            true)
            (do
            false))))

    
(defn jm_setGDObject_1 [this p_gdObject]
  (let [ l_gdObject p_gdObject l_size (volatile! nil) l_index (volatile! nil)]
        (JR/finc this :assignment 1 :int false)
        (JR/fset this :gamepadTester (JR/sget 'GDGamepadTester "NONE"))
        (JR/fset this :strokeSurface (JR/sget 'GDStrokeSurface "EMPTY"))
        (if (not (JR/eq (JR/fget this :skeleton) (JR/sget 'GDSkeletalSprite "EMPTY")))
            (do
            (JR/fset this :skeleton (JR/sget 'GDSkeletalSprite "EMPTY"))
            (JR/fset this :worldImage (GDGameLayer/jstatic_NO_WORLD_IMAGE))))
        (JR/fset this :spriteMask this)
        (JR/fset this :maskSource false)
        (vreset! l_size (JR/alen (JR/fget this :initIndexedAnimationInterfaceArrayP)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (GDGameLayer/jm_resetFrameTime_1 this (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) @l_index))
            (JR/invoke (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) @l_index) :jm_setFrame_1 (JR/invoke (JR/fget this :frameUtil) :jm_getFrameForAngle_2 (JR/i16 0) 1))))
        (JR/fset l_gdObject :angleP (JR/fget (JR/fget this :gdObject) :angleP))
        (JR/invoke (JR/invoke (JR/fget this :dimensionalBehavior) :jm_getAnimationBehavior_0) :jm_setAnimationArray_1 (JR/fget this :initIndexedAnimationInterfaceArrayP))
        (JR/invoke this :jm_setIndexedAnimationInterfaceArray_1 (JR/fget this :initIndexedAnimationInterfaceArrayP))
        (JR/invoke (JR/fget this :dimensionalBehavior) :jm_reset_2 this l_gdObject)
        (JR/fset this :gdObject l_gdObject)
        (JR/fset this :animationPaused false)
        (JR/fset this :projectWidth false)
        (JR/fset this :recolorizer (JR/sget 'GDRecolorizer "EMPTY"))
        (JR/fset this :mirrored false)
        (JR/fset this :emitters (GDGameLayer/jstatic_NO_EMITTERS))
        (JR/invoke this :jm_initPositionXYZ_3 (JR/fget (JR/fget this :gdObject) :xP) (JR/fget (JR/fget this :gdObject) :yP) (JR/fget (JR/fget this :gdObject) :zOrder))
        (JR/invoke this :jm_initPosition_0)
        (JR/invoke this :jm_setDestroyed_1 false)))
(JR/signature 'GDGameLayer :jm_setGDObject_1 "Lorg/allbinary/game/layout/GDObject;" 'jm_setGDObject_1)

    
(defn jm_set_1 [this p_gl]
  (let [ l_gl p_gl l_size (volatile! nil) l_openGLSurfaceChangedInterface (volatile! nil) l_index (volatile! nil)]
        (vreset! l_size (JR/alen (JR/fget this :initIndexedAnimationInterfaceArrayP)))
        (vreset! l_openGLSurfaceChangedInterface nil)
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_openGLSurfaceChangedInterface (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) @l_index))
            (JR/invoke @l_openGLSurfaceChangedInterface :jm_set_1 l_gl)))))
(JR/signature 'GDGameLayer :jm_set_1 "Ljavax/microedition/khronos/opengles/GL;" 'jm_set_1)

    
(defn jm_getVelocityProperties_0 [this]
  (let []
        (JR/fget this :velocityInterface)))

    
(defn jm_setRotation_1 [this p_angleAdjustment]
  (let [ l_angleAdjustment p_angleAdjustment]
        (JR/invoke (JR/invoke (JR/fget this :dimensionalBehavior) :jm_getAnimationBehavior_0) :jm_setRotation_2 this l_angleAdjustment)))
(JR/signature 'GDGameLayer :jm_setRotation_1 "S" 'jm_setRotation_1)

    
(defn jm_getInitIndexedAnimationInterfaceArray_0 [this]
  (let []
        (JR/fget this :initIndexedAnimationInterfaceArrayP)))

    
(defn jm_setIndexedAnimationInterfaceArray_1 [this p_animationInterface]
  (let [ l_animationInterface p_animationInterface]
        (JR/fset this :indexedAnimationInterfaceArrayP l_animationInterface)))
(JR/signature 'GDGameLayer :jm_setIndexedAnimationInterfaceArray_1 "[Lorg/allbinary/animation/IndexedAnimation;" 'jm_setIndexedAnimationInterfaceArray_1)

    
(defn jm_getIndexedAnimationInterfaceArray_0 [this]
  (let []
        (JR/fget this :indexedAnimationInterfaceArrayP)))

    
(defn jm_getIndexedAnimationInterface_0 [this]
  (let []
        (JR/aget* (JR/fget this :indexedAnimationInterfaceArrayP) (JR/fget (JR/fget this :gdObject) :animation))))

    
(defn jm_getCombatBaseBehavior_0 [this]
  (let []
        (JR/fget this :combatBaseBehaviorP)))

    
(defn jm_damage_2 [this p_damage p_damageType]
  (let [ l_damage p_damage l_damageType p_damageType]
        (JR/invoke (JR/invoke (JR/fget this :combatBaseBehaviorP) :jm_getDamageableBaseBehavior_0) :jm_damage_2 l_damage l_damageType)))
(JR/signature 'GDGameLayer :jm_damage_2 "II" 'jm_damage_2)

    
(defn jm_getDamage_1 [this p_damageType]
  (let [ l_damageType p_damageType]
        (JR/invoke (JR/invoke (JR/fget this :combatBaseBehaviorP) :jm_getDamageableBaseBehavior_0) :jm_getDamage_1 l_damageType)))
(JR/signature 'GDGameLayer :jm_getDamage_1 "I" 'jm_getDamage_1)

    
(defn jm_isDestroyed_0 [this]
  (let []
        (JR/invoke (JR/invoke (JR/fget this :combatBaseBehaviorP) :jm_getDestroyableBaseBehavior_0) :jm_isDestroyed_0)))

    
(defn jm_setDestroyed_1 [this p_destroyed]
  (let [ l_destroyed p_destroyed]
        (JR/invoke (JR/fget this :gameLayerList) :jm_remove_1 this)
        (JR/invoke (JR/fget this :gameLayerDestroyedList) :jm_add_1 this)
        (JR/invoke (JR/invoke (JR/fget this :combatBaseBehaviorP) :jm_getDestroyableBaseBehavior_0) :jm_setDestroyed_1 l_destroyed)))
(JR/signature 'GDGameLayer :jm_setDestroyed_1 "Z" 'jm_setDestroyed_1)

    
(defn jm_move_0 [this]
  (let [ l_velocityX (volatile! nil) l_velocityY (volatile! nil) l_scaleFactorValue (volatile! nil) l_x (volatile! nil) l_y (volatile! nil)]
        (vreset! l_velocityX (JR/invoke (JR/invoke (JR/fget this :velocityInterface) :jm_getVelocityXBasicDecimalP_0) :jm_getUnscaled_0))
        (vreset! l_velocityY (JR/invoke (JR/invoke (JR/fget this :velocityInterface) :jm_getVelocityYBasicDecimalP_0) :jm_getUnscaled_0))
        (JR/fset this :realX (unchecked-add (JR/fget this :realX) @l_velocityX))
        (JR/fset this :realY (unchecked-add (JR/fget this :realY) @l_velocityY))
        (vreset! l_scaleFactorValue (JR/fget (JR/fget this :scaleFactorFactory) :DEFAULT_SCALE_VALUE))
        (vreset! l_x (JR/i32 (JR/ldiv (JR/fget this :realX) @l_scaleFactorValue)))
        (vreset! l_y (JR/i32 (JR/ldiv (JR/fget this :realY) @l_scaleFactorValue)))
        (JR/invoke-super 'MultiPlayerGameLayer this :jm_setPosition_3 @l_x @l_y (JR/fget this :z))))

    
(defn jm_isMovingX_0 [this]
  (let []
        (JR/idiv (JR/invoke (JR/invoke (JR/fget this :velocityInterface) :jm_getVelocityXBasicDecimalP_0) :jm_getScaled_0) (JR/fget this :SCALE_FACTOR))))

    
(defn jm_isMovingY_0 [this]
  (let []
        (JR/idiv (JR/invoke (JR/invoke (JR/fget this :velocityInterface) :jm_getVelocityYBasicDecimalP_0) :jm_getScaled_0) (JR/fget this :SCALE_FACTOR))))

    
(defn jm_setPosition_3 [this p_x p_y p_z]
  (let [ l_x p_x l_y p_y l_z p_z l_scaleFactorValue (volatile! nil)]
        (JR/invoke-super 'MultiPlayerGameLayer this :jm_setPosition_3 l_x l_y l_z)
        (vreset! l_scaleFactorValue (JR/fget (JR/scall 'ScaleFactorFactory :jm_getInstance_0) :DEFAULT_SCALE_VALUE))
        (JR/fset this :realX (unchecked-int (unchecked-multiply l_x @l_scaleFactorValue)))
        (JR/fset this :realY (unchecked-int (unchecked-multiply l_y @l_scaleFactorValue)))))
(JR/signature 'GDGameLayer :jm_setPosition_3 "III" 'jm_setPosition_3)

    
(defn jm_AddForceUsingPolarCoordinates_3_oDDD [this p_angle p_length p_clearing]
  (let [ l_angle p_angle l_length p_length l_clearing p_clearing]
        (JR/invoke this :jm_AddForceUsingPolarCoordinates_3 (JR/f32 l_angle) (JR/f32 l_length) (JR/f32 l_clearing))))
(JR/signature 'GDGameLayer :jm_AddForceUsingPolarCoordinates_3 "DDD" 'jm_AddForceUsingPolarCoordinates_3_oDDD)

(declare jm_AddForceUsingPolarCoordinates_3_oDDD jm_AddForceUsingPolarCoordinates_3_oFFF)
(defn jm_AddForceUsingPolarCoordinates_3 [& jargs]
  (JR/overload "jm_AddForceUsingPolarCoordinates_3" [["DDD" jm_AddForceUsingPolarCoordinates_3_oDDD]["FFF" jm_AddForceUsingPolarCoordinates_3_oFFF]] (rest jargs) jargs))

    
(defn jm_AddForceUsingPolarCoordinates_3_oFFF [this p_angle p_length p_clearing]
  (let [ l_angle p_angle l_length p_length l_clearing p_clearing l_adjustedAngle (volatile! nil)]
        (vreset! l_adjustedAngle (JR/i16 (JR/d2i l_angle)))
        (JR/jwhile false false (> @l_adjustedAngle 359)
            (vreset! l_adjustedAngle (JR/i16 (unchecked-int (unchecked-subtract @l_adjustedAngle 360)))))
        (JR/jwhile false false (< @l_adjustedAngle 0)
            (vreset! l_adjustedAngle (JR/i16 (unchecked-int (unchecked-add @l_adjustedAngle 360)))))
        (JR/fset (JR/fget this :gdObject) :forceAngle @l_adjustedAngle)
        (JR/invoke (JR/fget this :velocityInterface) :jm_setVelocityi_3 (unchecked-multiply (JR/d2l l_length) (JR/fget this :SCALE_FACTOR2)) @l_adjustedAngle 0)
        (if (== l_clearing 1.0)
            (do
            (if (JR/eq (JR/fget this :processor) (JR/fget this :moveProcessor))
                (do
                (JR/fset this :processor (GDGameLayer_MoveAndUpdateProcessor/jnew_1 this this))))))))
(JR/signature 'GDGameLayer :jm_AddForceUsingPolarCoordinates_3 "FFF" 'jm_AddForceUsingPolarCoordinates_3_oFFF)

    
(defn jm_linearVelocityAngle_0 [this]
  (let [ l_vx (volatile! nil) l_vy (volatile! nil)]
        (vreset! l_vx (JR/invoke (JR/invoke (JR/invoke this :jm_getVelocityProperties_0) :jm_getVelocityXBasicDecimalP_0) :jm_getUnscaled_0))
        (vreset! l_vy (JR/invoke (JR/invoke (JR/invoke this :jm_getVelocityProperties_0) :jm_getVelocityYBasicDecimalP_0) :jm_getUnscaled_0))
        (JR/i32 (java.lang.Math/round (double (java.lang.Math/toDegrees (double (java.lang.Math/atan2 (double @l_vy) (double @l_vx)))))))))

    
(defn jm_StopForce_0 [this]
  (let []
        (JR/invoke (JR/fget this :velocityInterface) :jm_setVelocityi_3 0 0 0)))

    
(defn jm_AddForce_2_oDD [this p_x p_y]
  (let [ l_x p_x l_y p_y]
        (JR/invoke this :jm_AddForce_2 (JR/i32 (java.lang.Math/round (double l_x))) (JR/i32 (java.lang.Math/round (double l_y))))))
(JR/signature 'GDGameLayer :jm_AddForce_2 "DD" 'jm_AddForce_2_oDD)

(declare jm_AddForce_2_oDD jm_AddForce_2_oII)
(defn jm_AddForce_2 [& jargs]
  (JR/overload "jm_AddForce_2" [["DD" jm_AddForce_2_oDD]["II" jm_AddForce_2_oII]] (rest jargs) jargs))

    
(defn jm_AddForce_2_oII [this p_x p_y]
  (let [ l_x p_x l_y p_y]
        (JR/invoke (JR/invoke (JR/fget this :velocityInterface) :jm_getVelocityXBasicDecimalP_0) :jm_setint_1 (unchecked-int (unchecked-multiply l_x (JR/fget this :SCALE_FACTOR2))))
        (JR/invoke (JR/invoke (JR/fget this :velocityInterface) :jm_getVelocityYBasicDecimalP_0) :jm_setint_1 (unchecked-int (unchecked-multiply l_y (JR/fget this :SCALE_FACTOR2))))))
(JR/signature 'GDGameLayer :jm_AddForce_2 "II" 'jm_AddForce_2_oII)

    
(defn jm_rememberPlacement_0 [this]
  (let []
        (JR/fset this :placementX (JR/fget (JR/fget this :gdObject) :xP))
        (JR/fset this :placementY (JR/fget (JR/fget this :gdObject) :yP))
        (JR/fset this :hasPlacement true)))

    
(defn jm_restorePlacement_0 [this]
  (let []
        (if (not (JR/eq (JR/fget this :titleMenu) (JR/sget 'GDTitleMenu "EMPTY")))
            (do
            (JR/invoke (JR/fget this :titleMenu) :jm_reset_1 this)))
        (if (not (JR/eq (JR/fget this :upgradePicker) (JR/sget 'GDUpgradePicker "EMPTY")))
            (do
            (JR/invoke (JR/fget this :upgradePicker) :jm_reset_0)))
        (if (not (JR/eq (JR/fget this :characterSelector) (JR/sget 'GDCharacterSelector "EMPTY")))
            (do
            (JR/invoke (JR/fget this :characterSelector) :jm_reset_0)))
        (if (not (JR/eq (JR/fget this :gameOverDialog) (JR/sget 'GDGameOverDialog "EMPTY")))
            (do
            (JR/invoke (JR/fget this :gameOverDialog) :jm_reset_0)))
        (if (not (JR/eq (JR/fget this :dialogueBox) (JR/sget 'GDDialogueBox "EMPTY")))
            (do
            (JR/invoke (JR/fget this :dialogueBox) :jm_reset_0)))
        (JR/fset this :transition (JR/sget 'GDFlashTransition "NONE"))
        (JR/fset this :textEntryActive false)
        (JR/fset this :textEntryValue "")
        (if (not (JR/eq (JR/fget this :dialog) (JR/sget 'GDSettingsDialog "EMPTY")))
            (do
            (JR/invoke (JR/fget this :dialog) :jm_reset_1 this)))
        (if (not (JR/eq (JR/fget this :shop) (JR/sget 'GDShopDialog "EMPTY")))
            (do
            (JR/invoke (JR/fget this :shop) :jm_reset_1 this)))
        (JR/fset this :floatingLabel "")
        (if (JR/fget this :hasPlacement)
            (do
            (JR/invoke (JR/fget this :gdObject) :jm_setX_1 (JR/fget this :placementX))
            (JR/invoke (JR/fget this :gdObject) :jm_setY_1 (JR/fget this :placementY))
            (JR/invoke this :jm_updatePosition_0)))))

    
(defn jm_updatePosition_0 [this]
  (let []
        (JR/invoke this :jm_setPosition_3 (JR/fget (JR/fget this :gdObject) :xP) (JR/fget (JR/fget this :gdObject) :yP) (JR/fget (JR/fget this :gdObject) :zOrder))))

    
(defn jm_updateSize_0 [this]
  (let []
        (JR/invoke this :jm_setWidth_1 (JR/fget (JR/fget this :gdObject) :width))
        (JR/invoke this :jm_setHeight_1 (JR/fget (JR/fget this :gdObject) :height))))

    
(defn jm_process_1 [this p_timeDelta]
  (let [ l_timeDelta p_timeDelta]
        (JR/invoke (JR/fget this :processor) :jm_processt_1 l_timeDelta)))
(JR/signature 'GDGameLayer :jm_process_1 "J" 'jm_process_1)

    
(defn jm_updateGDObject_1 [this p_timeDelta]
  (let [ l_timeDelta p_timeDelta l_opacity (volatile! nil) l_size (volatile! nil) l_index (volatile! nil)]
        (JR/invoke (JR/fget this :gdObject) :jm_setX_1 (JR/fget this :x))
        (JR/invoke (JR/fget this :gdObject) :jm_setY_1 (JR/fget this :y))
        (JR/invoke this :jm_updateRotation_1 l_timeDelta)
        (vreset! l_opacity (JR/i32 (JR/fget (JR/fget this :gdObject) :opacity)))
        (if (< @l_opacity 0)
            (do
            (vreset! l_opacity 0)))
        (vreset! l_size (JR/alen (JR/fget this :initIndexedAnimationInterfaceArrayP)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) @l_index) :jm_setAlpha_1 @l_opacity)
            (JR/invoke (JR/fget this :scalableProcessor) :jm_process_2 this (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) @l_index))
            (if (not (JR/eq (JR/fget (JR/fget this :gdObject) :basicColor) (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :NULL_COLOR)))
                (do
                (JR/invoke (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) @l_index) :jm_changeBasicColor_1 (JR/fget (JR/fget this :gdObject) :basicColor))))))))
(JR/signature 'GDGameLayer :jm_updateGDObject_1 "J" 'jm_updateGDObject_1)

    
(defn jm_hasAnimationEnded_0 [this]
  (let [ l_current (volatile! nil)]
        (vreset! l_current (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) (JR/fget (JR/fget this :gdObject) :animation)))
        (JR/scall 'GDIndividualAnimationBehavior :jm_hasAnimationEnded_1 @l_current)))

    
(defn jm_resetFrameTime_1 [this p_animation]
  (let [ l_animation p_animation l_behavior (volatile! nil)]
        (if (JR/instance-of (JR/invoke l_animation :jm_getAnimationBehavior_0) 'IndexedAnimationBehavior)
            (do
            (vreset! l_behavior (JR/invoke l_animation :jm_getAnimationBehavior_0))
            (JR/fset @l_behavior :elapsedTime 0)))))
(JR/signature 'GDGameLayer :jm_resetFrameTime_1 "Lorg/allbinary/animation/IndexedAnimation;" 'jm_resetFrameTime_1)

    
(defn jm_pauseAnimation_0 [this]
  (let []
        (JR/fset this :pausedFrame (JR/invoke (JR/invoke this :jm_getIndexedAnimationInterface_0) :jm_getFrame_0))
        (JR/fset this :animationPaused true)))

    
(defn jm_changeFrame_1 [this p_frame]
  (let [ l_frame p_frame]
        (JR/invoke (JR/invoke this :jm_getIndexedAnimationInterface_0) :jm_setFrame_1 l_frame)
        (JR/fset this :pausedFrame l_frame)))
(JR/signature 'GDGameLayer :jm_changeFrame_1 "I" 'jm_changeFrame_1)

    
(defn jm_advanceSingleFrame_2 [this p_delta p_duration]
  (let [ l_delta p_delta l_duration p_duration]
        (if (not (== (JR/fget this :timedAnimation) (JR/fget (JR/fget this :gdObject) :animation)))
            (do
            (JR/fset this :timedAnimation (JR/fget (JR/fget this :gdObject) :animation))
            (JR/fset this :singleFrameElapsed 0)))
        (JR/fset this :singleFrameDuration l_duration)
        (if (and (and (not (JR/fget this :animationPaused)) (>= l_duration 0)) (< (JR/fget this :singleFrameElapsed) l_duration))
            (do
            (JR/fset this :singleFrameElapsed (unchecked-add (JR/fget this :singleFrameElapsed) (java.lang.Math/round (double (unchecked-multiply l_delta (abs (double (JR/c2i (JR/fget (JR/fget this :gdObject) :timeScale)))))))))))))
(JR/signature 'GDGameLayer :jm_advanceSingleFrame_2 "JI" 'jm_advanceSingleFrame_2)

    
(defn jm_singleFrameEnded_0 [this]
  (let [](JR/method
        (if (not (== (JR/fget this :timedAnimation) (JR/fget (JR/fget this :gdObject) :animation)))
            (do
            (JR/jreturn false)))
        (and (>= (JR/fget this :singleFrameDuration) 0) (>= (JR/fget this :singleFrameElapsed) (JR/fget this :singleFrameDuration))))))

    
(defn jm_resetAnimation_0 [this]
  (let []
        (JR/fset this :pausedFrame 0)
        (JR/fset this :timedAnimation (unchecked-int (unchecked-negate (JR/c2i 1))))
        (GDGameLayer/jm_resetFrameTime_1 this (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) (JR/fget (JR/fget this :gdObject) :animation)))
        (JR/invoke (JR/fget this :resetAnimationBehavior) :jm_resetAnimation_2 (JR/fget this :indexedAnimationInterfaceArrayP) (JR/fget (JR/fget this :gdObject) :animation))))

    
(defn jm_animate_1 [this p_timeDelta]
  (let [ l_timeDelta p_timeDelta l_current (volatile! nil) l_clip (volatile! nil)]
        (JR/invoke (JR/fget this :velocityBehavior) :jm_reduce_3 (JR/fget this :velocityInterface) 30 100)
        (if (not (JR/eq (JR/fget (JR/fget this :gdObject) :video) (JR/sget 'GDVideoTimeline "EMPTY")))
            (do
            (vreset! l_clip (JR/fget (JR/fget this :gdObject) :video))
            (JR/invoke @l_clip :jm_advance_1 l_timeDelta)
            (JR/fset (JR/fget this :gdObject) :animation (JR/invoke @l_clip :jm_strip_0))
            (JR/invoke this :jm_changeFrame_1 (JR/invoke @l_clip :jm_offset_0)))
            (if (JR/fget this :animationPaused)
            (do
            (vreset! l_current (JR/invoke this :jm_getIndexedAnimationInterface_0))
            (if (and (and (not (== (JR/invoke @l_current :jm_getFrame_0) (JR/fget this :pausedFrame))) (>= (JR/fget this :pausedFrame) 0)) (< (JR/fget this :pausedFrame) (JR/invoke @l_current :jm_getSize_0)))
                (do
                (JR/invoke @l_current :jm_setFrame_1 (JR/fget this :pausedFrame)))))
            (do
            (JR/invoke (JR/invoke (JR/fget this :dimensionalBehavior) :jm_getAnimationBehavior_0) :jm_animate_3 (JR/fget this :gdObject) (JR/fget this :initIndexedAnimationInterfaceArrayP) l_timeDelta))))
        (JR/invoke (JR/fget this :primitiveDrawing) :jm_nextFrame_0)))
(JR/signature 'GDGameLayer :jm_animate_1 "J" 'jm_animate_1)

    
(defn jm_updateRotation_1 [this p_timeDelta]
  (let [ l_timeDelta p_timeDelta]
        (JR/invoke (JR/fget this :dimensionalBehavior) :jm_updateRotation_2 this l_timeDelta)))
(JR/signature 'GDGameLayer :jm_updateRotation_1 "J" 'jm_updateRotation_1)

    
(defn jm_setScaleWidth_1 [this p_value]
  (let [ l_value p_value]
        (JR/fset (JR/fget this :gdObject) :scaleX l_value)
        (JR/fset this :projectWidth (and (JR/invoke (JR/scall 'GDCameraProjection :jm_getInstance_0) :jm_supportsWidthScale_0) (JR/eq (JR/fget this :scalableProcessor) (JR/scall 'ScalableBaseProcessor :jm_getInstance_0))))
        (if (not (JR/fget this :projectWidth))
            (do
            (JR/invoke this :jm_setScalable_0)
            (JR/invoke this :jm_updateGDObject_1 0)))
        (JR/invoke this :jm_updateSize_0)))
(JR/signature 'GDGameLayer :jm_setScaleWidth_1 "F" 'jm_setScaleWidth_1)

    
(defn jm_setScalable_0 [this]
  (let [ l_size (volatile! nil) l_index (volatile! nil)]
        (JR/fset this :projectWidth false)
        (if (JR/eq (JR/fget this :scalableProcessor) (JR/scall 'ScalableBaseProcessor :jm_getInstance_0))
            (do
            (vreset! l_size (JR/alen (JR/fget this :initIndexedAnimationInterfaceArrayP)))
            (do (vreset! l_index 0)
                (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
                (JR/invoke (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) @l_index) :jm_setMaxScale_2 5.0 5.0)))))
        (JR/fset this :scalableProcessor (JR/scall 'ScalableProcessor :jm_getInstance_0))))

    
(defn jm_isDestination_1 [this p_gdGameLayer]
  (let [ l_gdGameLayer p_gdGameLayer]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'GDGameLayer :jm_isDestination_1 "Lorg/allbinary/game/layer/GDGameLayer;" 'jm_isDestination_1)

    
(defn jm_AnimationFrameCount_0 [this]
  (let []
        (JR/invoke (JR/invoke this :jm_getIndexedAnimationInterface_0) :jm_getSize_0)))

    
(defn jm_paint_1 [this p_graphics]
  (let [ l_graphics p_graphics]
        (JR/invoke this :jm_paintView_4 l_graphics (JR/fget this :viewOriginX) (JR/fget this :viewOriginY) false)))
(JR/signature 'GDGameLayer :jm_paint_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_paint_1)

    
(defn jm_paintView_4 [this p_graphics p_originX p_originY p_captured]
  (let [ l_graphics p_graphics l_originX p_originX l_originY p_originY l_captured p_captured l_source (volatile! nil) l_mask (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_clipX (volatile! nil) l_clipY (volatile! nil) l_clipWidth (volatile! nil) l_clipHeight (volatile! nil) l_projection (volatile! nil) l_saved (volatile! nil)](JR/method
        (if (JR/fget this :maskSource)
            (do
            (JR/jreturn)))
        (vreset! l_source (JR/fget this :spriteMask))
        (if (or (or (JR/eq @l_source this) (not (JR/fget @l_source :maskSource))) (not (JR/eq (JR/fget @l_source :assignment) (JR/fget this :maskAssignment))))
            (do
            (GDGameLayer/jm_paintContents_4 this l_graphics l_originX l_originY l_captured)
            (JR/jreturn)))
        (vreset! l_mask (JR/fget @l_source :gdObject))
        (vreset! l_width (java.lang.Math/round (double (* (JR/fget @l_mask :width) (abs (JR/fget @l_mask :scaleX))))))
        (vreset! l_height (java.lang.Math/round (double (* (JR/fget @l_mask :height) (abs (JR/fget @l_mask :scaleY))))))
        (if (or (<= @l_width 0) (<= @l_height 0))
            (do
            (JR/jreturn)))
        (vreset! l_x (- (- (JR/invoke @l_source :jm_getXP_0) (if l_captured l_originX (JR/fget @l_source :viewOriginX))) (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i @l_width)) (JR/fget @l_mask :maskAnchorX)))))))
        (vreset! l_y (- (- (JR/invoke @l_source :jm_getYP_0) (if l_captured l_originY (JR/fget @l_source :viewOriginY))) (JR/i32 (java.lang.Math/round (double (* (double (JR/c2i @l_height)) (JR/fget @l_mask :maskAnchorY)))))))
        (vreset! l_clipX (JR/invoke l_graphics :jm_getClipX_0))
        (vreset! l_clipY (JR/invoke l_graphics :jm_getClipY_0))
        (vreset! l_clipWidth (JR/invoke l_graphics :jm_getClipWidth_0))
        (vreset! l_clipHeight (JR/invoke l_graphics :jm_getClipHeight_0))
        (vreset! l_projection (JR/scall 'GDCameraProjection :jm_getInstance_0))
        (vreset! l_saved (JR/invoke @l_projection :jm_clipViewport_5 l_graphics @l_x @l_y @l_width @l_height))
        (try (do
            (GDGameLayer/jm_paintContents_4 this l_graphics l_originX l_originY l_captured))
            (finally
            (JR/invoke @l_projection :jm_restoreViewport_6 l_graphics @l_saved @l_clipX @l_clipY @l_clipWidth @l_clipHeight))))))
(JR/signature 'GDGameLayer :jm_paintView_4 "Ljavax/microedition/lcdui/Graphics;IIZ" 'jm_paintView_4)

    
(defn jm_paintContents_4 [this p_graphics p_originX p_originY p_captured]
  (let [ l_graphics p_graphics l_originX p_originX l_originY p_originY l_captured p_captured l_viewPosition (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_zoom (volatile! nil) l_projection (volatile! nil) l_widthScale (volatile! nil) l_spriteGraphics (volatile! nil) l_palette (volatile! nil) l_fade (volatile! nil) l_previousAlpha (volatile! nil) l_width (volatile! nil) l_height (volatile! nil) l_left (volatile! nil) l_top (volatile! nil) l_clipWidth (volatile! nil) l_clipHeight (volatile! nil) l_saved (volatile! nil) l_transformed (volatile! nil) l_text (volatile! nil) l_textX (volatile! nil) l_textY (volatile! nil) l_image (volatile! nil) l_rgb (volatile! nil) l_opacity (volatile! nil) l_sx (volatile! nil) l_sy (volatile! nil) l_e (volatile! nil)](JR/method
        (if (not (JR/fget this :sceneLayerVisible))
            (do
            (JR/jreturn)))
        (if (not (== (JR/alen (JR/fget this :transition)) 0))
            (do
            (JR/invoke (JR/aget* (JR/fget this :transition) 0) :jm_paint_1 l_graphics)
            (JR/jreturn)))
        (if (not (JR/eq (JR/fget this :lightMap) (JR/sget 'GDLightMap "NONE")))
            (do
            (JR/invoke (JR/fget this :lightMap) :jm_paint_1 l_graphics)
            (JR/jreturn)))
        (if (not (JR/eq (JR/fget this :chatBubble) (JR/sget 'GDChatBubble "NONE")))
            (do
            (JR/invoke (JR/fget this :chatBubble) :jm_paint_2 l_graphics this)
            (JR/jreturn)))
        (try (do
            (JR/invoke-super 'MultiPlayerGameLayer this :jm_paintFirst_1 l_graphics)
            (vreset! l_viewPosition (JR/invoke this :jm_getViewPosition_0))
            (vreset! l_x (unchecked-int (unchecked-subtract (JR/invoke @l_viewPosition :jm_getX_0) l_originX)))
            (vreset! l_y (unchecked-int (unchecked-subtract (JR/invoke @l_viewPosition :jm_getY_0) l_originY)))
            (if (not (JR/eq (JR/fget this :strokeSurface) (JR/sget 'GDStrokeSurface "EMPTY")))
                (do
                (JR/invoke (JR/fget this :strokeSurface) :jm_paint_3 l_graphics @l_x @l_y)
                (JR/jreturn)))
            (if (and (and (not l_captured) (not (JR/eq (JR/fget this :renderView) (JR/sget 'GDRenderView "EMPTY")))) (JR/invoke (JR/fget this :renderView) :jm_paint_5 l_graphics @l_x @l_y (JR/fget (JR/fget this :gdObject) :width) (JR/fget (JR/fget this :gdObject) :height)))
                (do
                (JR/jreturn)))
            (vreset! l_zoom (if l_captured 1.0 (JR/fget this :viewZoom)))
            (vreset! l_projection (JR/scall 'GDCameraProjection :jm_getInstance_0))
            (vreset! l_widthScale (if (JR/fget this :projectWidth) (abs (JR/fget (JR/fget this :gdObject) :scaleX)) 1.0))
            (if (== @l_widthScale 0.0)
                (do
                (JR/jreturn)))
            (vreset! l_spriteGraphics (if (== @l_widthScale 1.0) l_graphics (JR/invoke @l_projection :jm_scaleWidth_3 l_graphics @l_widthScale @l_x)))
            (if (JR/fget this :mirrored)
                (do
                (JR/invoke @l_projection :jm_reflect_4 l_graphics @l_zoom @l_y (JR/fget (JR/fget this :gdObject) :height)))
                (if (not (== @l_zoom 1.0))
                (do
                (JR/invoke @l_projection :jm_transform_2 l_graphics @l_zoom))))
            (if (not (== (JR/fget this :sliderAngle) 0))
                (do
                (JR/invoke @l_projection :jm_rotateSlider_5 l_graphics @l_zoom (JR/fget this :sliderAngle) (unchecked-int (unchecked-add @l_x (JR/idiv (unchecked-int (unchecked-subtract (JR/invoke this :jm_getX2_0) (JR/invoke this :jm_getXP_0))) 2))) (unchecked-int (unchecked-add @l_y (JR/idiv (unchecked-int (unchecked-subtract (JR/invoke this :jm_getY2_0) (JR/invoke this :jm_getYP_0))) 2))))))
            (vreset! l_palette (JR/fget this :recolorizer))
            (vreset! l_fade (and (< (JR/fget (JR/fget this :gdObject) :opacity) 255) (if (JR/eq @l_palette (JR/sget 'GDRecolorizer "EMPTY")) (== (JR/alen (JR/fget this :worldImage)) 0) (or (JR/fget this :tiledImage) (> (JR/alen (JR/fget this :panelMargins)) 0)))))
            (vreset! l_previousAlpha (if @l_fade (JR/invoke @l_projection :jm_beginOpacity_2 l_graphics (max 0.0 (/ (double (JR/fget (JR/fget this :gdObject) :opacity)) 255.0))) 1.0))
            (try (do
                (if (not (JR/eq (JR/fget this :field) (JR/sget 'GDMarchingField "EMPTY")))
                    (do
                    (JR/invoke (JR/fget this :field) :jm_paintFill_1 l_graphics)))
                (if (and (not (JR/eq (JR/fget this :fieldMask) (JR/sget 'GDMarchingField "EMPTY"))) (> (JR/alen (JR/fget this :worldImage)) 0))
                    (do
                    (JR/invoke (JR/fget this :fieldMask) :jm_paint_4 @l_spriteGraphics (JR/aget* (JR/fget this :worldImage) 0) @l_x @l_y)
                    (JR/jreturn)))
                (if (not (== (JR/alen (JR/fget this :emitters)) 0))
                    (do
                    (JR/invoke (JR/aget* (JR/fget this :emitters) 0) :jm_paint_3 l_graphics @l_x @l_y)
                    (JR/jreturn)))
                (if (not (JR/eq (JR/fget this :pathOverlay) (JR/sget 'GDPathMotion "EMPTY")))
                    (do
                    (JR/invoke (JR/fget this :pathOverlay) :jm_paint_4 this l_graphics @l_x @l_y)))
                (if (not (JR/eq (JR/fget this :viewControl) (JR/sget 'GDViewControl "EMPTY")))
                    (do
                    (JR/invoke (JR/fget this :viewControl) :jm_paint_3 l_graphics @l_x @l_y)
                    (JR/jreturn)))
                (if (not (JR/eq (JR/fget this :dialogueBox) (JR/sget 'GDDialogueBox "EMPTY")))
                    (do
                    (JR/invoke (JR/fget this :dialogueBox) :jm_paint_5 l_graphics @l_x @l_y (JR/fget (JR/fget this :gdObject) :width) (JR/fget (JR/fget this :gdObject) :height))
                    (JR/jreturn)))
                (if (not (JR/eq (JR/fget this :gameOverDialog) (JR/sget 'GDGameOverDialog "EMPTY")))
                    (do
                    (JR/invoke (JR/fget this :gameOverDialog) :jm_paint_5 l_graphics @l_x @l_y (JR/fget (JR/fget this :gdObject) :width) (JR/fget (JR/fget this :gdObject) :height))
                    (JR/jreturn)))
                (if (not (JR/eq (JR/fget this :questPanel) (JR/sget 'GDQuestUI_Panel "EMPTY")))
                    (do
                    (JR/invoke (JR/fget this :questPanel) :jm_paint_3 l_graphics @l_x @l_y)
                    (JR/jreturn)))
                (if (not (JR/eq (JR/fget this :characterSelector) (JR/sget 'GDCharacterSelector "EMPTY")))
                    (do
                    (JR/invoke (JR/fget this :characterSelector) :jm_paint_3 l_graphics @l_x @l_y)
                    (JR/jreturn)))
                (if (not (JR/eq (JR/fget this :weaponHud) (JR/sget 'GDWeaponHud "EMPTY")))
                    (do
                    (JR/invoke (JR/fget this :weaponHud) :jm_paint_4 l_graphics @l_x @l_y (java.lang.System/currentTimeMillis))
                    (JR/jreturn)))
                (if (> (JR/alen (JR/fget this :gamepadTester)) 0)
                    (do
                    (JR/invoke (JR/aget* (JR/fget this :gamepadTester) 0) :jm_paint_4 l_graphics this @l_x @l_y)
                    (JR/jreturn)))
                (if (not (JR/eq (JR/fget this :upgradePicker) (JR/sget 'GDUpgradePicker "EMPTY")))
                    (do
                    (JR/invoke (JR/fget this :upgradePicker) :jm_paint_5 l_graphics @l_x @l_y (JR/fget (JR/fget this :gdObject) :width) (JR/fget (JR/fget this :gdObject) :height))
                    (JR/jreturn)))
                (if (not (JR/eq (JR/fget this :abilities) (JR/sget 'GDAbilityBar "EMPTY")))
                    (do
                    (JR/invoke (JR/fget this :abilities) :jm_paint_3 l_graphics @l_x @l_y)
                    (JR/jreturn)))
                (if (and (not (JR/eq (JR/fget this :buttonEffect) (JR/sget 'GDButtonEffect "EMPTY"))) (JR/invoke (JR/fget this :buttonEffect) :jm_paint_3 l_graphics @l_x @l_y))
                    (do
                    (JR/jreturn)))
                (if (not (JR/eq (JR/fget this :scrollView) (JR/sget 'GDScrollView "EMPTY")))
                    (do
                    (JR/invoke (JR/fget this :scrollView) :jm_paint_3 l_graphics @l_x @l_y)
                    (JR/jreturn)))
                (if (and (not (JR/eq (JR/fget this :styledText) (JR/sget 'GDRichText "NONE"))) (JR/invoke (JR/fget this :styledText) :jm_paint_4 l_graphics this @l_x @l_y))
                    (do
                    (JR/invoke (JR/fget this :primitiveDrawing) :jm_paintXY_3 l_graphics @l_x @l_y))
                    (if (or (> (JR/alen (JR/fget this :worldImage)) 0) (not (JR/eq @l_palette (JR/sget 'GDRecolorizer "EMPTY"))))
                    (do
                    (vreset! l_image (if (JR/eq @l_palette (JR/sget 'GDRecolorizer "EMPTY")) (JR/aget* (JR/fget this :worldImage) 0) (JR/invoke @l_palette :jm_frame_2 (JR/fget (JR/fget this :gdObject) :animation) (JR/invoke (JR/invoke this :jm_getIndexedAnimationInterface_0) :jm_getFrame_0))))
                    (if (JR/fget this :pathFrame)
                        (do
                        (vreset! l_sx (abs (JR/fget (JR/fget this :gdObject) :scaleX)))
                        (vreset! l_sy (abs (JR/fget (JR/fget this :gdObject) :scaleY)))
                        (JR/invoke @l_image :jm_draw_6 l_graphics (unchecked-int (unchecked-subtract @l_x (JR/i32 (java.lang.Math/round (double (* (JR/fget this :pathOriginX) (double (JR/c2i @l_sx)))))))) (unchecked-int (unchecked-subtract @l_y (JR/i32 (java.lang.Math/round (double (* (JR/fget this :pathOriginY) (double (JR/c2i @l_sy)))))))) (JR/invoke (JR/fget this :gdObject) :jm_Angle_0) (java.lang.Math/round (double (* (JR/fget (JR/fget this :gdObject) :width) @l_sx))) (java.lang.Math/round (double (* (JR/fget (JR/fget this :gdObject) :height) @l_sy)))))
                        (if (> (JR/alen (JR/fget this :panelMargins)) 0)
                        (do
                        (JR/invoke @l_image :jm_panel_7 l_graphics @l_x @l_y (JR/fget (JR/fget this :gdObject) :width) (JR/fget (JR/fget this :gdObject) :height) (JR/fget this :panelMargins) (JR/fget this :panelTiled)))
                        (if (JR/fget this :tiledImage)
                        (do
                        (JR/invoke @l_image :jm_tile_8 l_graphics @l_x @l_y (JR/fget (JR/fget this :gdObject) :width) (JR/fget (JR/fget this :gdObject) :height) (JR/d2i (java.lang.Math/floor (double (JR/fget this :textureOffsetX)))) (JR/d2i (java.lang.Math/floor (double (JR/fget this :textureOffsetY)))) (JR/i32 (JR/fget (JR/fget this :gdObject) :opacity))))
                        (do
                        (vreset! l_rgb (if (JR/eq (JR/fget (JR/fget this :gdObject) :basicColor) (JR/fget (JR/scall 'BasicColorFactory :jm_getInstance_0) :NULL_COLOR)) (unchecked-int 0xffffff) (bit-and (JR/invoke (JR/fget (JR/fget this :gdObject) :basicColor) :jm_intValue_0) (unchecked-int 0xffffff))))
                        (vreset! l_opacity (max 0 (min 255 (JR/i32 (JR/fget (JR/fget this :gdObject) :opacity)))))
                        (if (and (and (and (and (and (and (and (JR/eq (JR/fget this :worldImage) (JR/fget (JR/fget this :gdObject) :sharedFrame)) (> (JR/alen (JR/fget this :worldImage)) 0)) (JR/eq @l_palette (JR/sget 'GDRecolorizer "EMPTY"))) (== @l_rgb (unchecked-int 0xffffff))) (== @l_opacity 255)) (== (JR/invoke (JR/fget this :gdObject) :jm_Angle_0) 0)) (JR/eq (JR/fget (JR/fget this :gdObject) :width) (JR/invoke (JR/invoke @l_image :jm_getSource_0) :jm_getWidth_0))) (JR/eq (JR/fget (JR/fget this :gdObject) :height) (JR/invoke (JR/invoke @l_image :jm_getSource_0) :jm_getHeight_0)))
                            (do
                            (JR/invoke l_graphics :jm_drawImage_4 (JR/invoke @l_image :jm_getSource_0) @l_x @l_y (bit-or (JR/sget 'Graphics "LEFT") (JR/sget 'Graphics "TOP"))))
                            (do
                            (JR/invoke @l_image :jm_draw_7 l_graphics (unchecked-int (unchecked-subtract @l_x (JR/invoke (JR/fget this :skeleton) :jm_offsetX_1 (JR/fget (JR/fget this :gdObject) :width)))) (unchecked-int (unchecked-subtract @l_y (JR/invoke (JR/fget this :skeleton) :jm_offsetY_1 (JR/fget (JR/fget this :gdObject) :height)))) (JR/invoke (JR/fget this :gdObject) :jm_Angle_0) (JR/fget (JR/fget this :gdObject) :width) (JR/fget (JR/fget this :gdObject) :height) (bit-or (JR/ishl @l_opacity 24) @l_rgb)))))))))
                    (if (JR/eq (JR/fget this :bitmapText) (JR/sget 'GDBitmapText "EMPTY"))
                    (do
                    (if (JR/fget this :centeredTextBox)
                        (do
                        (vreset! l_text (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) 0))
                        (vreset! l_textX (JR/add @l_x (JR/div (- (JR/fget (JR/fget this :gdObject) :width) (JR/invoke @l_text :jm_getWidth_0)) 2)))
                        (vreset! l_textY (unchecked-int (unchecked-subtract @l_y (JR/idiv (JR/invoke @l_text :jm_getFontHeight_0) 2))))
                        (JR/invoke (JR/aget* (JR/fget this :indexedAnimationInterfaceArrayP) (JR/fget (JR/fget this :gdObject) :animation)) :jm_paintXY_3 @l_spriteGraphics @l_textX @l_textY))
                        (if (> (JR/fget this :spriteRasterWidth) 0)
                        (do
                        (vreset! l_width (JR/fget (JR/fget this :gdObject) :width))
                        (vreset! l_height (JR/fget (JR/fget this :gdObject) :height))
                        (vreset! l_left (JR/invoke @l_spriteGraphics :jm_getClipX_0))
                        (vreset! l_top (JR/invoke @l_spriteGraphics :jm_getClipY_0))
                        (vreset! l_clipWidth (JR/invoke @l_spriteGraphics :jm_getClipWidth_0))
                        (vreset! l_clipHeight (JR/invoke @l_spriteGraphics :jm_getClipHeight_0))
                        (vreset! l_saved (JR/invoke @l_projection :jm_clipViewport_5 @l_spriteGraphics @l_x @l_y @l_width @l_height))
                        (try (do
                            (vreset! l_transformed (JR/invoke @l_projection :jm_viewport_5 @l_spriteGraphics @l_x @l_y (/ (double (JR/f32 @l_width)) (JR/f32 (JR/fget this :spriteRasterWidth))) (/ (double (JR/f32 @l_height)) (JR/f32 (JR/fget this :spriteRasterHeight)))))
                            (JR/invoke (JR/aget* (JR/fget this :indexedAnimationInterfaceArrayP) (JR/fget (JR/fget this :gdObject) :animation)) :jm_paintXY_3 @l_spriteGraphics (if @l_transformed 0 @l_x) (if @l_transformed 0 @l_y)))
                            (finally
                            (JR/invoke @l_projection :jm_restoreViewport_6 @l_spriteGraphics @l_saved @l_left @l_top @l_clipWidth @l_clipHeight))))
                        (do
                        (JR/invoke (JR/aget* (JR/fget this :indexedAnimationInterfaceArrayP) (JR/fget (JR/fget this :gdObject) :animation)) :jm_paintXY_3 @l_spriteGraphics @l_x @l_y))))
                    (JR/invoke (JR/fget this :primitiveDrawing) :jm_paintXY_3 l_graphics @l_x @l_y))
                    (if (> (JR/fget (JR/fget this :gdObject) :opacity) 0)
                    (do
                    (JR/invoke (JR/fget this :bitmapText) :jm_paint_3 l_graphics @l_x @l_y)))))))
                (finally
                (if @l_fade
                    (do
                    (JR/invoke @l_projection :jm_endOpacity_2 l_graphics @l_previousAlpha)))
                (if (or (or (not (== (JR/fget this :sliderAngle) 0)) (JR/fget this :mirrored)) (not (== @l_zoom 1.0)))
                    (do
                    (JR/invoke @l_projection :jm_transform_2 l_graphics 1.0)))))
            (if (not (JR/eq (JR/fget this :titleMenu) (JR/sget 'GDTitleMenu "EMPTY")))
                (do
                (JR/invoke (JR/fget this :titleMenu) :jm_paint_3 l_graphics @l_x @l_y)))
            (if (not (JR/eq (JR/fget this :dialog) (JR/sget 'GDSettingsDialog "EMPTY")))
                (do
                (JR/invoke (JR/fget this :dialog) :jm_paint_3 l_graphics @l_x @l_y)))
            (if (not (JR/eq (JR/fget this :shop) (JR/sget 'GDShopDialog "EMPTY")))
                (do
                (JR/invoke (JR/fget this :shop) :jm_paint_3 l_graphics @l_x @l_y)))
            (if (not (JR/invoke (JR/fget this :floatingLabel) :jm_isEmpty_0))
                (do
                (JR/scall 'GDShopDialog :jm_paintNotice_4 l_graphics @l_x @l_y (JR/fget this :floatingLabel))))
            (if (not (JR/eq (JR/fget this :selector) (JR/sget 'GDLevelSelector "NONE")))
                (do
                (JR/invoke (JR/fget this :selector) :jm_paint_3 l_graphics @l_x @l_y)))
            (if (not (JR/eq (JR/fget this :minimap) (JR/sget 'GDMinimap "NONE")))
                (do
                (JR/invoke (JR/fget this :minimap) :jm_paint_3 l_graphics @l_x @l_y)))
            (if (and (and (and (not l_captured) (not (JR/scall 'AndroidUtil :jm_isAndroid_0))) (JR/eq (JR/fget this :bitmapText) (JR/sget 'GDBitmapText "EMPTY"))) (== (JR/alen (JR/fget this :worldImage)) 0))
                (do
                (JR/invoke this :jm_paintDebug_1 l_graphics))))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "paint" @l_e)) :else (throw jt))))))))
(JR/signature 'GDGameLayer :jm_paintContents_4 "Ljavax/microedition/lcdui/Graphics;IIZ" 'jm_paintContents_4)

    
(defn jm_paintThreed_1 [this p_graphics]
  (let [ l_graphics p_graphics l_viewPosition (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_z (volatile! nil) l_e (volatile! nil)](JR/method
        (if (not (JR/fget this :sceneLayerVisible))
            (do
            (JR/jreturn)))
        (try (do
            (vreset! l_viewPosition (JR/invoke this :jm_getViewPosition_0))
            (vreset! l_x (unchecked-int (unchecked-subtract (JR/invoke @l_viewPosition :jm_getX_0) (JR/fget this :viewOriginX))))
            (vreset! l_y (unchecked-int (unchecked-subtract (JR/invoke @l_viewPosition :jm_getY_0) (JR/fget this :viewOriginY))))
            (vreset! l_z (JR/invoke @l_viewPosition :jm_getZ_0))
            (JR/invoke (JR/aget* (JR/fget this :indexedAnimationInterfaceArrayP) (JR/fget (JR/fget this :gdObject) :animation)) :jm_paintThreedXYZ_4 l_graphics @l_x @l_y @l_z)
            (JR/invoke (JR/fget this :primitiveDrawing) :jm_paintThreedXYZ_4 l_graphics @l_x @l_y @l_z))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "paintThreed" @l_e)) :else (throw jt))))))))
(JR/signature 'GDGameLayer :jm_paintThreed_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_paintThreed_1)

    
(defn jm_paintPoints_1 [this p_graphics]
  (let [ l_graphics p_graphics]
        nil))
(JR/signature 'GDGameLayer :jm_paintPoints_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_paintPoints_1)

    
(defn jm_paintAngle_2 [this p_angle p_graphics]
  (let [ l_angle p_angle l_graphics p_graphics l_adjustedAngle (volatile! nil)]
        (vreset! l_adjustedAngle l_angle)))
(JR/signature 'GDGameLayer :jm_paintAngle_2 "SLjavax/microedition/lcdui/Graphics;" 'jm_paintAngle_2)

    
(defn jm_paintDebug_1 [this p_graphics]
  (let [ l_graphics p_graphics](JR/method
        (if (not (JR/fget this :sceneLayerVisible))
            (do
            (JR/jreturn)))
        (JR/invoke-super 'MultiPlayerGameLayer this :jm_paintDebug_1 l_graphics)
        (JR/invoke (JR/invoke this :jm_getCollidableInferface_0) :jm_paint_2 this l_graphics))))
(JR/signature 'GDGameLayer :jm_paintDebug_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_paintDebug_1)

    
(defn jm_setBasicColor_1 [this p_basicColor]
  (let [ l_basicColor p_basicColor]
        (JR/invoke (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) 0) :jm_setBasicColorP_1 l_basicColor)))
(JR/signature 'GDGameLayer :jm_setBasicColor_1 "Lorg/allbinary/graphics/color/BasicColor;" 'jm_setBasicColor_1)

    
(defn jm_setBackgroundBasicColor_1 [this p_basicColor]
  (let [ l_basicColor p_basicColor]
        (JR/invoke (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) 0) :jm_setBackgroundBasicColorP_1 l_basicColor)))
(JR/signature 'GDGameLayer :jm_setBackgroundBasicColor_1 "Lorg/allbinary/graphics/color/BasicColor;" 'jm_setBackgroundBasicColor_1)

    
(defn jm_setText_1_oI [this p_value]
  (let [ l_value p_value]
        (JR/invoke this :jm_setText_1 (JR/s l_value))))
(JR/signature 'GDGameLayer :jm_setText_1 "I" 'jm_setText_1_oI)

(declare jm_setText_1_oI jm_setText_1_oLjava_lang_String_)
(defn jm_setText_1 [& jargs]
  (JR/overload "jm_setText_1" [["I" jm_setText_1_oI]["Ljava/lang/String;" jm_setText_1_oLjava_lang_String_]] (rest jargs) jargs))

    
(defn jm_setText_1_oLjava_lang_String_ [this p_text]
  (let [ l_text p_text l_textInterface (volatile! nil)]
        (vreset! l_textInterface (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) 0))
        (if (nil? l_text)
            (do
            (JR/invoke @l_textInterface :jm_setTextWithOnMeasure_2 (JR/fget (JR/fget this :stringUtil) :EMPTY_STRING) (JR/fget this :textChangeListener)))
            (do
            (JR/invoke @l_textInterface :jm_setTextWithOnMeasure_2 l_text (JR/fget this :textChangeListener))))))
(JR/signature 'GDGameLayer :jm_setText_1 "Ljava/lang/String;" 'jm_setText_1_oLjava_lang_String_)

    
(defn jm_onMeasure_0 [this]
  (let []
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))

    
(defn jm_Text_0 [this]
  (let [ l_textInterface (volatile! nil)](JR/method
        (if (JR/fget this :textEntryActive)
            (do
            (JR/jreturn (JR/fget this :textEntryValue))))
        (vreset! l_textInterface (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) 0))
        (JR/invoke @l_textInterface :jm_getText_0))))

    
(defn jm_getDimensionalBehavior_0 [this]
  (let []
        (JR/fget this :dimensionalBehavior)))

    
(defn jm_setValue_1 [this p_value]
  (let [ l_value p_value]
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))
(JR/signature 'GDGameLayer :jm_setValue_1 "I" 'jm_setValue_1)

    
(defn jm_Value_0 [this]
  (let []
        (JR/jthrow (JR/jvm-new java.lang.RuntimeException))))

    
(defn jm_toStringAppend_1 [this p_stringBuffer]
  (let [ l_stringBuffer p_stringBuffer]
        (JR/invoke-super 'MultiPlayerGameLayer this :jm_toStringAppend_1 l_stringBuffer)
        (if (some? (JR/fget this :dimensionalBehavior))
            (do
            (JR/invoke (JR/invoke (JR/fget this :dimensionalBehavior) :jm_getAnimationBehavior_0) :jm_toString_2 (JR/fget this :gdObject) l_stringBuffer)))
        (JR/invoke l_stringBuffer :jm_append_1 (JR/to-string-of (JR/fget this :gdObject)))))
(JR/signature 'GDGameLayer :jm_toStringAppend_1 "Lorg/allbinary/logic/string/StringMaker;" 'jm_toStringAppend_1)

    
(defn jm_toString_0 [this]
  (let [ l_stringBuffer (volatile! nil)]
        (vreset! l_stringBuffer (StringMaker/jnew_0))
        (JR/invoke this :jm_toStringAppend_1 @l_stringBuffer)
        (JR/to-string-of @l_stringBuffer)))


(ns GDGameLayer_MoveProcessor)

(JR/register 'GDGameLayer_MoveProcessor 'Processor '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gameLayer nil)
  this)

        
(defn jinit_1 [this p_gameLayer]
  (let [ l_gameLayer p_gameLayer]
    (Processor/jinit_0 this) (jinitfields this)
            (JR/fset this :gameLayer l_gameLayer))
  this)

(defn jnew_1 [jouter p_gameLayer ]
  (let [o (JR/alloc 'GDGameLayer_MoveProcessor)] (JR/fset o :jouter jouter) (jinit_1 o p_gameLayer) o))

        
(defn jm_processt_1 [this p_timeDelta]
  (let [ l_timeDelta p_timeDelta]
            (JR/invoke (JR/fget this :gameLayer) :jm_move_0)))
(JR/signature 'GDGameLayer_MoveProcessor :jm_processt_1 "J" 'jm_processt_1)


(ns GDGameLayer_MoveAndUpdateProcessor)

(JR/register 'GDGameLayer_MoveAndUpdateProcessor 'Processor '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gameLayer nil)
  this)

        
(defn jinit_1 [this p_gameLayer]
  (let [ l_gameLayer p_gameLayer]
    (Processor/jinit_0 this) (jinitfields this)
            (JR/fset this :gameLayer l_gameLayer))
  this)

(defn jnew_1 [jouter p_gameLayer ]
  (let [o (JR/alloc 'GDGameLayer_MoveAndUpdateProcessor)] (JR/fset o :jouter jouter) (jinit_1 o p_gameLayer) o))

        
(defn jm_processt_1 [this p_timeDelta]
  (let [ l_timeDelta p_timeDelta]
            (JR/invoke (JR/fget this :gameLayer) :jm_move_0)
            (JR/invoke (JR/fget this :gameLayer) :jm_updateGDObject_1 l_timeDelta)))
(JR/signature 'GDGameLayer_MoveAndUpdateProcessor :jm_processt_1 "J" 'jm_processt_1)


(ns GDGameLayer_GDTextChangeListener)

(JR/register 'GDGameLayer_GDTextChangeListener 'TextChangeListener '[])

(def jclinit-state (atom 0))
(declare jclinit)

(defn jclinit_p1 []
  (let [this nil]
    nil))

(defn jclinit [] (jclinit_p1) nil)

(defn jinitfields [this]
  (JR/fdefault this :gameLayer nil)
  this)

        
(defn jinit_1 [this p_gameLayer]
  (let [ l_gameLayer p_gameLayer]
    (TextChangeListener/jinit_0 this) (jinitfields this)
            (JR/fset this :gameLayer l_gameLayer))
  this)

(defn jnew_1 [jouter p_gameLayer ]
  (let [o (JR/alloc 'GDGameLayer_GDTextChangeListener)] (JR/fset o :jouter jouter) (jinit_1 o p_gameLayer) o))

        
(defn jm_onMeasure_0 [this]
  (let []
            (if (not (JR/fget (JR/fget this :gameLayer) :centeredTextBox))
                (do
                (JR/invoke (JR/fget this :gameLayer) :jm_onMeasure_0)))))



