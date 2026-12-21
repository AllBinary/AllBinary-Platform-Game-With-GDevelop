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
(def jclinit-state (atom 0))
(declare jclinit)
(defn jstatic_HACK_ANIMATION_NAME [] (JR/ensure-init jclinit-state jclinit) @jsv_HACK_ANIMATION_NAME)
(defn jstatic_set_HACK_ANIMATION_NAME [v] (JR/ensure-init jclinit-state jclinit) (reset! jsv_HACK_ANIMATION_NAME v))

(defn jclinit_p1 []
  (let [this nil]
    (reset! jsv_HACK_ANIMATION_NAME "ttack")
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
  (JR/fdefault this :gdObject nil)
  (JR/fdefault this :primitiveDrawing nil)
  (JR/fdefault this :scalableProcessor nil)
  (JR/fdefault this :moveProcessor nil)
  (JR/fdefault this :processor nil)
  (JR/fdefault this :velocityBehavior nil)
  (JR/fdefault this :textChangeListener nil)
    (JR/fset this :stringUtil (JR/scall 'StringUtil :jm_getInstance_0))
    (JR/fset this :frameUtil (JR/scall 'FrameUtil :jm_getInstance_0))
    (JR/fset this :scaleFactorFactory (JR/scall 'ScaleFactorFactory :jm_getInstance_0))
    (JR/fset this :SCALE_FACTOR (JR/fget (JR/fget this :scaleFactorFactory) :DEFAULT_SCALE_FACTOR))
    (JR/fset this :SCALE_FACTOR2 (unchecked-int (unchecked-multiply (JR/fget this :SCALE_FACTOR) 2)))
    (JR/fset this :quarterWidth (- (JR/ishr (JR/invoke this :jm_getHalfWidth_0) 1) 1))
    (JR/fset this :quarterHeight (- (JR/ishr (JR/invoke this :jm_getHalfHeight_0) 1) 1))
    (JR/fset this :indexedAnimationInterfaceArrayP (JR/sget 'NullIndexedAnimationFactory "NULL_INDEXED_ANIMATION_ARRAY"))
    (JR/fset this :linkedGDGameLayerList (BasicArrayListD/jnew_0))
    (JR/fset this :scalableProcessor (JR/scall 'ScalableBaseProcessor :jm_getInstance_0))
    (JR/fset this :moveProcessor (GDGameLayer_MoveProcessor/jnew_1 this this))
    (JR/fset this :processor (JR/fget this :moveProcessor))
    (JR/fset this :velocityBehavior (JR/sget 'DragVelocityBehavior "instance"))
    (JR/fset this :textChangeListener (GDGameLayer_GDTextChangeListener/jnew_1 this this))
  this)

    
(defn jinit_16 [this p_primitiveDrawing p_gameLayerList p_gameLayerDestroyedList p_behaviorList p_velocityInterface p_remoteInfo p_groupInterface p_gdName p_animationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray p_layerInfo p_rectangleArrayOfArrays p_viewPosition p_gdObject p_animationBehavior p_rotationAdjustment]
  (let [ l_primitiveDrawing p_primitiveDrawing l_gameLayerList p_gameLayerList l_gameLayerDestroyedList p_gameLayerDestroyedList l_behaviorList p_behaviorList l_velocityInterface p_velocityInterface l_remoteInfo p_remoteInfo l_groupInterface p_groupInterface l_gdName p_gdName l_animationInterfaceFactoryInterfaceArray p_animationInterfaceFactoryInterfaceArray l_proceduralAnimationInterfaceFactoryInterfaceArray p_proceduralAnimationInterfaceFactoryInterfaceArray l_layerInfo p_layerInfo l_rectangleArrayOfArrays p_rectangleArrayOfArrays l_viewPosition p_viewPosition l_gdObject p_gdObject l_animationBehavior p_animationBehavior l_rotationAdjustment p_rotationAdjustment l_size (volatile! nil) l_animationName (volatile! nil) l_scaleProperties (volatile! nil) l_index (volatile! nil) l_dimensionalBehavior (volatile! nil)]
        (MultiPlayerGameLayer/jinit_5 this l_remoteInfo l_groupInterface l_gdName l_layerInfo l_viewPosition) (jinitfields this)
        (JR/fset this :primitiveDrawing l_primitiveDrawing)
        (JR/fset this :gameLayerList l_gameLayerList)
        (JR/fset this :gameLayerDestroyedList l_gameLayerDestroyedList)
        (JR/fset this :behaviorList l_behaviorList)
        (JR/fset this :gdObject l_gdObject)
        (JR/fset this :velocityInterface l_velocityInterface)
        (JR/invoke this :jm_initPositionXYZ_3 (JR/fget (JR/fget this :gdObject) :xP) (JR/fget (JR/fget this :gdObject) :yP) (JR/fget (JR/fget this :gdObject) :zOrder))
        (JR/invoke this :jm_initPosition_0)
        (vreset! l_size (JR/alen l_animationInterfaceFactoryInterfaceArray))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (vreset! l_animationName (JR/invoke (JR/fget this :gdObject) :jm_getAnimationFromIndex_1 @l_index))
            (vreset! l_scaleProperties (ScaleProperties/jnew_0))
            (JR/fset @l_scaleProperties :scaleX (* (JR/fget (JR/fget this :gdObject) :initScaleX) (JR/fget (JR/fget this :gdObject) :customScale)))
            (JR/fset @l_scaleProperties :scaleY (* (JR/fget (JR/fget this :gdObject) :initScaleY) (JR/fget (JR/fget this :gdObject) :customScale)))
            (JR/fset @l_scaleProperties :scaleWidth (JR/invoke (JR/fget this :gdObject) :jm_Width_1 (JR/sget 'NullGraphics "NULL_GRAPHICS")))
            (JR/fset @l_scaleProperties :scaleHeight (JR/invoke (JR/fget this :gdObject) :jm_Height_1 (JR/sget 'NullGraphics "NULL_GRAPHICS")))
            (if (and (not (JR/eq @l_animationName (JR/fget (JR/scall 'StringUtil :jm_getInstance_0) :EMPTY_STRING))) (>= (JR/invoke @l_animationName :jm_indexOf_1 (GDGameLayer/jstatic_HACK_ANIMATION_NAME)) 0))
                (do
                (JR/fset @l_scaleProperties :shouldScale true)))
            (JR/invoke (JR/aget* l_animationInterfaceFactoryInterfaceArray @l_index) :jm_setInitialScale_1 @l_scaleProperties)))
        (JR/fset this :initIndexedAnimationInterfaceArrayP (JR/invoke l_animationBehavior :jm_init_2 (JR/fget this :gdObject) l_animationInterfaceFactoryInterfaceArray))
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
        (vreset! l_size (JR/alen (JR/fget this :initIndexedAnimationInterfaceArrayP)))
        (do (vreset! l_index 0)
            (JR/jfor false false (< @l_index @l_size) (do (JR/vinc l_index 1 :int false))
            (JR/invoke (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) @l_index) :jm_setFrame_1 (JR/invoke (JR/fget this :frameUtil) :jm_getFrameForAngle_2 (JR/i16 0) 1))))
        (JR/fset l_gdObject :angleP (JR/fget (JR/fget this :gdObject) :angleP))
        (JR/invoke (JR/invoke (JR/fget this :dimensionalBehavior) :jm_getAnimationBehavior_0) :jm_setAnimationArray_1 (JR/fget this :initIndexedAnimationInterfaceArrayP))
        (JR/invoke this :jm_setIndexedAnimationInterfaceArray_1 (JR/fget this :initIndexedAnimationInterfaceArrayP))
        (JR/invoke (JR/fget this :dimensionalBehavior) :jm_reset_2 this l_gdObject)
        (JR/fset this :gdObject l_gdObject)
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
        (JR/i32 (JR/div (JR/invoke (JR/invoke (JR/fget this :velocityInterface) :jm_getVelocityXBasicDecimalP_0) :jm_getScaled_0) (JR/fget this :SCALE_FACTOR)))))

    
(defn jm_isMovingY_0 [this]
  (let []
        (JR/i32 (JR/div (JR/invoke (JR/invoke (JR/fget this :velocityInterface) :jm_getVelocityYBasicDecimalP_0) :jm_getScaled_0) (JR/fget this :SCALE_FACTOR)))))

    
(defn jm_setPosition_3 [this p_x p_y p_z]
  (let [ l_x p_x l_y p_y l_z p_z l_scaleFactorValue (volatile! nil)]
        (JR/invoke-super 'MultiPlayerGameLayer this :jm_setPosition_3 l_x l_y l_z)
        (vreset! l_scaleFactorValue (JR/fget (JR/scall 'ScaleFactorFactory :jm_getInstance_0) :DEFAULT_SCALE_VALUE))
        (JR/fset this :realX (unchecked-int (unchecked-multiply l_x @l_scaleFactorValue)))
        (JR/fset this :realY (unchecked-int (unchecked-multiply l_y @l_scaleFactorValue)))))
(JR/signature 'GDGameLayer :jm_setPosition_3 "III" 'jm_setPosition_3)

    
(defn jm_AddForceUsingPolarCoordinates_3 [this p_angle p_length p_clearing]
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
(JR/signature 'GDGameLayer :jm_AddForceUsingPolarCoordinates_3 "FFF" 'jm_AddForceUsingPolarCoordinates_3)

    
(defn jm_StopForce_0 [this]
  (let []
        (JR/invoke (JR/fget this :velocityInterface) :jm_setVelocityi_3 0 0 0)))

    
(defn jm_AddForce_2 [this p_x p_y]
  (let [ l_x p_x l_y p_y]
        (JR/invoke (JR/invoke (JR/fget this :velocityInterface) :jm_getVelocityXBasicDecimalP_0) :jm_setint_1 (unchecked-int (unchecked-multiply l_x (JR/fget this :SCALE_FACTOR2))))
        (JR/invoke (JR/invoke (JR/fget this :velocityInterface) :jm_getVelocityYBasicDecimalP_0) :jm_setint_1 (unchecked-int (unchecked-multiply l_y (JR/fget this :SCALE_FACTOR2))))))
(JR/signature 'GDGameLayer :jm_AddForce_2 "II" 'jm_AddForce_2)

    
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
        (vreset! l_opacity (JR/d2i (JR/fget (JR/fget this :gdObject) :opacity)))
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

    
(defn jm_resetAnimation_0 [this]
  (let []
        (JR/invoke (JR/fget this :resetAnimationBehavior) :jm_resetAnimation_2 (JR/fget this :indexedAnimationInterfaceArrayP) (JR/fget (JR/fget this :gdObject) :animation))))

    
(defn jm_animate_1 [this p_timeDelta]
  (let [ l_timeDelta p_timeDelta]
        (JR/invoke (JR/fget this :velocityBehavior) :jm_reduce_3 (JR/fget this :velocityInterface) 30 100)
        (JR/invoke (JR/invoke (JR/fget this :dimensionalBehavior) :jm_getAnimationBehavior_0) :jm_animate_3 (JR/fget this :gdObject) (JR/fget this :initIndexedAnimationInterfaceArrayP) l_timeDelta)
        (JR/invoke (JR/fget this :primitiveDrawing) :jm_nextFrame_0)))
(JR/signature 'GDGameLayer :jm_animate_1 "J" 'jm_animate_1)

    
(defn jm_updateRotation_1 [this p_timeDelta]
  (let [ l_timeDelta p_timeDelta]
        (JR/invoke (JR/fget this :dimensionalBehavior) :jm_updateRotation_2 this l_timeDelta)))
(JR/signature 'GDGameLayer :jm_updateRotation_1 "J" 'jm_updateRotation_1)

    
(defn jm_setScalable_0 [this]
  (let [ l_size (volatile! nil) l_index (volatile! nil)]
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
  (let [ l_graphics p_graphics l_viewPosition (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_e (volatile! nil)]
        (try (do
            (JR/invoke-super 'MultiPlayerGameLayer this :jm_paintFirst_1 l_graphics)
            (vreset! l_viewPosition (JR/invoke this :jm_getViewPosition_0))
            (vreset! l_x (JR/invoke @l_viewPosition :jm_getX_0))
            (vreset! l_y (JR/invoke @l_viewPosition :jm_getY_0))
            (JR/invoke (JR/aget* (JR/fget this :indexedAnimationInterfaceArrayP) (JR/fget (JR/fget this :gdObject) :animation)) :jm_paintXY_3 l_graphics @l_x @l_y)
            (JR/invoke (JR/fget this :primitiveDrawing) :jm_paintXY_3 l_graphics @l_x @l_y)
            (JR/invoke this :jm_paintDebug_1 l_graphics))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "paint" @l_e)) :else (throw jt)))))))
(JR/signature 'GDGameLayer :jm_paint_1 "Ljavax/microedition/lcdui/Graphics;" 'jm_paint_1)

    
(defn jm_paintThreed_1 [this p_graphics]
  (let [ l_graphics p_graphics l_viewPosition (volatile! nil) l_x (volatile! nil) l_y (volatile! nil) l_z (volatile! nil) l_e (volatile! nil)]
        (try (do
            (vreset! l_viewPosition (JR/invoke this :jm_getViewPosition_0))
            (vreset! l_x (JR/invoke @l_viewPosition :jm_getX_0))
            (vreset! l_y (JR/invoke @l_viewPosition :jm_getY_0))
            (vreset! l_z (JR/invoke @l_viewPosition :jm_getZ_0))
            (JR/invoke (JR/aget* (JR/fget this :indexedAnimationInterfaceArrayP) (JR/fget (JR/fget this :gdObject) :animation)) :jm_paintThreedXYZ_4 l_graphics @l_x @l_y @l_z)
            (JR/invoke (JR/fget this :primitiveDrawing) :jm_paintThreedXYZ_4 l_graphics @l_x @l_y @l_z))
            (catch Throwable jt (let [je (JR/caught jt)] (cond
                (JR/instance-of je java.lang.Exception) (do (vreset! l_e je)
            (JR/invoke (JR/fget this :logUtil) :jm_put_4 (JR/fget (JR/fget this :commonStrings) :EXCEPTION) this "paintThreed" @l_e)) :else (throw jt)))))))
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
  (let [ l_graphics p_graphics]
        (JR/invoke-super 'MultiPlayerGameLayer this :jm_paintDebug_1 l_graphics)
        (JR/invoke (JR/invoke this :jm_getCollidableInferface_0) :jm_paint_2 this l_graphics)))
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
  (let [ l_textInterface (volatile! nil)]
        (vreset! l_textInterface (JR/aget* (JR/fget this :initIndexedAnimationInterfaceArrayP) 0))
        (JR/invoke @l_textInterface :jm_getText_0)))

    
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


;;    private float lastScaleY = 1;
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
            (JR/invoke (JR/fget this :gameLayer) :jm_onMeasure_0)))



