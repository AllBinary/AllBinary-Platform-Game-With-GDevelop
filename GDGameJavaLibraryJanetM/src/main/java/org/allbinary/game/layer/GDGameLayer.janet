#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
#
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
#
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
#
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullGraphics/jstatic_NULL_GRAPHICS [& args] (JR/call jfile "../../../../javax/microedition/lcdui/NullGraphics" "jstatic_NULL_GRAPHICS" args))
(defn- NullIndexedAnimationFactory/jstatic_NULL_INDEXED_ANIMATION_ARRAY [& args] (JR/call jfile "../../../../org/allbinary/animation/NullIndexedAnimationFactory" "jstatic_NULL_INDEXED_ANIMATION_ARRAY" args))
(import ../../../../org/allbinary/animation/text/TextChangeListener :as TextChangeListener)
(import ../../../../org/allbinary/canvas/Processor :as Processor)
(defn- CombatBaseBehavior/jnew_2 [& args] (JR/call jfile "../../../../org/allbinary/game/combat/CombatBaseBehavior" "jnew_2" args))
(defn- DamageableBaseBehavior/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/combat/damage/DamageableBaseBehavior" "jm_getInstance" args))
(defn- GDDestroyableSimpleBehavior/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/game/combat/destroy/GDDestroyableSimpleBehavior" "jnew_1" args))
(import ../../../../org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer :as MultiPlayerGameLayer)
(defn- DragVelocityBehavior/jstatic_instance [& args] (JR/call jfile "../../../../org/allbinary/game/physics/velocity/DragVelocityBehavior" "jstatic_instance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- ScaleFactorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/ScaleFactorFactory" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- FrameUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/FrameUtil" "jm_getInstance" args))
(defn- ScaleProperties/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/media/ScaleProperties" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- ResetAnimationBehavior/jm_getInstance [& args] (JR/call jfile "./ResetAnimationBehavior" "jm_getInstance" args))
(defn- GDTwodBehavior/jnew_1 [& args] (JR/call jfile "./GDTwodBehavior" "jnew_1" args))
(defn- ScalableBaseProcessor/jm_getInstance [& args] (JR/call jfile "./ScalableBaseProcessor" "jm_getInstance" args))
(defn- ResetRotationAnimationBehavior/jm_getInstance [& args] (JR/call jfile "./ResetRotationAnimationBehavior" "jm_getInstance" args))
(defn- GDThreedBehavior/jnew_2 [& args] (JR/call jfile "./GDThreedBehavior" "jnew_2" args))
(defn- ScalableProcessor/jm_getInstance [& args] (JR/call jfile "./ScalableProcessor" "jm_getInstance" args))

# Java class GDGameLayer
(var jproto nil)
(var jcell_HACK_ANIMATION_NAME :jnone)
(var jstatic_HACK_ANIMATION_NAME nil)
(var jsetstatic_HACK_ANIMATION_NAME nil)
(var jnew_16 nil)
(var jm_hasCollisionMask nil)
(var jm_setGDObject nil)
(var jm_set nil)
(var jm_getVelocityProperties nil)
(var jm_setRotation nil)
(var jm_getInitIndexedAnimationInterfaceArray nil)
(var jm_setIndexedAnimationInterfaceArray nil)
(var jm_getIndexedAnimationInterfaceArray nil)
(var jm_getIndexedAnimationInterface nil)
(var jm_getCombatBaseBehavior nil)
(var jm_damage nil)
(var jm_getDamage nil)
(var jm_isDestroyed nil)
(var jm_setDestroyed nil)
(var jm_move nil)
(var jm_isMovingX nil)
(var jm_isMovingY nil)
(var jm_setPosition nil)
(var jm_AddForceUsingPolarCoordinates nil)
(var jm_StopForce nil)
(var jm_AddForce nil)
(var jm_updatePosition nil)
(var jm_updateSize nil)
(var jm_process nil)
(var jm_updateGDObject nil)
(var jm_resetAnimation nil)
(var jm_animate nil)
(var jm_updateRotation nil)
(var jm_setScalable nil)
(var jm_isDestination nil)
(var jm_AnimationFrameCount nil)
(var jm_paint nil)
(var jm_paintThreed nil)
(var jm_paintPoints nil)
(var jm_paintAngle nil)
(var jm_paintDebug nil)
(var jm_setBasicColor nil)
(var jm_setBackgroundBasicColor nil)
(var jm_setText_1 nil)
(var jm_setText_1 nil)
(var jm_onMeasure_0 nil)
(var jm_Text nil)
(var jm_getDimensionalBehavior nil)
(var jm_setValue nil)
(var jm_Value nil)
(var jm_toStringAppend nil)
(var jm_toString nil)
(JR/aliasClass (curenv) "GDGameLayer/")
(var MoveProcessor/jproto nil)
(var MoveProcessor/jnew_1 nil)
(var MoveProcessor/jm_processt_1 nil)
(var MoveAndUpdateProcessor/jproto nil)
(var MoveAndUpdateProcessor/jnew_1 nil)
(var MoveAndUpdateProcessor/jm_processt_1 nil)
(var GDTextChangeListener/jproto nil)
(var GDTextChangeListener/jnew_1 nil)
(var GDTextChangeListener/jm_onMeasure_0 nil)

# Java member class MoveProcessor
(def- jenv_MoveProcessor (make-env (curenv)))
(each jform '[
# Java class MoveProcessor
(var jproto nil)
(var jnew_1 nil)
(var jm_processt_1 nil)

        
(set jnew_1 (fn jnew_1 [_gameLayer]
    (var this (JR/constructorTable @{:jclass "MoveProcessor" :jname "org.allbinary.game.layer.MoveProcessor" :f_gameLayer nil :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this Processor/jproto Processor/jnew_0)
        
            (set (this :f_gameLayer) _gameLayer)
    this))
        
(set jm_processt_1 (fn jm_processt_1 [this _timeDelta]
            (JR/invoke (this :f_gameLayer) :jm_move)))

(set jproto (table/setproto @{:java-type "MoveProcessor" :java-interfaces [] :jm_processt_1 jm_processt_1} Processor/jproto))

] (eval jform jenv_MoveProcessor))
(JR/mergeClass (curenv) jenv_MoveProcessor "MoveProcessor/")

# Java member class MoveAndUpdateProcessor
(def- jenv_MoveAndUpdateProcessor (make-env (curenv)))
(each jform '[
# Java class MoveAndUpdateProcessor
(var jproto nil)
(var jnew_1 nil)
(var jm_processt_1 nil)

        
(set jnew_1 (fn jnew_1 [_gameLayer]
    (var this (JR/constructorTable @{:jclass "MoveAndUpdateProcessor" :jname "org.allbinary.game.layer.MoveAndUpdateProcessor" :f_gameLayer nil :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this Processor/jproto Processor/jnew_0)
        
            (set (this :f_gameLayer) _gameLayer)
    this))
        
(set jm_processt_1 (fn jm_processt_1 [this _timeDelta]
            (JR/invoke (this :f_gameLayer) :jm_move)
            (JR/invoke (this :f_gameLayer) :jm_updateGDObject _timeDelta)))

(set jproto (table/setproto @{:java-type "MoveAndUpdateProcessor" :java-interfaces [] :jm_processt_1 jm_processt_1} Processor/jproto))

] (eval jform jenv_MoveAndUpdateProcessor))
(JR/mergeClass (curenv) jenv_MoveAndUpdateProcessor "MoveAndUpdateProcessor/")

# Java member class GDTextChangeListener
(def- jenv_GDTextChangeListener (make-env (curenv)))
(each jform '[
#    private float lastScaleY = 1;
# Java class GDTextChangeListener
(var jproto nil)
(var jnew_1 nil)
(var jm_onMeasure_0 nil)

        
(set jnew_1 (fn jnew_1 [_gameLayer]
    (var this (JR/constructorTable @{:jclass "GDTextChangeListener" :jname "org.allbinary.game.layer.GDTextChangeListener" :f_gameLayer nil :java-outer (dyn :java-outer)} jproto))
    (JR/initReceiver this TextChangeListener/jproto TextChangeListener/jnew_0)
        
            (set (this :f_gameLayer) _gameLayer)
    this))
        
(set jm_onMeasure_0 (fn jm_onMeasure_0 [this]
            (JR/invoke (this :f_gameLayer) :jm_onMeasure)))

(set jproto (table/setproto @{:java-type "GDTextChangeListener" :java-interfaces [] :jm_onMeasure_0 jm_onMeasure_0} TextChangeListener/jproto))

] (eval jform jenv_GDTextChangeListener))
(JR/mergeClass (curenv) jenv_GDTextChangeListener "GDTextChangeListener/")

(set jstatic_HACK_ANIMATION_NAME (fn jstatic_HACK_ANIMATION_NAME []
  (when (= jcell_HACK_ANIMATION_NAME :jnone) (set jcell_HACK_ANIMATION_NAME "ttack"))
  jcell_HACK_ANIMATION_NAME))
(set jsetstatic_HACK_ANIMATION_NAME (fn jsetstatic_HACK_ANIMATION_NAME [value] (set jcell_HACK_ANIMATION_NAME value)))

    
(set jnew_16 (fn jnew_16 [_primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _velocityInterface _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _viewPosition _gdObject _animationBehavior _rotationAdjustment]
    (var this (JR/constructorTable @{:jclass "GDGameLayer" :jname "org.allbinary.game.layer.GDGameLayer" :f_stringUtil nil :f_frameUtil nil :f_scaleFactorFactory nil :f_SCALE_FACTOR 0 :f_SCALE_FACTOR2 0 :f_quarterWidth 0 :f_quarterHeight 0 :f_combatBaseBehaviorP nil :f_initIndexedAnimationInterfaceArrayP nil :f_indexedAnimationInterfaceArrayP nil :f_resetAnimationBehavior nil :f_velocityInterface nil :f_realX 0 :f_realY 0 :f_dimensionalBehavior nil :f_gameLayerList nil :f_gameLayerDestroyedList nil :f_behaviorList nil :f_rectangleArrayOfArrays nil :f_linkedGDGameLayerList nil :f_gdObject nil :f_primitiveDrawing nil :f_scalableProcessor nil :f_moveProcessor nil :f_processor nil :f_velocityBehavior nil :f_textChangeListener nil} jproto))
        (JR/initReceiver this MultiPlayerGameLayer/jproto MultiPlayerGameLayer/jnew_5 _remoteInfo _groupInterface _gdName _layerInfo _viewPosition)
    (put this :f_stringUtil (StringUtil/jm_getInstance))
    (put this :f_frameUtil (FrameUtil/jm_getInstance))
    (put this :f_scaleFactorFactory (ScaleFactorFactory/jm_getInstance))
    (put this :f_SCALE_FACTOR ((this :f_scaleFactorFactory) :f_DEFAULT_SCALE_FACTOR))
    (put this :f_SCALE_FACTOR2 (JR/i32 (* (this :f_SCALE_FACTOR) 2)))
    (put this :f_quarterWidth (JR/i32 (- (brshift (JR/invoke this :jm_getHalfWidth) 1) 1)))
    (put this :f_quarterHeight (JR/i32 (- (brshift (JR/invoke this :jm_getHalfHeight) 1) 1)))
    
    
    (put this :f_indexedAnimationInterfaceArrayP (NullIndexedAnimationFactory/jstatic_NULL_INDEXED_ANIMATION_ARRAY))
    
    
    
    
    
    
    
    
    
    (put this :f_linkedGDGameLayerList (BasicArrayListD/jnew_0))
    
    
    (put this :f_scalableProcessor (ScalableBaseProcessor/jm_getInstance))
    (put this :f_moveProcessor (JR/newInner (JR/enclosing this "GDGameLayer") MoveProcessor/jnew_1 this))
    (put this :f_processor (this :f_moveProcessor))
    (put this :f_velocityBehavior (DragVelocityBehavior/jstatic_instance))
    (put this :f_textChangeListener (JR/newInner (JR/enclosing this "GDGameLayer") GDTextChangeListener/jnew_1 this))
        (set (this :f_primitiveDrawing) _primitiveDrawing)
        (set (this :f_gameLayerList) _gameLayerList)
        (set (this :f_gameLayerDestroyedList) _gameLayerDestroyedList)
        (set (this :f_behaviorList) _behaviorList)
        (set (this :f_gdObject) _gdObject)
        (set (this :f_velocityInterface) _velocityInterface)
        (JR/invoke this :jm_initPositionXYZ ((this :f_gdObject) :f_xP) ((this :f_gdObject) :f_yP) ((this :f_gdObject) :f_zOrder))
        (JR/invoke this :jm_initPosition)
        (var _size (length _animationInterfaceFactoryInterfaceArray))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (var _animationName (JR/invoke (this :f_gdObject) :jm_getAnimationFromIndex _index))
            (var _scaleProperties (ScaleProperties/jnew_0))
            (set (_scaleProperties :f_scaleX) (JR/i32 (* ((this :f_gdObject) :f_initScaleX) ((this :f_gdObject) :f_customScale))))
            (set (_scaleProperties :f_scaleY) (JR/i32 (* ((this :f_gdObject) :f_initScaleY) ((this :f_gdObject) :f_customScale))))
            (set (_scaleProperties :f_scaleWidth) (JR/invoke (this :f_gdObject) :jm_Width (NullGraphics/jstatic_NULL_GRAPHICS)))
            (set (_scaleProperties :f_scaleHeight) (JR/invoke (this :f_gdObject) :jm_Height (NullGraphics/jstatic_NULL_GRAPHICS)))
            (if (and (not= _animationName ((StringUtil/jm_getInstance) :f_EMPTY_STRING)) (>= (JR/indexOf _animationName (jstatic_HACK_ANIMATION_NAME)) 0))
                (do
                (set (_scaleProperties :f_shouldScale) true)))
            (JR/invoke (_animationInterfaceFactoryInterfaceArray _index) :jm_setInitialScale _scaleProperties))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_initIndexedAnimationInterfaceArrayP) (JR/invoke _animationBehavior :jm_init (this :f_gdObject) _animationInterfaceFactoryInterfaceArray))
        (JR/invoke this :jm_setIndexedAnimationInterfaceArray (this :f_initIndexedAnimationInterfaceArrayP))
        (if (and (>= (JR/invoke ((this :f_initIndexedAnimationInterfaceArrayP) 0) :jm_getSize) 90) _rotationAdjustment)
            (do
            (set (this :f_resetAnimationBehavior) (ResetRotationAnimationBehavior/jm_getInstance)))
            (do
            (set (this :f_resetAnimationBehavior) (ResetAnimationBehavior/jm_getInstance))))
        (JR/invoke _animationBehavior :jm_add this)
        (var _dimensionalBehavior nil)
        (if (and (> (length (this :f_initIndexedAnimationInterfaceArrayP)) 0) (JR/invoke ((this :f_initIndexedAnimationInterfaceArrayP) 0) :jm_isThreed))
            (do
            (set _dimensionalBehavior (GDThreedBehavior/jnew_2 _animationBehavior (this :f_initIndexedAnimationInterfaceArrayP))))
            (do
            (set _dimensionalBehavior (GDTwodBehavior/jnew_1 _animationBehavior))))
        (set (this :f_dimensionalBehavior) _dimensionalBehavior)
        (set (this :f_combatBaseBehaviorP) (CombatBaseBehavior/jnew_2 (DamageableBaseBehavior/jm_getInstance) (GDDestroyableSimpleBehavior/jnew_1 this)))
        (JR/invoke (this :f_dimensionalBehavior) :jm_reset this _gdObject)
        (set (this :f_rectangleArrayOfArrays) _rectangleArrayOfArrays)
    this))
    
(set jm_hasCollisionMask (fn jm_hasCollisionMask [this]
        (if (and (and (not (nil? (this :f_rectangleArrayOfArrays))) (> (length (this :f_rectangleArrayOfArrays)) 0)) (> (length ((this :f_rectangleArrayOfArrays) 0)) 0))
            (do
            (break true))
            (do
            (break false)))))
    
(set jm_setGDObject (fn jm_setGDObject [this _gdObject]
        (var _size (length (this :f_initIndexedAnimationInterfaceArrayP)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke ((this :f_initIndexedAnimationInterfaceArrayP) _index) :jm_setFrame (JR/invoke (this :f_frameUtil) :jm_getFrameForAngle (JR/i16 0) 1)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (_gdObject :f_angleP) ((this :f_gdObject) :f_angleP))
        (JR/invoke (JR/invoke (this :f_dimensionalBehavior) :jm_getAnimationBehavior) :jm_setAnimationArray (this :f_initIndexedAnimationInterfaceArrayP))
        (JR/invoke this :jm_setIndexedAnimationInterfaceArray (this :f_initIndexedAnimationInterfaceArrayP))
        (JR/invoke (this :f_dimensionalBehavior) :jm_reset this _gdObject)
        (set (this :f_gdObject) _gdObject)
        (JR/invoke this :jm_initPositionXYZ ((this :f_gdObject) :f_xP) ((this :f_gdObject) :f_yP) ((this :f_gdObject) :f_zOrder))
        (JR/invoke this :jm_initPosition)
        (JR/invoke this :jm_setDestroyed false)))
    
(set jm_set (fn jm_set [this _gl]
        (var _size (length (this :f_initIndexedAnimationInterfaceArrayP)))
        (var _openGLSurfaceChangedInterface nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _openGLSurfaceChangedInterface ((this :f_initIndexedAnimationInterfaceArrayP) _index))
            (JR/invoke _openGLSurfaceChangedInterface :jm_set _gl))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_getVelocityProperties (fn jm_getVelocityProperties [this]
        (this :f_velocityInterface)))
    
(set jm_setRotation (fn jm_setRotation [this _angleAdjustment]
        (JR/invoke (JR/invoke (this :f_dimensionalBehavior) :jm_getAnimationBehavior) :jm_setRotation this _angleAdjustment)))
    
(set jm_getInitIndexedAnimationInterfaceArray (fn jm_getInitIndexedAnimationInterfaceArray [this]
        (this :f_initIndexedAnimationInterfaceArrayP)))
    
(set jm_setIndexedAnimationInterfaceArray (fn jm_setIndexedAnimationInterfaceArray [this _animationInterface]
        (set (this :f_indexedAnimationInterfaceArrayP) _animationInterface)))
    
(set jm_getIndexedAnimationInterfaceArray (fn jm_getIndexedAnimationInterfaceArray [this]
        (this :f_indexedAnimationInterfaceArrayP)))
    
(set jm_getIndexedAnimationInterface (fn jm_getIndexedAnimationInterface [this]
        ((this :f_indexedAnimationInterfaceArrayP) ((this :f_gdObject) :f_animation))))
    
(set jm_getCombatBaseBehavior (fn jm_getCombatBaseBehavior [this]
        (this :f_combatBaseBehaviorP)))
    
(set jm_damage (fn jm_damage [this _damage _damageType]
        (JR/invoke (JR/invoke (this :f_combatBaseBehaviorP) :jm_getDamageableBaseBehavior) :jm_damage _damage _damageType)))
    
(set jm_getDamage (fn jm_getDamage [this _damageType]
        (JR/invoke (JR/invoke (this :f_combatBaseBehaviorP) :jm_getDamageableBaseBehavior) :jm_getDamage _damageType)))
    
(set jm_isDestroyed (fn jm_isDestroyed [this]
        (JR/invoke (JR/invoke (this :f_combatBaseBehaviorP) :jm_getDestroyableBaseBehavior) :jm_isDestroyed)))
    
(set jm_setDestroyed (fn jm_setDestroyed [this _destroyed]
        (JR/invoke (this :f_gameLayerList) :jm_remove this)
        (JR/invoke (this :f_gameLayerDestroyedList) :jm_add this)
        (JR/invoke (JR/invoke (this :f_combatBaseBehaviorP) :jm_getDestroyableBaseBehavior) :jm_setDestroyed _destroyed)))
    
(set jm_move (fn jm_move [this]
        (var _velocityX (JR/invoke (JR/invoke (this :f_velocityInterface) :jm_getVelocityXBasicDecimalP) :jm_getUnscaled))
        (var _velocityY (JR/invoke (JR/invoke (this :f_velocityInterface) :jm_getVelocityYBasicDecimalP) :jm_getUnscaled))
        (set (this :f_realX) (+ (this :f_realX) _velocityX))
        (set (this :f_realY) (+ (this :f_realY) _velocityY))
        (var _scaleFactorValue ((this :f_scaleFactorFactory) :f_DEFAULT_SCALE_VALUE))
        (var _x (JR/i32 (JR/ldiv (this :f_realX) _scaleFactorValue)))
        (var _y (JR/i32 (JR/ldiv (this :f_realY) _scaleFactorValue)))
        (JR/invokeFrom MultiPlayerGameLayer/jproto this :jm_setPosition _x _y (this :f_z))))
    
(set jm_isMovingX (fn jm_isMovingX [this]
        (JR/idiv (JR/invoke (JR/invoke (this :f_velocityInterface) :jm_getVelocityXBasicDecimalP) :jm_getScaled) (this :f_SCALE_FACTOR))))
    
(set jm_isMovingY (fn jm_isMovingY [this]
        (JR/idiv (JR/invoke (JR/invoke (this :f_velocityInterface) :jm_getVelocityYBasicDecimalP) :jm_getScaled) (this :f_SCALE_FACTOR))))
    
(set jm_setPosition (fn jm_setPosition [this _x _y _z]
        (JR/invokeFrom MultiPlayerGameLayer/jproto this :jm_setPosition _x _y _z)
        (var _scaleFactorValue ((ScaleFactorFactory/jm_getInstance) :f_DEFAULT_SCALE_VALUE))
        (set (this :f_realX) (JR/i32 (* _x _scaleFactorValue)))
        (set (this :f_realY) (JR/i32 (* _y _scaleFactorValue)))))
    
(set jm_AddForceUsingPolarCoordinates (fn jm_AddForceUsingPolarCoordinates [this _angle _length _clearing]
        (var _adjustedAngle (JR/i16 (JR/d2i _angle)))
        (do
            (while (> _adjustedAngle 359)
                (do
            (set _adjustedAngle (JR/i16 (JR/i32 (- _adjustedAngle 360)))))))
        (do
            (while (< _adjustedAngle 0)
                (do
            (set _adjustedAngle (JR/i16 (JR/i32 (+ _adjustedAngle 360)))))))
        (set ((this :f_gdObject) :f_forceAngle) _adjustedAngle)
        (JR/invoke (this :f_velocityInterface) :jm_setVelocityi (* (JR/d2l _length) (this :f_SCALE_FACTOR2)) _adjustedAngle 0)
        (if (= _clearing 1)
            (do
            (if (= (this :f_processor) (this :f_moveProcessor))
                (do
                (set (this :f_processor) (JR/newInner (JR/enclosing this "GDGameLayer") MoveAndUpdateProcessor/jnew_1 this))))))))
    
(set jm_StopForce (fn jm_StopForce [this]
        (JR/invoke (this :f_velocityInterface) :jm_setVelocityi 0 0 0)))
    
(set jm_AddForce (fn jm_AddForce [this _x _y]
        (JR/invoke (JR/invoke (this :f_velocityInterface) :jm_getVelocityXBasicDecimalP) :jm_setint (JR/i32 (* _x (this :f_SCALE_FACTOR2))))
        (JR/invoke (JR/invoke (this :f_velocityInterface) :jm_getVelocityYBasicDecimalP) :jm_setint (JR/i32 (* _y (this :f_SCALE_FACTOR2))))))
    
(set jm_updatePosition (fn jm_updatePosition [this]
        (JR/invoke this :jm_setPosition ((this :f_gdObject) :f_xP) ((this :f_gdObject) :f_yP) ((this :f_gdObject) :f_zOrder))))
    
(set jm_updateSize (fn jm_updateSize [this]
        (JR/invoke this :jm_setWidth ((this :f_gdObject) :f_width))
        (JR/invoke this :jm_setHeight ((this :f_gdObject) :f_height))))
    
(set jm_process (fn jm_process [this _timeDelta]
        (JR/invoke (this :f_processor) :jm_processt _timeDelta)))
    
(set jm_updateGDObject (fn jm_updateGDObject [this _timeDelta]
        (JR/invoke (this :f_gdObject) :jm_setX (this :f_x))
        (JR/invoke (this :f_gdObject) :jm_setY (this :f_y))
        (JR/invoke this :jm_updateRotation _timeDelta)
        (var _opacity ((this :f_gdObject) :f_opacity))
        (if (< _opacity 0)
            (do
            (set _opacity 0)))
        (var _size (length (this :f_initIndexedAnimationInterfaceArrayP)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke ((this :f_initIndexedAnimationInterfaceArrayP) _index) :jm_setAlpha _opacity)
            (JR/invoke (this :f_scalableProcessor) :jm_process this ((this :f_initIndexedAnimationInterfaceArrayP) _index))
            (if (not= ((this :f_gdObject) :f_basicColor) ((BasicColorFactory/jm_getInstance) :f_NULL_COLOR))
                (do
                (JR/invoke ((this :f_initIndexedAnimationInterfaceArrayP) _index) :jm_changeBasicColor ((this :f_gdObject) :f_basicColor)))))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_resetAnimation (fn jm_resetAnimation [this]
        (JR/invoke (this :f_resetAnimationBehavior) :jm_resetAnimation (this :f_indexedAnimationInterfaceArrayP) ((this :f_gdObject) :f_animation))))
    
(set jm_animate (fn jm_animate [this _timeDelta]
        (JR/invoke (this :f_velocityBehavior) :jm_reduce (this :f_velocityInterface) 30 100)
        (JR/invoke (JR/invoke (this :f_dimensionalBehavior) :jm_getAnimationBehavior) :jm_animate (this :f_gdObject) (this :f_initIndexedAnimationInterfaceArrayP) _timeDelta)
        (JR/invoke (this :f_primitiveDrawing) :jm_nextFrame)))
    
(set jm_updateRotation (fn jm_updateRotation [this _timeDelta]
        (JR/invoke (this :f_dimensionalBehavior) :jm_updateRotation this _timeDelta)))
    
(set jm_setScalable (fn jm_setScalable [this]
        (if (= (this :f_scalableProcessor) (ScalableBaseProcessor/jm_getInstance))
            (do
            (var _size (length (this :f_initIndexedAnimationInterfaceArrayP)))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (JR/invoke ((this :f_initIndexedAnimationInterfaceArrayP) _index) :jm_setMaxScale 5.0 5.0))
                    (do (set _index (JR/i32 (+ _index 1))))))))
        (set (this :f_scalableProcessor) (ScalableProcessor/jm_getInstance))))
    
(set jm_isDestination (fn jm_isDestination [this _gdGameLayer]
        (error (JR/newException "RuntimeException"))))
    
(set jm_AnimationFrameCount (fn jm_AnimationFrameCount [this]
        (JR/invoke (JR/invoke this :jm_getIndexedAnimationInterface) :jm_getSize)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (try
            (do
            (JR/invokeFrom MultiPlayerGameLayer/jproto this :jm_paintFirst _graphics)
            (var _viewPosition (JR/invoke this :jm_getViewPosition))
            (var _x (JR/invoke _viewPosition :jm_getX))
            (var _y (JR/invoke _viewPosition :jm_getY))
            (JR/invoke ((this :f_indexedAnimationInterfaceArrayP) ((this :f_gdObject) :f_animation)) :jm_paintXY _graphics _x _y)
            (JR/invoke (this :f_primitiveDrawing) :jm_paintXY _graphics _x _y)
            (JR/invoke this :jm_paintDebug _graphics))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "paint" _e))))))
    
