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
(defn- GDInitialVariables/jm_getInstance [& args] (JR/call jfile "./GDInitialVariables" "jm_getInstance" args))
(defn- BaseOffsetBehavior/jm_getInstance [& args] (JR/call jfile "./BaseOffsetBehavior" "jm_getInstance" args))
(defn- OffsetBehavior/jm_getInstance [& args] (JR/call jfile "./OffsetBehavior" "jm_getInstance" args))
(defn- GDConfig/jm_getInstance [& args] (JR/call jfile "./GDConfig" "jm_getInstance" args))
(defn- GDObjectStrings/jm_getInstance [& args] (JR/call jfile "./GDObjectStrings" "jm_getInstance" args))

# Java class GDObject
(var jproto nil)
(var jnew_4 nil)
(var jm_set nil)
(var jm_updateScale nil)
(var jm_updateSize nil)
(var jm_ForceAngle nil)
(var jm_getAnimationFromIndex nil)
(var jm_getAnimation nil)
(var jm_setAnimation nil)
(var jm_Width nil)
(var jm_Height nil)
(var jm_setX_1 nil)
(var jm_setX_1 nil)
(var jm_setY_1 nil)
(var jm_setY_1 nil)
(var jm_X nil)
(var jm_Y nil)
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

    
(set jnew_4 (fn jnew_4 [_width _height _name _type]
    (var this (JR/constructorTable @{:jclass "GDObject" :jname "org.allbinary.game.layout.GDObject" :f_logUtil nil :f_noDecimalTrigTable nil :f_initialVariables nil :f_name nil :f_type nil :f_behaviorArray nil :f_isBehaviorEnabledArray nil :f_hasBehaviorArray nil :f_offsetBehavior nil :f_xP 0 :f_yP 0 :f_zOrder 0 :f_rotationP 0.0 :f_rotationZP 0.0 :f_angleP 0 :f_movement_angle 0 :f_scaleX 0.0 :f_scaleY 0.0 :f_initScaleX 0.0 :f_initScaleY 0.0 :f_customScale 0.0 :f_animation 0 :f_timeScale 0.0 :f_opacity 0.0 :f_basicColor nil :f_widthAtInitialScale 0 :f_heightAtInitialScale 0 :f_width 0 :f_height 0 :f_halfWidth 0 :f_halfHeight 0 :f_updateSinceSetAngle false :f_forceAngle 0 :f_offsetX 0.0 :f_offsetY 0.0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_noDecimalTrigTable (NoDecimalTrigTable/jm_getInstance))
    (put this :f_initialVariables (GDInitialVariables/jm_getInstance))
    
    
    (put this :f_behaviorArray (array/new-filled ((GDBehaviorUtil/jm_getInstance) :f_MAX) nil))
    (put this :f_isBehaviorEnabledArray (JR/tagArray "Z" (array/new-filled 10 false)))
    (put this :f_hasBehaviorArray (JR/tagArray "Z" (array/new-filled 10 false)))
    
    
    
    
    
    
    
    
    (put this :f_scaleX 1.0)
    (put this :f_scaleY 1.0)
    (put this :f_initScaleX 1.0)
    (put this :f_initScaleY 1.0)
    (put this :f_customScale 1.0)
    
    (put this :f_timeScale 1.0)
    (put this :f_opacity 255)
    (put this :f_basicColor ((BasicColorFactory/jm_getInstance) :f_NULL_COLOR))
    
    
    
    
    
    
    
    (put this :f_forceAngle 0)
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
    
(set jm_set (fn jm_set [this _unknown _x _y _zOrder]
        (set (this :f_xP) _x)
        (set (this :f_yP) _y)
        (set (this :f_zOrder) _zOrder)))
    
(set jm_updateScale (fn jm_updateScale [this _scaleX _scaleY]
        (set (this :f_initScaleX) _scaleX)
        (set (this :f_initScaleY) _scaleY)
        (JR/invoke this :jm_updateSize (JR/d2i (* (this :f_width) _scaleX)) (JR/d2i (* (this :f_height) _scaleY)))))
    
(set jm_updateSize (fn jm_updateSize [this _width _height]
        (set (this :f_width) _width)
        (set (this :f_height) _height)
        (set (this :f_halfWidth) (JR/idiv _width 2))
        (set (this :f_halfHeight) (JR/idiv _height 2))))
    
(set jm_ForceAngle (fn jm_ForceAngle [this]
        (this :f_forceAngle)))
    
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
    
(set jm_setX_1 (JR/overload jm_setX_1 ["Any" "DOUBLE" ] (fn  [this _x]
        (JR/invoke this :jm_setX (JR/d2i _x)))))
    
(set jm_setX_1 (JR/overload jm_setX_1 ["Any" "INT" ] (fn  [this _x]
        (set (this :f_xP) _x))))
    
(set jm_setY_1 (JR/overload jm_setY_1 ["Any" "DOUBLE" ] (fn  [this _y]
        (JR/invoke this :jm_setY (JR/d2i _y)))))
    
(set jm_setY_1 (JR/overload jm_setY_1 ["Any" "INT" ] (fn  [this _y]
        (set (this :f_yP) _y))))
    
(set jm_X (fn jm_X [this]
        (this :f_xP)))
    
(set jm_Y (fn jm_Y [this]
        (this :f_yP)))
    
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
        (set (this :f_angleP) _adjustedAngle)
        (JR/invoke _gameLayer :jm_setRotation _adjustedAngle)))
    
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

(set jproto @{:java-type "GDObject" :java-interfaces [] :jm_set jm_set :types_jm_set_4 ["Any" "String" "INT" "INT" "INT" ]  :jm_set_4 jm_set :jm_updateScale jm_updateScale :jm_updateScale_2 jm_updateScale :jm_updateSize jm_updateSize :jm_updateSize_2 jm_updateSize :jm_ForceAngle jm_ForceAngle :jm_ForceAngle_0 jm_ForceAngle :jm_getAnimationFromIndex jm_getAnimationFromIndex :jm_getAnimationFromIndex_1 jm_getAnimationFromIndex :jm_getAnimation jm_getAnimation :types_jm_getAnimation_1 ["Any" "String" ]  :jm_getAnimation_1 jm_getAnimation :jm_setAnimation jm_setAnimation :types_jm_setAnimation_1 ["Any" "String" ]  :jm_setAnimation_1 jm_setAnimation :jm_Width jm_Width :types_jm_Width_1 ["Any" "Graphics" ]  :jm_Width_1 jm_Width :jm_Height jm_Height :types_jm_Height_1 ["Any" "Graphics" ]  :jm_Height_1 jm_Height :jm_setX_1 jm_setX_1 :jm_setX_1 jm_setX_1 :jm_setY_1 jm_setY_1 :jm_setY_1 jm_setY_1 :jm_X jm_X :jm_X_0 jm_X :jm_Y jm_Y :jm_Y_0 jm_Y :jm_X2 jm_X2 :jm_X2_0 jm_X2 :jm_Y2 jm_Y2 :jm_Y2_0 jm_Y2 :jm_PointX jm_PointX :types_jm_PointX_1 ["Any" "GPoint" ]  :jm_PointX_1 jm_PointX :jm_PointY jm_PointY :types_jm_PointY_1 ["Any" "GPoint" ]  :jm_PointY_1 jm_PointY :jm_setAngle_1 jm_setAngle_1 :jm_setAngle_2 jm_setAngle_2 :types_jm_setAngle_2 ["Any" "SHORT" "GDGameLayer" ]  :jm_Angle_1 jm_Angle_1 :types_jm_Angle_1 ["Any" "GDGameLayer" ]  :jm_Angle_0 jm_Angle_0 :jm_Variable_1 jm_Variable_1 :jm_Variable_1 jm_Variable_1 :jm_VariableChildCount_1 jm_VariableChildCount_1 :jm_VariableChildCount_1 jm_VariableChildCount_1 :jm_ObjectName jm_ObjectName :jm_ObjectName_0 jm_ObjectName :jm_reset jm_reset :jm_reset_0 jm_reset :jm_getBehavior jm_getBehavior :jm_getBehavior_1 jm_getBehavior :jm_toShortString jm_toShortString :jm_toShortString_0 jm_toShortString :jm_toString jm_toString :jm_toString_0 jm_toString})


