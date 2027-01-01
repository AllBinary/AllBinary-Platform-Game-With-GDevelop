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
# package org.allbinary.game.layout

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GDBehaviorUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" "jm_getInstance" args))
(defn- GraphicsStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/GraphicsStrings" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- OpenGLFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- NoDecimalTrigTable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/NoDecimalTrigTable" "jm_getInstance" args))
(defn- PositionStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/PositionStrings" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(import ../../../../java/lang/System :as System)
(import ../../../../java/lang/Double :as Double)
(import ../../../../java/lang/Math :as Math)
(defn- GDInitialVariables/jm_getInstance [& args] (JR/call jfile "./GDInitialVariables" "jm_getInstance" args))
(defn- BaseOffsetBehavior/jm_getInstance [& args] (JR/call jfile "./BaseOffsetBehavior" "jm_getInstance" args))
(defn- GDVideoTimeline/jnew_5 [& args] (JR/call jfile "./GDVideoTimeline" "jnew_5" args))
(defn- GDVideoTimeline/jstatic_EMPTY [& args] (JR/call jfile "./GDVideoTimeline" "jstatic_EMPTY" args))
(defn- GDTurret/jnew_7 [& args] (JR/call jfile "./GDTurret" "jnew_7" args))
(defn- OffsetBehavior/jm_getInstance [& args] (JR/call jfile "./OffsetBehavior" "jm_getInstance" args))
(defn- GDConfig/jm_getInstance [& args] (JR/call jfile "./GDConfig" "jm_getInstance" args))
(defn- GDObjectStrings/jm_getInstance [& args] (JR/call jfile "./GDObjectStrings" "jm_getInstance" args))

# Java class GDObject
(var jproto nil)
(var jcell_NO_SHARED_FRAME :jnone)
(var jstatic_NO_SHARED_FRAME nil)
(var jsetstatic_NO_SHARED_FRAME nil)
(var jcell_NO_TURRETS :jnone)
(var jstatic_NO_TURRETS nil)
(var jsetstatic_NO_TURRETS nil)
(var jcell_NO_PARTS :jnone)
(var jstatic_NO_PARTS nil)
(var jsetstatic_NO_PARTS nil)
(var jcell_NO_ANIMATION_PARTS :jnone)
(var jstatic_NO_ANIMATION_PARTS nil)
(var jsetstatic_NO_ANIMATION_PARTS nil)
(var jnew_4 nil)
(var jm_configureTurret nil)
(var jm_turret nil)
(var jm_configureClip nil)
(var jm_set_4 nil)
(var jm_set_4 nil)
(var jm_updateScale nil)
(var jm_updateSize nil)
(var jm_hasEffect nil)
(var jm_usesMultipleDirections nil)
(var jm_Direction nil)
(var jm_Animation nil)
(var jm_directionOrAngle nil)
(var jm_ForceAngle nil)
(var jm_animationFrameCount nil)
(var jm_setAnimationByIndex nil)
(var jm_getAnimationFromIndex nil)
(var jm_getAnimation nil)
(var jm_setAnimation nil)
(var jm_Width nil)
(var jm_Height nil)
(var jm_addX nil)
(var jm_setX_1 nil)
(var jm_setX_1 nil)
(var jm_addY nil)
(var jm_setY_1 nil)
(var jm_setY_1 nil)
(var jm_X nil)
(var jm_Y nil)
(var jm_AngleToObject nil)
(var jm_AngleToPosition nil)
(var jm_BoundingBoxLeft nil)
(var jm_BoundingBoxBottom nil)
(var jm_BoundingBoxTop nil)
(var jm_XFromAngleAndDistance nil)
(var jm_YFromAngleAndDistance nil)
(var jm_BoundingBoxCenterX nil)
(var jm_BoundingBoxCenterY nil)
(var jm_BoundingBoxRight nil)
(var jm_ScaleX nil)
(var jm_ScaleY nil)
(var jm_collisionParts nil)
(var jm_intersectsCenteredParts nil)
(var jm_rotateAboutOrigin nil)
(var jm_CenterX nil)
(var jm_CenterY nil)
(var jm_X2 nil)
(var jm_Y2 nil)
(var jm_PointX nil)
(var jm_PointY nil)
(var jm_setAngle_1 nil)
(var jm_setAngle_2 nil)
(var jm_Angle_1 nil)
(var jm_Angle_0 nil)
(var jm_Variable_1 nil)
(var jm_Variable_1 nil)
(var jm_VariableChildCount_1 nil)
(var jm_VariableChildCount_1 nil)
(var jm_ObjectName nil)
(var jm_reset nil)
(var jm_getBehavior nil)
(var jm_toShortString nil)
(var jm_toString nil)

(set jstatic_NO_SHARED_FRAME (fn jstatic_NO_SHARED_FRAME []
  (when (= jcell_NO_SHARED_FRAME :jnone) (set jcell_NO_SHARED_FRAME (array/new-filled 0 nil)))
  jcell_NO_SHARED_FRAME))
(set jsetstatic_NO_SHARED_FRAME (fn jsetstatic_NO_SHARED_FRAME [value] (set jcell_NO_SHARED_FRAME value)))

(set jstatic_NO_TURRETS (fn jstatic_NO_TURRETS []
  (when (= jcell_NO_TURRETS :jnone) (set jcell_NO_TURRETS (array/new-filled 0 nil)))
  jcell_NO_TURRETS))
(set jsetstatic_NO_TURRETS (fn jsetstatic_NO_TURRETS [value] (set jcell_NO_TURRETS value)))

(set jstatic_NO_PARTS (fn jstatic_NO_PARTS []
  (when (= jcell_NO_PARTS :jnone) (set jcell_NO_PARTS (array/new-filled 0 nil)))
  jcell_NO_PARTS))
(set jsetstatic_NO_PARTS (fn jsetstatic_NO_PARTS [value] (set jcell_NO_PARTS value)))

(set jstatic_NO_ANIMATION_PARTS (fn jstatic_NO_ANIMATION_PARTS []
  (when (= jcell_NO_ANIMATION_PARTS :jnone) (set jcell_NO_ANIMATION_PARTS (array/new-filled 0 nil)))
  jcell_NO_ANIMATION_PARTS))
(set jsetstatic_NO_ANIMATION_PARTS (fn jsetstatic_NO_ANIMATION_PARTS [value] (set jcell_NO_ANIMATION_PARTS value)))

    
(set jm_configureTurret (fn jm_configureTurret [this _name _minimum _maximum _speedMax _acceleration _deceleration _rotate]
        (var _configured (array/new-filled (JR/i32 (+ (length (this :f_turrets)) 1)) nil))
        (JR/arraycopy (this :f_turrets) 0 _configured 0 (length (this :f_turrets)))
        (set (_configured (length (this :f_turrets))) (GDTurret/jnew_7 _name _minimum _maximum _speedMax _acceleration _deceleration _rotate))
        (set (this :f_turrets) _configured)))
    
(set jm_turret (fn jm_turret [this _name]
    (label jreturn
        (do (def jeach (JR/iterableValues (this :f_turrets))) (var jindex 0)
            (while (< jindex (length jeach)) (var _turret (jeach jindex)) (++ jindex)
                (do
            (if (= (_turret :f_name) _name)
                (do
                (return jreturn _turret))))))
        (error (JR/newException "IllegalArgumentException" (string "Unknown turret " (JR/str _name)))))))
    
(set jm_configureClip (fn jm_configureClip [this _frames _strip _rate _loop _volume]
        (set (this :f_video) (GDVideoTimeline/jnew_5 _frames _strip _rate _loop _volume))))
    
(set jnew_4 (fn jnew_4 [_width _height _name _type]
    (var this (JR/constructorTable @{:jclass "GDObject" :jname "org.allbinary.game.layout.GDObject" :f_logUtil nil :f_noDecimalTrigTable nil :f_initialVariables nil :f_name nil :f_type nil :f_behaviorArray nil :f_isBehaviorEnabledArray nil :f_hasBehaviorArray nil :f_offsetBehavior nil :f_xP 0 :f_yP 0 :f_zOrder 0 :f_placementDepthBase 0 :f_gdLayerName nil :f_sharedFrame nil :f_rotationP 0.0 :f_rotationZP 0.0 :f_angleP 0 :f_movement_angle 0 :f_scaleX 0.0 :f_scaleY 0.0 :f_initScaleX 0.0 :f_initScaleY 0.0 :f_customScale 0.0 :f_maskAnchorX 0.0 :f_maskAnchorY 0.0 :f_animation 0 :f_video nil :f_turrets nil :f_timeScale 0.0 :f_animationMixingDuration 0.0 :f_opacity 0.0 :f_basicColor nil :f_widthAtInitialScale 0 :f_heightAtInitialScale 0 :f_width 0 :f_height 0 :f_halfWidth 0 :f_halfHeight 0 :f_updateSinceSetAngle false :f_forceAngle 0 :f_remainderX 0.0 :f_remainderY 0.0 :f_centeredParts nil :f_animationParts nil :f_orbitSurface false :f_boxOriginX 0.0 :f_boxOriginY 0.0 :f_centerAtOrigin false :f_offsetX 0.0 :f_offsetY 0.0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_noDecimalTrigTable (NoDecimalTrigTable/jm_getInstance))
    (put this :f_initialVariables (GDInitialVariables/jm_getInstance))
    
    
    (put this :f_behaviorArray (array/new-filled ((GDBehaviorUtil/jm_getInstance) :f_MAX) nil))
    (put this :f_isBehaviorEnabledArray (JR/tagArray "Z" (array/new-filled 10 false)))
    (put this :f_hasBehaviorArray (JR/tagArray "Z" (array/new-filled 10 false)))
    
    
    
    
    
    (put this :f_gdLayerName "")
    (put this :f_sharedFrame (jstatic_NO_SHARED_FRAME))
    
    
    
    
    (put this :f_scaleX 1.0)
    (put this :f_scaleY 1.0)
    (put this :f_initScaleX 1.0)
    (put this :f_initScaleY 1.0)
    (put this :f_customScale 1.0)
    
    
    
    (put this :f_video (GDVideoTimeline/jstatic_EMPTY))
    (put this :f_turrets (jstatic_NO_TURRETS))
    (put this :f_timeScale 1.0)
    
    (put this :f_opacity 255)
    (put this :f_basicColor ((BasicColorFactory/jm_getInstance) :f_NULL_COLOR))
    
    
    
    
    
    
    
    (put this :f_forceAngle 0)
    
    
    (put this :f_centeredParts (jstatic_NO_PARTS))
    (put this :f_animationParts (jstatic_NO_ANIMATION_PARTS))
    
    
    
    
    (put this :f_offsetX (JR/invoke (GDConfig/jm_getInstance) :jm_getInverseScale))
    (put this :f_offsetY 1.00)
        (set (this :f_name) _name)
        (set (this :f_type) _type)
        (JR/invoke this :jm_updateSize _width _height)
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (if (or (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_2D_AND_3D)) (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_3D)))
            (do
            (set (this :f_offsetBehavior) (BaseOffsetBehavior/jm_getInstance)))
            (do
            (set (this :f_offsetBehavior) (OffsetBehavior/jm_getInstance))))
    this))
    
(set jm_set_4 (JR/overload jm_set_4 ["Any" "String" "DOUBLE" "DOUBLE" "INT" ] (fn  [this _unknown _x _y _zOrder]
        (JR/invoke this :jm_set _unknown (JR/d2i _x) (JR/d2i _y) _zOrder))))
    
(set jm_set_4 (JR/overload jm_set_4 ["Any" "String" "INT" "INT" "INT" ] (fn  [this _unknown _x _y _zOrder]
        (set (this :f_xP) _x)
        (set (this :f_yP) _y)
        (set (this :f_remainderX) 0)
        (set (this :f_remainderY) 0)
        (set (this :f_zOrder) _zOrder)
        (set (this :f_placementDepthBase) 0))))
    
(set jm_updateScale (fn jm_updateScale [this _scaleX _scaleY]
        (set (this :f_initScaleX) _scaleX)
        (set (this :f_initScaleY) _scaleY)
        (JR/invoke this :jm_updateSize (JR/d2i (* (this :f_width) _scaleX)) (JR/d2i (* (this :f_height) _scaleY)))))
    
(set jm_updateSize (fn jm_updateSize [this _width _height]
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_halfWidth) (JR/idiv _width 2))
        (set (this :f_halfHeight) (JR/idiv _height 2))))
    
