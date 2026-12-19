<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text># Generated Code Do Not Modify
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GDConfig/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDConfig" "jm_getInstance" args))
(defn- GDUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layout/GDUtil" "jm_getInstance" args))
(defn- GDGameGlobals/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GDGameGlobals" "jm_getInstance" args))
(defn- Features/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GroupCommonFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/identification/GroupCommonFactory" "jm_getInstance" args))
(defn- GDBehaviorUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" "jm_getInstance" args))
(defn- VelocityProperties/jnew_2 [&amp; args] (JR/call jfile "../../../../org/allbinary/game/physics/velocity/VelocityProperties" "jnew_2" args))
(defn- OpenGLFeatureFactory/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" "jm_getInstance" args))
(defn- BasicGeographicMapUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil" "jm_getInstance" args))
(defn- ViewPosition/jm_getInstanceD [&amp; args] (JR/call jfile "../../../../org/allbinary/view/ViewPosition" "jm_getInstanceD" args))
</xsl:text><xsl:for-each select="layouts"><xsl:text>(defn- GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil/jm_getInstance [&amp; args] (JR/call jfile "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil" "jm_getInstance" args))
</xsl:text></xsl:for-each><xsl:text>(import ./GDGameLayer :as GDGameLayer)

# Java class GDCustomGameLayer
(var jproto nil)
(var jnew_15 nil)
(var jm_onMeasure nil)
(var jm_upp nil)
(var jm_leftp nil)
(var jm_rightp nil)
(var jm_reset nil)
(var jm_terrainMove nil)
(var jm_terrainEvent nil)
(var jm_setValue nil)
(var jm_Value nil)
</xsl:text><xsl:for-each select="layouts"><xsl:text>(var jm_handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text> nil)
</xsl:text></xsl:for-each><xsl:text>
    
(set jnew_15 (fn jnew_15 [_layoutIndex _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays _gdObject _animationBehavior _resetAnimationBehavior]
    (var this (JR/constructorTable @{:jclass "GDCustomGameLayer" :jname "org.allbinary.game.layer.GDCustomGameLayer" :f_basicGeographicMapUtil nil :f_gdBehaviorUtil nil :f_gdUtil nil :f_gameGlobals nil :f_groupCommonFactory nil :f_scale 0.0} jproto))
        (JR/initReceiver this GDGameLayer/jproto GDGameLayer/jnew_16 _primitiveDrawing _gameLayerList _gameLayerDestroyedList _behaviorList (VelocityProperties/jnew_2 9600 9600) _remoteInfo _groupInterface _gdName _animationInterfaceFactoryInterfaceArray _proceduralAnimationInterfaceFactoryInterfaceArray _layerInfo _rectangleArrayOfArrays (ViewPosition/jm_getInstanceD) _gdObject _animationBehavior _resetAnimationBehavior)
    (put this :f_basicGeographicMapUtil (BasicGeographicMapUtil/jm_getInstance))
    (put this :f_gdBehaviorUtil (GDBehaviorUtil/jm_getInstance))
    (put this :f_gdUtil (GDUtil/jm_getInstance))
    (put this :f_gameGlobals (GDGameGlobals/jm_getInstance))
    (put this :f_groupCommonFactory (GroupCommonFactory/jm_getInstance))
    
        (var _features (Features/jm_getInstance))
        (var _openGLFeatureFactory (OpenGLFeatureFactory/jm_getInstance))
        (var _isThreed false)
        (if (or (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_2D_AND_3D)) (JR/invoke _features :jm_isFeature (_openGLFeatureFactory :f_OPENGL_3D)))
            (do
            (set _isThreed true)))
</xsl:text><xsl:for-each select="layouts"><xsl:text>        (if (= _layoutIndex </xsl:text><xsl:value-of select="position()-1"/><xsl:text>)
            (do
            (JR/invoke this :jm_handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>)
            (set (this :f_scale) (JR/invoke (GDConfig/jm_getInstance) :jm_getScaleThreed ((GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil/jm_getInstance) :f_scale)))))
</xsl:text></xsl:for-each><xsl:text>    this))
    
(set jm_onMeasure (fn jm_onMeasure [this]
        (var _textInterface ((this :f_initIndexedAnimationInterfaceArrayP) 0))
        (set ((this :f_gdObject) :f_width) (/ (JR/invoke _textInterface :jm_getWidth) (this :f_scale)))
        (set ((this :f_gdObject) :f_height) (JR/invoke _textInterface :jm_getFontHeight))
        (JR/invoke this :jm_setWidth ((this :f_gdObject) :f_width))
        (JR/invoke this :jm_setHeight ((this :f_gdObject) :f_height))))
    
(set jm_upp (fn jm_upp [this]
    nil))
    
(set jm_leftp (fn jm_leftp [this]
    nil))
    
(set jm_rightp (fn jm_rightp [this]
    nil))
    
(set jm_reset (fn jm_reset [this]
    nil))
    
(set jm_terrainMove (fn jm_terrainMove [this _geographicMapInterfaceArray _geographicMapCellTypeArray _dx _dy]
    nil))
    
(set jm_terrainEvent (fn jm_terrainEvent [this _dx _dy _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition]
    nil))
    
(set jm_setValue (fn jm_setValue [this _value]
        (JR/invoke (JR/invoke (JR/invoke this :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_setValue _value)))
    
(set jm_Value (fn jm_Value [this]
        (JR/invoke (JR/invoke (JR/invoke this :jm_getDimensionalBehavior) :jm_getAnimationBehavior) :jm_Value)))
    
</xsl:text><xsl:for-each select="layouts"><xsl:text>(set jm_handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text> (fn jm_handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text> [this]
    nil))
</xsl:text></xsl:for-each><xsl:text>
(set jproto (table/setproto @{:java-type "GDCustomGameLayer" :java-interfaces ["TopViewCharacterInterface" ] :jm_onMeasure jm_onMeasure :jm_onMeasure_0 jm_onMeasure :jm_upp jm_upp :jm_upp_0 jm_upp :jm_leftp jm_leftp :jm_leftp_0 jm_leftp :jm_rightp jm_rightp :jm_rightp_0 jm_rightp :jm_reset jm_reset :jm_reset_0 jm_reset :jm_terrainMove jm_terrainMove :jm_terrainMove_4 jm_terrainMove :jm_terrainEvent jm_terrainEvent :types_jm_terrainEvent_5 ["Any" "INT" "INT" "[BasicGeographicMap" "[GeographicMapCellType" "GeographicMapCellPosition" ]  :jm_terrainEvent_5 jm_terrainEvent :jm_setValue jm_setValue :jm_setValue_1 jm_setValue :jm_Value jm_Value :jm_Value_0 jm_Value</xsl:text><xsl:for-each select="layouts"><xsl:text> :jm_handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text> jm_handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text> :jm_handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>_0 jm_handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text></xsl:text></xsl:for-each><xsl:text>} GDGameLayer/jproto))


</xsl:text>
</xsl:template>
</xsl:stylesheet>
