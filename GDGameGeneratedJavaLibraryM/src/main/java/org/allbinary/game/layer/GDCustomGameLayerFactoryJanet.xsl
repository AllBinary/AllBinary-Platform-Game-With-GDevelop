<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDCustomCollidableBehavior/jnew_2 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/special/GDCustomCollidableBehavior" "jnew_2" args))
(defn- GDCustomMaskCollidableBehavior/jnew_2 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior" "jnew_2" args))
(defn- RemoteInfo/jstatic_REMOTE_INFO [&amp; args] (JR/call jfile "../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" "jstatic_REMOTE_INFO" args))
(defn- PointFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- StringMaker/jnew_0 [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ./GDGameLayerFactory :as GDGameLayerFactory)
(defn- GDCustomGameLayer/jnew_15 [&amp; args] (JR/call jfile "./GDCustomGameLayer" "jnew_15" args))

# Java class GDCustomGameLayerFactory
(var jproto nil)
(var jnew_10 nil)
(var jm_create nil)
(var jm_init nil)

    
(set jnew_10 (fn jnew_10 [_primitiveDrawingAnimationFactory _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory]
    (var this (JR/constructorTable @{:jclass "GDCustomGameLayerFactory" :jname "org.allbinary.game.layer.GDCustomGameLayerFactory" :f_primitiveDrawingAnimationFactory nil :f_width 0 :f_height 0} jproto))
        (JR/initReceiver this GDGameLayerFactory/jproto GDGameLayerFactory/jnew_10 _gameLayerList _gameLayerDestroyedList _groupInterface _behaviorList _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _animationBehaviorFactory </xsl:text><xsl:value-of select="not(properties/resetAnimationBehavior='false')"/><xsl:text>)
    
    
    
        (set (this :f_primitiveDrawingAnimationFactory) _primitiveDrawingAnimationFactory)
        (set (this :f_width) (JR/invoke _layerInfo :jm_getWidth))
        (set (this :f_height) (JR/invoke _layerInfo :jm_getHeight))
    this))
    
(set jm_create (fn jm_create [this _layoutIndex _name _gdObject _scaleX _scaleY _collidableBehavior]
        (if (not (JR/startsWith _name (_gdObject :f_name)))
            (do
            (var _stringUtil (StringUtil/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append _name) :jm_append " 0GDObject name: ") :jm_append (_gdObject :f_name)) :jm_append " animationInterfaceFactoryInterfaceArray size: ") :jm_appendint (length (this :f_animationInterfaceFactoryInterfaceArray))) :jm_append " animationInterfaceFactoryInterfaceArray[0]: ") :jm_append (JR/invoke _stringUtil :jm_toString ((this :f_animationInterfaceFactoryInterfaceArray) 0))) :jm_toString) this "create" (JR/newException "Exception"))))
        (var _gdObjectWidth (JR/invoke _gdObject :jm_Width nil))
        (var _gdObjectHeight (JR/invoke _gdObject :jm_Height nil))
        (if (and (and (not= _gdObjectWidth 0) (not= _gdObjectHeight 0)) (or (not= (this :f_width) _gdObjectWidth) (not= (this :f_height) _gdObjectHeight)))
            (do
            (JR/invoke (this :f_layerInfo) :jm_setWidth _gdObjectWidth)
            (JR/invoke (this :f_layerInfo) :jm_setHeight _gdObjectHeight))
            (do
            (JR/invoke (this :f_layerInfo) :jm_setWidth (this :f_width))
            (JR/invoke (this :f_layerInfo) :jm_setHeight (this :f_height))))
        (var _rectangle (JR/invoke this :jm_init _gdObject _scaleX _scaleY))
        (var _gameLayer (GDCustomGameLayer/jnew_15 _layoutIndex (JR/invoke (this :f_primitiveDrawingAnimationFactory) :jm_getInstance 0) (this :f_gameLayerList) (this :f_gameLayerDestroyedList) (this :f_behaviorList) (RemoteInfo/jstatic_REMOTE_INFO) (this :f_groupInterface) _name (this :f_animationInterfaceFactoryInterfaceArray) (this :f_proceduralAnimationInterfaceFactoryInterfaceArray) _rectangle (this :f_rectangleArrayOfArrays) _gdObject (JR/invoke (this :f_animationBehaviorFactory) :jm_create) (this :f_resetAnimationBehavior)))
        (if (JR/invoke _gameLayer :jm_hasCollisionMask)
            (do
            (JR/invoke _gameLayer :jm_setCollidableInferface (GDCustomMaskCollidableBehavior/jnew_2 _collidableBehavior true)))
            (do
            (JR/invoke _gameLayer :jm_setCollidableInferface (GDCustomCollidableBehavior/jnew_2 _collidableBehavior true))))
        _gameLayer))
    
(set jm_init (fn jm_init [this _gdObject _scaleX _scaleY]
        (JR/invoke _gdObject :jm_updateScale _scaleX _scaleY)
        (var _rectangle (Rectangle/jnew_3 ((PointFactory/jm_getInstance) :f_ZERO_ZERO) (* (JR/invoke (this :f_layerInfo) :jm_getWidth) _scaleX) (* (JR/invoke (this :f_layerInfo) :jm_getHeight) _scaleY)))
        _rectangle))

(set jproto (table/setproto @{:java-type "GDCustomGameLayerFactory" :java-interfaces [] :jm_create jm_create :types_jm_create_6 ["Any" "INT" "String" "GDObject" "FLOAT" "FLOAT" "GDConditionWithGroupActions" ]  :jm_create_6 jm_create :jm_init jm_init :types_jm_init_3 ["Any" "GDObject" "FLOAT" "FLOAT" ]  :jm_init_3 jm_init} GDGameLayerFactory/jproto))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