(set jm_hasEffect (fn jm_hasEffect [this _name]
        false))
    
(set jm_usesMultipleDirections (fn jm_usesMultipleDirections [this]
        false))
    
(set jm_Direction (fn jm_Direction [this]
        (JR/invoke this :jm_directionOrAngle)))
    
(set jm_Animation (fn jm_Animation [this]
        (this :f_animation)))
    
(set jm_directionOrAngle (fn jm_directionOrAngle [this]
        (var _angle (JR/invoke this :jm_Angle))
        (if (JR/invoke this :jm_usesMultipleDirections)
            (do
            (var _normalized (% (JR/i32 (+ (% _angle 360) 360)) 360))
            (break (% (JR/idiv (JR/i32 (+ _normalized 22)) 45) 8))))
        (break _angle)))
    
(set jm_ForceAngle (fn jm_ForceAngle [this]
        (this :f_forceAngle)))
    
(set jm_animationFrameCount (fn jm_animationFrameCount [this]
        0))
    
(set jm_setAnimationByIndex (fn jm_setAnimationByIndex [this _index]
        (JR/invoke this :jm_setAnimation (JR/invoke this :jm_getAnimationFromIndex _index))))
    
(set jm_getAnimationFromIndex (fn jm_getAnimationFromIndex [this _index]
        ((StringUtil/jm_getInstance) :f_EMPTY_STRING)))
    
