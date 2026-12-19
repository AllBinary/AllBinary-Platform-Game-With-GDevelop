<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDGameLayer" for GDGameLayer

class GDCustomGameLayer is GDGameLayer {
  javaClassName { "org.allbinary.game.layer.GDCustomGameLayer" }

  basicGeographicMapUtil { _basicGeographicMapUtil }
  basicGeographicMapUtil=(value) { _basicGeographicMapUtil = value }
  gdBehaviorUtil { _gdBehaviorUtil }
  gdBehaviorUtil=(value) { _gdBehaviorUtil = value }
  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }
  gameGlobals { _gameGlobals }
  gameGlobals=(value) { _gameGlobals = value }
  groupCommonFactory { _groupCommonFactory }
  groupCommonFactory=(value) { _groupCommonFactory = value }
  scale { _scale }
  scale=(value) { _scale = value }

  initZeroes_GDCustomGameLayer() {
    _basicGeographicMapUtil = null
    _gdBehaviorUtil = null
    _gdUtil = null
    _gameGlobals = null
    _groupCommonFactory = null
    _scale = 0.0
  }
  initFields_GDCustomGameLayer() {
        _basicGeographicMapUtil = BasicGeographicMapUtil.getInstance()
        _gdBehaviorUtil = GDBehaviorUtil.getInstance()
        _gdUtil = GDUtil.getInstance()
        _gameGlobals = GDGameGlobals.getInstance()
        _groupCommonFactory = GroupCommonFactory.getInstance()
        
  }
    
    construct new(layoutIndex, primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, gdObject, animationBehavior, resetAnimationBehavior) {
    initZeroes_GDCustomGameLayer()
        super(primitiveDrawing, gameLayerList, gameLayerDestroyedList, behaviorList, VelocityProperties.new(9600, 9600), remoteInfo, groupInterface, gdName, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, ViewPosition.getInstanceD(), gdObject, animationBehavior, resetAnimationBehavior)
        initFields_GDCustomGameLayer()
        var features = Features.getInstance()
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance()
        var isThreed = false
        if ((features.isFeature(openGLFeatureFactory.OPENGL_2D_AND_3D) || features.isFeature(openGLFeatureFactory.OPENGL_3D))) {
            isThreed = true
        }
</xsl:text><xsl:for-each select="layouts"><xsl:text>        if ((layoutIndex == </xsl:text><xsl:value-of select="position()-1"/><xsl:text>)) {
            this.handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>()
            _scale = GDConfig.getInstance().getScaleThreed(GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil.getInstance().scale)
        }
</xsl:text></xsl:for-each><xsl:text>    }
    

    onMeasure() {
        var textInterface = (this.initIndexedAnimationInterfaceArrayP[0])
        this.gdObject.width = JR.i32(((textInterface.getWidth() / _scale)))
        this.gdObject.height = textInterface.getFontHeight()
        this.setWidth(this.gdObject.width)
        this.setHeight(this.gdObject.height)
    }
    

    upp() {
    }
    

    leftp() {
    }
    

    rightp() {
    }
    

    reset() {
    }
    

    terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, dx, dy) {
    }
    

    terrainEvent(dx, dy, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
    }
    

    setValue(value) {
        (this.getDimensionalBehavior().getAnimationBehavior()).setValue(value)
    }
    

    Value() {
        return (this.getDimensionalBehavior().getAnimationBehavior()).Value()
    }
    

</xsl:text><xsl:for-each select="layouts"><xsl:if test="position() &gt; 1"><xsl:text>


</xsl:text></xsl:if><xsl:text>    handleLayout</xsl:text><xsl:value-of select="position()-1"/><xsl:text>() {
    }</xsl:text></xsl:for-each><xsl:text>
}

import "../../../../org/allbinary/game/layout/GDConfig" for GDConfig
import "../../../../org/allbinary/game/layout/GDUtil" for GDUtil
import "../../../../org/allbinary/game/canvas/GDGameGlobals" for GDGameGlobals
import "../../../../org/allbinary/game/configuration/feature/Features" for Features
import "../../../../org/allbinary/game/identification/GroupCommonFactory" for GroupCommonFactory
import "../../../../org/allbinary/game/layer/behavior/GDBehaviorUtil" for GDBehaviorUtil
import "../../../../org/allbinary/game/physics/velocity/VelocityProperties" for VelocityProperties
import "../../../../org/allbinary/graphics/opengles/OpenGLFeatureFactory" for OpenGLFeatureFactory
import "../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMapUtil" for BasicGeographicMapUtil
import "../../../../org/allbinary/view/ViewPosition" for ViewPosition
</xsl:text><xsl:for-each select="layouts"><xsl:text>import "../../../../org/allbinary/game/canvas/GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil" for GD</xsl:text><xsl:value-of select="position()-1"/><xsl:text>LayoutUtil
</xsl:text></xsl:for-each><xsl:text>
</xsl:text>
</xsl:template></xsl:stylesheet>