(set jm_paintThreed (fn jm_paintThreed [this _graphics]
        (try
            (do
            (var _viewPosition (JR/invoke this :jm_getViewPosition))
            (var _x (JR/invoke _viewPosition :jm_getX))
            (var _y (JR/invoke _viewPosition :jm_getY))
            (var _z (JR/invoke _viewPosition :jm_getZ))
            (JR/invoke ((this :f_indexedAnimationInterfaceArrayP) ((this :f_gdObject) :f_animation)) :jm_paintThreedXYZ _graphics _x _y _z)
            (JR/invoke (this :f_primitiveDrawing) :jm_paintThreedXYZ _graphics _x _y _z))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "paintThreed" _e))))))
    
(set jm_paintPoints (fn jm_paintPoints [this _graphics]
    nil))
    
(set jm_paintAngle (fn jm_paintAngle [this _angle _graphics]
        (var _adjustedAngle _angle)))
    
(set jm_paintDebug (fn jm_paintDebug [this _graphics]
        (JR/invokeFrom MultiPlayerGameLayer/jproto this :jm_paintDebug _graphics)
        (JR/invoke (JR/invoke this :jm_getCollidableInferface) :jm_paint this _graphics)))
    
(set jm_setBasicColor (fn jm_setBasicColor [this _basicColor]
        (JR/invoke ((this :f_initIndexedAnimationInterfaceArrayP) 0) :jm_setBasicColorP _basicColor)))
    