(set jm_getAnimation (fn jm_getAnimation [this _animationName]
        (error (JR/newException "RuntimeException"))))
    
(set jm_setAnimation (fn jm_setAnimation [this _animationName]
        false))
    
(set jm_Width (fn jm_Width [this _graphicsCanBeNull]
        (this :f_width)))
    
(set jm_Height (fn jm_Height [this _graphicsCanBeNull]
        (this :f_height)))
    
(set jm_addX (fn jm_addX [this _change]
        (set (this :f_remainderX) (+ (this :f_remainderX) _change))
        (var _delta (JR/l2i (JR/javaRound (this :f_remainderX) false)))
        (set (this :f_remainderX) (- (this :f_remainderX) _delta))
        (set (this :f_xP) (JR/i32 (+ (this :f_xP) _delta)))))
    
(set jm_setX_1 (JR/overload jm_setX_1 ["Any" "DOUBLE" ] (fn  [this _x]
        (JR/invoke this :jm_setX (JR/d2i _x)))))
    
(set jm_setX_1 (JR/overload jm_setX_1 ["Any" "INT" ] (fn  [this _x]
        (set (this :f_xP) _x))))
    
(set jm_addY (fn jm_addY [this _change]
        (set (this :f_remainderY) (+ (this :f_remainderY) _change))
        (var _delta (JR/l2i (JR/javaRound (this :f_remainderY) false)))
        (set (this :f_remainderY) (- (this :f_remainderY) _delta))
        (set (this :f_yP) (JR/i32 (+ (this :f_yP) _delta)))))
    
