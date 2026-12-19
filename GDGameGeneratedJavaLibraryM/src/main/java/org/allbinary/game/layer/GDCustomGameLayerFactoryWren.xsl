<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "./GDGameLayerFactory" for GDGameLayerFactory

class GDCustomGameLayerFactory is GDGameLayerFactory {
  javaClassName { "org.allbinary.game.layer.GDCustomGameLayerFactory" }

  primitiveDrawingAnimationFactory { _primitiveDrawingAnimationFactory }
  primitiveDrawingAnimationFactory=(value) { _primitiveDrawingAnimationFactory = value }
  width { _width }
  width=(value) { _width = value }
  height { _height }
  height=(value) { _height = value }

  initZeroes_GDCustomGameLayerFactory() {
    _primitiveDrawingAnimationFactory = null
    _width = 0
    _height = 0
  }
  initFields_GDCustomGameLayerFactory() {
        
        
        
  }
    
    construct new(primitiveDrawingAnimationFactory, gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory) {
    initZeroes_GDCustomGameLayerFactory()
        super(gameLayerList, gameLayerDestroyedList, groupInterface, behaviorList, animationInterfaceFactoryInterfaceArray, proceduralAnimationInterfaceFactoryInterfaceArray, layerInfo, rectangleArrayOfArrays, animationBehaviorFactory, true)
        initFields_GDCustomGameLayerFactory()
        _primitiveDrawingAnimationFactory = primitiveDrawingAnimationFactory
        _width = layerInfo.getWidth()
        _height = layerInfo.getHeight()
    }
    

    create(layoutIndex, name, gdObject, scaleX, scaleY, collidableBehavior) {
        if (!name.startsWith(gdObject.name)) {
            var stringUtil = StringUtil.getInstance()
            this.logUtil.put(JR.objectString(StringMaker.new().append(name).append(" 0GDObject name: ").append(gdObject.name).append(" animationInterfaceFactoryInterfaceArray size: ").appendint(this.animationInterfaceFactoryInterfaceArray.count).append(" animationInterfaceFactoryInterfaceArray[0]: ").append(stringUtil.toString(this.animationInterfaceFactoryInterfaceArray[0]))), this, "create", JR.exception("Exception", ""))
        }
        var gdObjectWidth = gdObject.Width(null)
        var gdObjectHeight = gdObject.Height(null)
        if ((((gdObjectWidth != 0) &amp;&amp; (gdObjectHeight != 0)) &amp;&amp; (((_width != gdObjectWidth) || (_height != gdObjectHeight))))) {
            this.layerInfo.setWidth(gdObjectWidth)
            this.layerInfo.setHeight(gdObjectHeight)
        } else {
            this.layerInfo.setWidth(_width)
            this.layerInfo.setHeight(_height)
        }
        var rectangle = this.init(gdObject, scaleX, scaleY)
        var gameLayer = GDCustomGameLayer.new(layoutIndex, _primitiveDrawingAnimationFactory.getInstance(0), this.gameLayerList, this.gameLayerDestroyedList, this.behaviorList, RemoteInfo.REMOTE_INFO, this.groupInterface, name, this.animationInterfaceFactoryInterfaceArray, this.proceduralAnimationInterfaceFactoryInterfaceArray, rectangle, this.rectangleArrayOfArrays, gdObject, this.animationBehaviorFactory.create(), this.resetAnimationBehavior)
        if (gameLayer.hasCollisionMask()) {
            gameLayer.setCollidableInferface(GDCustomMaskCollidableBehavior.new(collidableBehavior, true))
        } else {
            gameLayer.setCollidableInferface(GDCustomCollidableBehavior.new(collidableBehavior, true))
        }
        return gameLayer
    }
    

    init(gdObject, scaleX, scaleY) {
        gdObject.updateScale(scaleX, scaleY)
        var rectangle = Rectangle.new(PointFactory.getInstance().ZERO_ZERO, JR.i32(((this.layerInfo.getWidth() * scaleX))), JR.i32(((this.layerInfo.getHeight() * scaleY))))
        return rectangle
    }
}

import "../../../../org/allbinary/game/layer/special/GDCustomCollidableBehavior" for GDCustomCollidableBehavior
import "../../../../org/allbinary/game/layer/special/GDCustomMaskCollidableBehavior" for GDCustomMaskCollidableBehavior
import "../../../../org/allbinary/game/multiplayer/layer/RemoteInfo" for RemoteInfo
import "../../../../org/allbinary/graphics/PointFactory" for PointFactory
import "../../../../org/allbinary/graphics/Rectangle" for Rectangle
import "../../../../org/allbinary/logic/string/StringMaker" for StringMaker
import "../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "./GDCustomGameLayer" for GDCustomGameLayer

</xsl:text>
</xsl:template></xsl:stylesheet>