(set jm_setBackgroundBasicColor (fn jm_setBackgroundBasicColor [this _basicColor]
        (JR/invoke ((this :f_initIndexedAnimationInterfaceArrayP) 0) :jm_setBackgroundBasicColorP _basicColor)))
    
(set jm_setText_1 (JR/overload jm_setText_1 ["Any" "INT" ] (fn  [this _value]
        (JR/invoke this :jm_setText (JR/str _value)))))
    
(set jm_setText_1 (JR/overload jm_setText_1 ["Any" "String" ] (fn  [this _text]
        (var _textInterface ((this :f_initIndexedAnimationInterfaceArrayP) 0))
        (if (nil? _text)
            (do
            (JR/invoke _textInterface :jm_setTextWithOnMeasure ((this :f_stringUtil) :f_EMPTY_STRING) (this :f_textChangeListener)))
            (do
            (JR/invoke _textInterface :jm_setTextWithOnMeasure _text (this :f_textChangeListener)))))))
    
(set jm_onMeasure_0 (fn jm_onMeasure_0 [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_Text (fn jm_Text [this]
        (var _textInterface ((this :f_initIndexedAnimationInterfaceArrayP) 0))
        (JR/invoke _textInterface :jm_getText)))
    
(set jm_getDimensionalBehavior (fn jm_getDimensionalBehavior [this]
        (this :f_dimensionalBehavior)))
    
(set jm_setValue (fn jm_setValue [this _value]
        (error (JR/newException "RuntimeException"))))
    
(set jm_Value (fn jm_Value [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_toStringAppend (fn jm_toStringAppend [this _stringBuffer]
        (JR/invokeFrom MultiPlayerGameLayer/jproto this :jm_toStringAppend _stringBuffer)
        (if (not (nil? (this :f_dimensionalBehavior)))
            (do
            (JR/toString (JR/invoke (this :f_dimensionalBehavior) :jm_getAnimationBehavior))))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_gdObject) :jm_toString))))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke this :jm_toStringAppend _stringBuffer)
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto (table/setproto @{:java-type "GDGameLayer" :java-interfaces [] :jm_hasCollisionMask jm_hasCollisionMask :jm_hasCollisionMask_0 jm_hasCollisionMask :jm_setGDObject jm_setGDObject :types_jm_setGDObject_1 ["Any" "GDObject" ]  :jm_setGDObject_1 jm_setGDObject :jm_set jm_set :types_jm_set_1 ["Any" "GL" ]  :jm_set_1 jm_set :jm_getVelocityProperties jm_getVelocityProperties :jm_getVelocityProperties_0 jm_getVelocityProperties :jm_setRotation jm_setRotation :jm_setRotation_1 jm_setRotation :jm_getInitIndexedAnimationInterfaceArray jm_getInitIndexedAnimationInterfaceArray :jm_getInitIndexedAnimationInterfaceArray_0 jm_getInitIndexedAnimationInterfaceArray :jm_setIndexedAnimationInterfaceArray jm_setIndexedAnimationInterfaceArray :jm_setIndexedAnimationInterfaceArray_1 jm_setIndexedAnimationInterfaceArray :jm_getIndexedAnimationInterfaceArray jm_getIndexedAnimationInterfaceArray :jm_getIndexedAnimationInterfaceArray_0 jm_getIndexedAnimationInterfaceArray :jm_getIndexedAnimationInterface jm_getIndexedAnimationInterface :jm_getIndexedAnimationInterface_0 jm_getIndexedAnimationInterface :jm_getCombatBaseBehavior jm_getCombatBaseBehavior :jm_getCombatBaseBehavior_0 jm_getCombatBaseBehavior :jm_damage jm_damage :jm_damage_2 jm_damage :jm_getDamage jm_getDamage :jm_getDamage_1 jm_getDamage :jm_isDestroyed jm_isDestroyed :jm_isDestroyed_0 jm_isDestroyed :jm_setDestroyed jm_setDestroyed :jm_setDestroyed_1 jm_setDestroyed :jm_move jm_move :jm_move_0 jm_move :jm_isMovingX jm_isMovingX :jm_isMovingX_0 jm_isMovingX :jm_isMovingY jm_isMovingY :jm_isMovingY_0 jm_isMovingY :jm_setPosition jm_setPosition :jm_setPosition_3 jm_setPosition :jm_AddForceUsingPolarCoordinates jm_AddForceUsingPolarCoordinates :jm_AddForceUsingPolarCoordinates_3 jm_AddForceUsingPolarCoordinates :jm_StopForce jm_StopForce :jm_StopForce_0 jm_StopForce :jm_AddForce jm_AddForce :jm_AddForce_2 jm_AddForce :jm_updatePosition jm_updatePosition :jm_updatePosition_0 jm_updatePosition :jm_updateSize jm_updateSize :jm_updateSize_0 jm_updateSize :jm_process jm_process :jm_process_1 jm_process :jm_updateGDObject jm_updateGDObject :jm_updateGDObject_1 jm_updateGDObject :jm_resetAnimation jm_resetAnimation :jm_resetAnimation_0 jm_resetAnimation :jm_animate jm_animate :jm_animate_1 jm_animate :jm_updateRotation jm_updateRotation :jm_updateRotation_1 jm_updateRotation :jm_setScalable jm_setScalable :jm_setScalable_0 jm_setScalable :jm_isDestination jm_isDestination :types_jm_isDestination_1 ["Any" "GDGameLayer" ]  :jm_isDestination_1 jm_isDestination :jm_AnimationFrameCount jm_AnimationFrameCount :jm_AnimationFrameCount_0 jm_AnimationFrameCount :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintThreed jm_paintThreed :types_jm_paintThreed_1 ["Any" "Graphics" ]  :jm_paintThreed_1 jm_paintThreed :jm_paintPoints jm_paintPoints :types_jm_paintPoints_1 ["Any" "Graphics" ]  :jm_paintPoints_1 jm_paintPoints :jm_paintAngle jm_paintAngle :types_jm_paintAngle_2 ["Any" "SHORT" "Graphics" ]  :jm_paintAngle_2 jm_paintAngle :jm_paintDebug jm_paintDebug :types_jm_paintDebug_1 ["Any" "Graphics" ]  :jm_paintDebug_1 jm_paintDebug :jm_setBasicColor jm_setBasicColor :types_jm_setBasicColor_1 ["Any" "BasicColor" ]  :jm_setBasicColor_1 jm_setBasicColor :jm_setBackgroundBasicColor jm_setBackgroundBasicColor :types_jm_setBackgroundBasicColor_1 ["Any" "BasicColor" ]  :jm_setBackgroundBasicColor_1 jm_setBackgroundBasicColor :jm_setText_1 jm_setText_1 :jm_setText_1 jm_setText_1 :jm_onMeasure_0 jm_onMeasure_0 :jm_Text jm_Text :jm_Text_0 jm_Text :jm_getDimensionalBehavior jm_getDimensionalBehavior :jm_getDimensionalBehavior_0 jm_getDimensionalBehavior :jm_setValue jm_setValue :jm_setValue_1 jm_setValue :jm_Value jm_Value :jm_Value_0 jm_Value :jm_toStringAppend jm_toStringAppend :types_jm_toStringAppend_1 ["Any" "StringMaker" ]  :jm_toStringAppend_1 jm_toStringAppend :jm_toString jm_toString :jm_toString_0 jm_toString} MultiPlayerGameLayer/jproto))