(set jm_setY_1 (JR/overload jm_setY_1 ["Any" "DOUBLE" ] (fn  [this _y]
        (JR/invoke this :jm_setY (JR/d2i _y)))))
    
(set jm_setY_1 (JR/overload jm_setY_1 ["Any" "INT" ] (fn  [this _y]
        (set (this :f_yP) _y))))
    
(set jm_X (fn jm_X [this]
        (this :f_xP)))
    
(set jm_Y (fn jm_Y [this]
        (this :f_yP)))
    
(set jm_AngleToObject (fn jm_AngleToObject [this _other]
        (JR/invoke this :jm_AngleToPosition (JR/invoke _other :jm_CenterX) (JR/invoke _other :jm_CenterY))))
    
(set jm_AngleToPosition (fn jm_AngleToPosition [this _x _y]
        (JR/l2i (JR/javaRound (* (math/atan2 (JR/i32 (- _y (JR/invoke this :jm_CenterY))) (JR/i32 (- _x (JR/invoke this :jm_CenterX)))) (/ 180 math/pi)) false))))
    
(set jm_BoundingBoxLeft (fn jm_BoundingBoxLeft [this]
        (JR/invoke this :jm_X)))
    
(set jm_BoundingBoxBottom (fn jm_BoundingBoxBottom [this]
        (JR/invoke this :jm_Y2)))
    
(set jm_BoundingBoxTop (fn jm_BoundingBoxTop [this]
        (JR/invoke this :jm_Y)))
    
(set jm_XFromAngleAndDistance (fn jm_XFromAngleAndDistance [this _degrees _distance]
        (+ (JR/invoke this :jm_CenterX) (* _distance (math/cos (* _degrees (/ math/pi 180)))))))
    
(set jm_YFromAngleAndDistance (fn jm_YFromAngleAndDistance [this _degrees _distance]
        (+ (JR/invoke this :jm_CenterY) (* _distance (math/sin (* _degrees (/ math/pi 180)))))))
    
(set jm_BoundingBoxCenterX (fn jm_BoundingBoxCenterX [this]
        (JR/invoke this :jm_CenterX)))
    
(set jm_BoundingBoxCenterY (fn jm_BoundingBoxCenterY [this]
        (JR/invoke this :jm_CenterY)))
    
(set jm_BoundingBoxRight (fn jm_BoundingBoxRight [this]
        (JR/invoke this :jm_X2)))
    
(set jm_ScaleX (fn jm_ScaleX [this]
        (this :f_scaleX)))
    
(set jm_ScaleY (fn jm_ScaleY [this]
        (this :f_scaleY)))
    
(set jm_collisionParts (fn jm_collisionParts [this]
        (if (and (>= (this :f_animation) 0) (< (this :f_animation) (length (this :f_animationParts)))) ((this :f_animationParts) (this :f_animation)) (this :f_centeredParts))))
    
(set jm_intersectsCenteredParts (fn jm_intersectsCenteredParts [this _box]
    (label jreturn
        (if (or (= (this :f_scaleX) 0) (= (this :f_scaleY) 0))
            (do
            (return jreturn false)))
        (var _cx (/ (- (- (+ (JR/invoke _box :jm_X) (* (_box :f_width) 0.5)) (* (_box :f_boxOriginX) (math/abs (_box :f_scaleX)))) (JR/invoke this :jm_X)) (this :f_scaleX)))
        (var _cy (/ (- (- (+ (JR/invoke _box :jm_Y) (* (_box :f_height) 0.5)) (* (_box :f_boxOriginY) (math/abs (_box :f_scaleY)))) (JR/invoke this :jm_Y)) (this :f_scaleY)))
        (var _halfWidth (math/abs (/ (* (_box :f_width) 0.5) (this :f_scaleX))))
        (var _halfHeight (math/abs (/ (* (_box :f_height) 0.5) (this :f_scaleY))))
        (do (def jeach (JR/iterableValues (JR/invoke this :jm_collisionParts))) (var jindex 0)
            (while (< jindex (length jeach)) (var _vertices (jeach jindex)) (++ jindex)
                (do
            (var _separated false)
            (do
                (var _edge (JR/i32 (- 4)))
                (var jbreak false)
                (while (and (not jbreak) (< (let [jv _edge] jv) (length _vertices)))
                    (while true
                (var _next (if (= (JR/i32 (+ _edge 2)) (length _vertices)) 0 (JR/i32 (+ _edge 2))))
                (var _nx (if (< _edge 0) (if (= _edge (JR/i32 (- 4))) 1 0) (- (_vertices (JR/i32 (+ _next 1))) (_vertices (JR/i32 (+ _edge 1))))))
                (var _ny (if (< _edge 0) (if (= _edge (JR/i32 (- 2))) 1 0) (- (_vertices _edge) (_vertices _next))))
                (if (and (= _nx 0) (= _ny 0))
                    (do
                    (break)))
                (var _radius (+ (* _halfWidth (math/abs _nx)) (* _halfHeight (math/abs _ny))))
                (var _min (Double/jstatic_POSITIVE_INFINITY))
                (var _max (Double/jstatic_NEGATIVE_INFINITY))
                (do
                    (var _point 0)
                    (while (< (let [jv _point] jv) (length _vertices))
                        (do
                    (var _distance (+ (* (- (_vertices _point) _cx) _nx) (* (- (_vertices (JR/i32 (+ _point 1))) _cy) _ny)))
                    (set _min (min _min _distance))
                    (set _max (max _max _distance)))
                        (do (set _point (JR/i32 (+ _point 2))))))
                (if (or (> _min _radius) (< _max (- _radius)))
                    (do
                    (set _separated true)
                    (do (set jbreak true) (break)))) (break))
                    (unless jbreak (set _edge (JR/i32 (+ _edge 2))))))
            (if (not _separated)
                (do
                (return jreturn true))))))
        (return jreturn false))))
    
(set jm_rotateAboutOrigin (fn jm_rotateAboutOrigin [this _originX _originY]
        (set (this :f_centerAtOrigin) true)
        (var _radians (* (JR/invoke this :jm_Angle) (/ math/pi 180)))
        (var _cosine (math/cos _radians))
        (var _sine (math/sin _radians))
        (var _x (- (* (this :f_width) 0.5) _originX))
        (var _y (- (* (this :f_height) 0.5) _originY))
        (set (this :f_boxOriginX) (- (* (this :f_width) 0.5) (- (* _x _cosine) (* _y _sine))))
        (set (this :f_boxOriginY) (- (* (this :f_height) 0.5) (+ (* _x _sine) (* _y _cosine))))))
    
(set jm_CenterX (fn jm_CenterX [this]
        (if (this :f_centerAtOrigin) (JR/invoke this :jm_X) (JR/i32 (- (JR/i32 (+ (JR/invoke this :jm_X) (JR/idiv (this :f_width) 2))) (JR/d2i (* (this :f_width) (this :f_maskAnchorX))))))))
    
(set jm_CenterY (fn jm_CenterY [this]
        (if (this :f_centerAtOrigin) (JR/invoke this :jm_Y) (JR/i32 (- (JR/i32 (+ (JR/invoke this :jm_Y) (JR/idiv (this :f_height) 2))) (JR/d2i (* (this :f_height) (this :f_maskAnchorY))))))))
    
(set jm_X2 (fn jm_X2 [this]
        (JR/i32 (+ (this :f_xP) (this :f_width)))))
    
(set jm_Y2 (fn jm_Y2 [this]
        (JR/i32 (+ (this :f_yP) (this :f_height)))))
    
(set jm_PointX (fn jm_PointX [this _point]
        (var _adjustedAngle (this :f_angleP))
        (do
            (while (> _adjustedAngle 359)
                (do
            (set _adjustedAngle (JR/i32 (- _adjustedAngle 360))))))
        (do
            (while (< _adjustedAngle 0)
                (do
            (set _adjustedAngle (JR/i32 (+ _adjustedAngle 360))))))
        (var _x (JR/idiv (JR/i32 (* (JR/invoke (this :f_noDecimalTrigTable) :jm_cos _adjustedAngle) (JR/i32 (- (JR/i32 (- (JR/invoke _point :jm_getX) (this :f_halfWidth))) (JR/idiv (this :f_halfWidth) 2))))) ((this :f_noDecimalTrigTable) :f_SCALE)))
        (JR/add (+ (this :f_xP) (* _x (this :f_offsetX))) (JR/invoke (this :f_offsetBehavior) :jm_PointX (this :f_halfWidth)) false)))
    
(set jm_PointY (fn jm_PointY [this _point]
    (label jreturn
        (var _adjustedAngle (this :f_angleP))
        (do
            (while (> _adjustedAngle 359)
                (do
            (set _adjustedAngle (JR/i32 (- _adjustedAngle 360))))))
        (do
            (while (< _adjustedAngle 0)
                (do
            (set _adjustedAngle (JR/i32 (+ _adjustedAngle 360))))))
        (if (> (JR/invoke _point :jm_getX) (this :f_halfWidth))
            (do
            (var _y (JR/idiv (JR/i32 (* (JR/invoke (this :f_noDecimalTrigTable) :jm_sin _adjustedAngle) (JR/i32 (- (JR/invoke _point :jm_getY) (JR/idiv (this :f_halfHeight) 2))))) ((this :f_noDecimalTrigTable) :f_SCALE)))
            (return jreturn (JR/add (+ (this :f_yP) (* _y (this :f_offsetY))) (JR/invoke (this :f_offsetBehavior) :jm_PointY (this :f_halfHeight)) false)))
            (do
            (var _y (JR/idiv (JR/i32 (* (JR/invoke (this :f_noDecimalTrigTable) :jm_sin _adjustedAngle) (JR/i32 (- (JR/i32 (- (JR/invoke _point :jm_getY) (JR/idiv (this :f_halfHeight) 2))))))) ((this :f_noDecimalTrigTable) :f_SCALE)))
            (return jreturn (JR/add (+ (this :f_yP) (* _y (this :f_offsetY))) (JR/invoke (this :f_offsetBehavior) :jm_PointY (this :f_halfHeight)) false)))))))
    
(set jm_setAngle_1 (fn jm_setAngle_1 [this _angle]
        (set (this :f_angleP) _angle)))
    
(set jm_setAngle_2 (fn jm_setAngle_2 [this _angle _gameLayer]
        (set (this :f_updateSinceSetAngle) false)
        (var _adjustedAngle _angle)
        (do
            (while (> _adjustedAngle 359)
                (do
            (set _adjustedAngle (JR/i16 (JR/i32 (- _adjustedAngle 360)))))))
        (do
            (while (< _adjustedAngle 0)
                (do
            (set _adjustedAngle (JR/i16 (JR/i32 (+ _adjustedAngle 360)))))))
        (var _change (JR/i16 (JR/i32 (- _adjustedAngle (this :f_angleP)))))
        (set (this :f_angleP) _adjustedAngle)
        (JR/invoke _gameLayer :jm_setRotation _change)))
    
(set jm_Angle_1 (fn jm_Angle_1 [this _gameLayer]
        (this :f_angleP)))
    
(set jm_Angle_0 (fn jm_Angle_0 [this]
        (this :f_angleP)))
    
(set jm_Variable_1 (JR/overload jm_Variable_1 ["Any" "INT" ] (fn  [this _value]
        _value)))
    
(set jm_Variable_1 (JR/overload jm_Variable_1 ["Any" "FLOAT" ] (fn  [this _value]
        _value)))
    
(set jm_VariableChildCount_1 (JR/overload jm_VariableChildCount_1 ["Any" "[I" ] (fn  [this _array]
        (length _array))))
    
(set jm_VariableChildCount_1 (JR/overload jm_VariableChildCount_1 ["Any" "[String" ] (fn  [this _array]
        (length _array))))
    
(set jm_ObjectName (fn jm_ObjectName [this]
        (this :f_name)))
    
(set jm_reset (fn jm_reset [this]
    nil))
    
(set jm_getBehavior (fn jm_getBehavior [this _index]
        ((this :f_behaviorArray) _index)))
    
(set jm_toShortString (fn jm_toShortString [this]
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _gdObjectStrings (GDObjectStrings/jm_getInstance))
        (var _positionStrings (PositionStrings/jm_getInstance))
        (var _commonLabels (CommonLabels/jm_getInstance))
        (var _stringBuilder (StringMaker/jnew_0))
        (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringBuilder :jm_append (_gdObjectStrings :f_GDOBJECT)) :jm_append ((CommonSeps/jm_getInstance) :f_COLON)) :jm_append (this :f_name)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_positionStrings :f_X_LABEL)) :jm_appendint (this :f_xP)) :jm_append (_positionStrings :f_Y_LABEL)) :jm_appendint (this :f_yP)) :jm_append (_commonLabels :f_WIDTH_LABEL)) :jm_appendint (this :f_width)) :jm_append (_commonLabels :f_HEIGHT_LABEL)) :jm_appendint (this :f_height)) :jm_toString)))
    
(set jm_toString (fn jm_toString [this]
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _graphicsStrings (GraphicsStrings/jm_getInstance))
        (var _positionStrings (PositionStrings/jm_getInstance))
        (var _commonLabels (CommonLabels/jm_getInstance))
        (var _gdObjectStrings (GDObjectStrings/jm_getInstance))
        (var _stringBuilder (StringMaker/jnew_0))
        (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringBuilder :jm_append (_gdObjectStrings :f_GDOBJECT)) :jm_append ((CommonSeps/jm_getInstance) :f_COLON)) :jm_append (this :f_name)) :jm_appendint (JR/invoke this :jm_hashCode)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_positionStrings :f_X_LABEL)) :jm_appendint (this :f_xP)) :jm_append (_positionStrings :f_Y_LABEL)) :jm_appendint (this :f_yP)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_positionStrings :f_Z_LABEL)) :jm_appendint (this :f_zOrder)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_commonLabels :f_WIDTH_LABEL)) :jm_appendint (this :f_width)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_commonLabels :f_HEIGHT_LABEL)) :jm_appendint (this :f_height)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_commonLabels :f_WIDTH_LABEL)) :jm_appendint (this :f_halfWidth)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_commonLabels :f_HEIGHT_LABEL)) :jm_appendint (this :f_halfHeight)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_graphicsStrings :f_ANIMATION)) :jm_appendint (this :f_animation)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_graphicsStrings :f_ANGLE)) :jm_append (_commonSeps :f_COLON)) :jm_appendint (this :f_angleP)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_graphicsStrings :f_MOVEMENT_ANGLE)) :jm_append (_commonSeps :f_COLON)) :jm_appendint (this :f_movement_angle)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_graphicsStrings :f_ROTATION)) :jm_append (_commonSeps :f_COLON)) :jm_appendfloat (this :f_rotationP)) :jm_append (_commonSeps :f_SPACE)) :jm_append (_graphicsStrings :f_OPACITY)) :jm_append (_commonSeps :f_COLON)) :jm_appendfloat (this :f_opacity)) :jm_toString)))

(set jproto @{:java-type "GDObject" :java-interfaces [] :jm_configureTurret jm_configureTurret :types_jm_configureTurret_7 ["Any" "String" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "DOUBLE" "BOOLEAN" ]  :jm_configureTurret_7 jm_configureTurret :jm_turret jm_turret :types_jm_turret_1 ["Any" "String" ]  :jm_turret_1 jm_turret :jm_configureClip jm_configureClip :jm_configureClip_5 jm_configureClip :jm_set_4 jm_set_4 :jm_set_4 jm_set_4 :jm_updateScale jm_updateScale :jm_updateScale_2 jm_updateScale :jm_updateSize jm_updateSize :jm_updateSize_2 jm_updateSize :jm_hasEffect jm_hasEffect :types_jm_hasEffect_1 ["Any" "String" ]  :jm_hasEffect_1 jm_hasEffect :jm_usesMultipleDirections jm_usesMultipleDirections :jm_usesMultipleDirections_0 jm_usesMultipleDirections :jm_Direction jm_Direction :jm_Direction_0 jm_Direction :jm_Animation jm_Animation :jm_Animation_0 jm_Animation :jm_directionOrAngle jm_directionOrAngle :jm_directionOrAngle_0 jm_directionOrAngle :jm_ForceAngle jm_ForceAngle :jm_ForceAngle_0 jm_ForceAngle :jm_animationFrameCount jm_animationFrameCount :jm_animationFrameCount_0 jm_animationFrameCount :jm_setAnimationByIndex jm_setAnimationByIndex :jm_setAnimationByIndex_1 jm_setAnimationByIndex :jm_getAnimationFromIndex jm_getAnimationFromIndex :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex :jm_getAnimation jm_getAnimation :types_jm_getAnimation_1 ["Any" "String" ]  :jm_getAnimation_1 jm_getAnimation :jm_setAnimation jm_setAnimation :types_jm_setAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation :jm_Width jm_Width :types_jm_Width_1 ["Any" "Graphics" ]  :jm_Width_1 jm_Width :jm_Height jm_Height :types_jm_Height_1 ["Any" "Graphics" ]  :jm_Height_1 jm_Height :jm_addX jm_addX :jm_addX_1 jm_addX :jm_setX_1 jm_setX_1 :jm_setX_1 jm_setX_1 :jm_addY jm_addY :jm_addY_1 jm_addY :jm_setY_1 jm_setY_1 :jm_setY_1 jm_setY_1 :jm_X jm_X :jm_X_0 jm_X :jm_Y jm_Y :jm_Y_0 jm_Y :jm_AngleToObject jm_AngleToObject :types_jm_AngleToObject_1 ["Any" "GDObject" ]  :jm_AngleToObject_1 jm_AngleToObject :jm_AngleToPosition jm_AngleToPosition :jm_AngleToPosition_2 jm_AngleToPosition :jm_BoundingBoxLeft jm_BoundingBoxLeft :jm_BoundingBoxLeft_0 jm_BoundingBoxLeft :jm_BoundingBoxBottom jm_BoundingBoxBottom :jm_BoundingBoxBottom_0 jm_BoundingBoxBottom :jm_BoundingBoxTop jm_BoundingBoxTop :jm_BoundingBoxTop_0 jm_BoundingBoxTop :jm_XFromAngleAndDistance jm_XFromAngleAndDistance :jm_XFromAngleAndDistance_2 jm_XFromAngleAndDistance :jm_YFromAngleAndDistance jm_YFromAngleAndDistance :jm_YFromAngleAndDistance_2 jm_YFromAngleAndDistance :jm_BoundingBoxCenterX jm_BoundingBoxCenterX :jm_BoundingBoxCenterX_0 jm_BoundingBoxCenterX :jm_BoundingBoxCenterY jm_BoundingBoxCenterY :jm_BoundingBoxCenterY_0 jm_BoundingBoxCenterY :jm_BoundingBoxRight jm_BoundingBoxRight :jm_BoundingBoxRight_0 jm_BoundingBoxRight :jm_ScaleX jm_ScaleX :jm_ScaleX_0 jm_ScaleX :jm_ScaleY jm_ScaleY :jm_ScaleY_0 jm_ScaleY :jm_collisionParts jm_collisionParts :jm_collisionParts_0 jm_collisionParts :jm_intersectsCenteredParts jm_intersectsCenteredParts :types_jm_intersectsCenteredParts_1 ["Any" "GDObject" ]  :jm_intersectsCenteredParts_1 jm_intersectsCenteredParts :jm_rotateAboutOrigin jm_rotateAboutOrigin :jm_rotateAboutOrigin_2 jm_rotateAboutOrigin :jm_CenterX jm_CenterX :jm_CenterX_0 jm_CenterX :jm_CenterY jm_CenterY :jm_CenterY_0 jm_CenterY :jm_X2 jm_X2 :jm_X2_0 jm_X2 :jm_Y2 jm_Y2 :jm_Y2_0 jm_Y2 :jm_PointX jm_PointX :types_jm_PointX_1 ["Any" "GPoint" ]  :jm_PointX_1 jm_PointX :jm_PointY jm_PointY :types_jm_PointY_1 ["Any" "GPoint" ]  :jm_PointY_1 jm_PointY :jm_setAngle_1 jm_setAngle_1 :jm_setAngle_2 jm_setAngle_2 :types_jm_setAngle_2 ["Any" "SHORT" "GDGameLayer" ]  :jm_Angle_1 jm_Angle_1 :types_jm_Angle_1 ["Any" "GDGameLayer" ]  :jm_Angle_0 jm_Angle_0 :jm_Variable_1 jm_Variable_1 :jm_Variable_1 jm_Variable_1 :jm_VariableChildCount_1 jm_VariableChildCount_1 :jm_VariableChildCount_1 jm_VariableChildCount_1 :jm_ObjectName jm_ObjectName :jm_ObjectName_0 jm_ObjectName :jm_reset jm_reset :jm_reset_0 jm_reset :jm_getBehavior jm_getBehavior :jm_getBehavior_1 jm_getBehavior :jm_toShortString jm_toShortString :jm_toShortString_0 jm_toShortString :jm_toString jm_toString :jm_toString_0 jm_toString})


