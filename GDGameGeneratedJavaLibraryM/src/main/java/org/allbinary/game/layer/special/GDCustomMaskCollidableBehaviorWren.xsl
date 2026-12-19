<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer.special

import "../../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "../../../../../org/allbinary/game/collision/CollidableBaseBehavior" for CollidableBaseBehavior

class GDCustomMaskCollidableBehavior is CollidableBaseBehavior {
  javaClassName { "org.allbinary.game.layer.special.GDCustomMaskCollidableBehavior" }

  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  rectangleCollisionUtil { _rectangleCollisionUtil }
  rectangleCollisionUtil=(value) { _rectangleCollisionUtil = value }
  conditionWIthGroupActions { _conditionWIthGroupActions }
  conditionWIthGroupActions=(value) { _conditionWIthGroupActions = value }
  COLLISION_MASK_COLOR { _COLLISION_MASK_COLOR }
  COLLISION_MASK_COLOR=(value) { _COLLISION_MASK_COLOR = value }
  basicColorUtil { _basicColorUtil }
  basicColorUtil=(value) { _basicColorUtil = value }

  initZeroes_GDCustomMaskCollidableBehavior() {
    _stringUtil = null
    _rectangleCollisionUtil = null
    _conditionWIthGroupActions = null
    _COLLISION_MASK_COLOR = null
    _basicColorUtil = null
  }
  initFields_GDCustomMaskCollidableBehavior() {
        _stringUtil = StringUtil.getInstance()
        _rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        
        _COLLISION_MASK_COLOR = BasicColorFactory.getInstance().YELLOW
        _basicColorUtil = BasicColorSetUtil.getInstance()
  }
    
    construct new(collidableBehavior, collidable) {
    initZeroes_GDCustomMaskCollidableBehavior()
        super(collidable)
        initFields_GDCustomMaskCollidableBehavior()
        _conditionWIthGroupActions = collidableBehavior
    }
    

    update() {
        Fiber.abort(JR.exception("RuntimeException", this.commonStrings.NOT_IMPLEMENTED))
    }
    

    isCollision(ownerLayer, collisionLayer) {
        if ((ownerLayer == collisionLayer)) {
            return false
        }
        var gameGlobals = GDGameGlobals.getInstance()
        var customGameLayer = (collisionLayer)
        var collisionMaskCustomGameLayer2 = ownerLayer
        var frame = collisionMaskCustomGameLayer2.getIndexedAnimationInterface().getFrame()
        var ownerMaskRectangle = collisionMaskCustomGameLayer2.rectangleArrayOfArrays[collisionMaskCustomGameLayer2.gdObject.animation][frame]
        var ownerMaskPoint = ownerMaskRectangle.getPoint()
        var ownerViewPosition = ownerLayer.getViewPosition()
        var ownerViewX = ownerViewPosition.getX()
        var ownerViewY = ownerViewPosition.getY()
        var viewPosition = customGameLayer.getViewPosition()
        var viewX = viewPosition.getX()
        var viewY = viewPosition.getY()
        if (customGameLayer.hasCollisionMask()) {
            var frame2 = customGameLayer.getIndexedAnimationInterface().getFrame()
            var maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame2]
            var maskPoint = maskRectangle.getPoint()
            return _rectangleCollisionUtil.isCollision((ownerViewX + ownerMaskPoint.getX()), (ownerViewY + ownerMaskPoint.getY()), ((ownerViewX + ownerMaskPoint.getX()) + ownerMaskRectangle.getWidth()), ((ownerViewY + ownerMaskPoint.getY()) + ownerMaskRectangle.getHeight()), (viewX + maskPoint.getX()), (viewY + maskPoint.getY()), ((viewX + maskPoint.getX()) + maskRectangle.getWidth()), ((viewY + maskPoint.getY()) + maskRectangle.getHeight()))
        } else {
            return _rectangleCollisionUtil.isCollision((ownerViewX + ownerMaskPoint.getX()), (ownerViewY + ownerMaskPoint.getY()), ((ownerViewX + ownerMaskPoint.getX()) + ownerMaskRectangle.getWidth()), ((ownerViewY + ownerMaskPoint.getY()) + ownerMaskRectangle.getHeight()), viewX, viewY, (viewX + customGameLayer.getWidth()), (viewY + customGameLayer.getHeight()))
        }
    }
    

    isCollision2(ownerLayer, collisionLayer) {
        if ((ownerLayer == collisionLayer)) {
            return false
        }
        var customGameLayer = (collisionLayer)
        if (((customGameLayer.getCollidableInferface()).conditionWIthGroupActions.groupWithActionsList.size() &gt; 0)) {
            if ((ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0])) {
                var collisionMackCustomGameLayer = ownerLayer
                var frame = collisionMackCustomGameLayer.getIndexedAnimationInterface().getFrame()
                var ownerMaskRectangle = collisionMackCustomGameLayer.rectangleArrayOfArrays[collisionMackCustomGameLayer.gdObject.animation][frame]
                var ownerMaskPoint = ownerMaskRectangle.getPoint()
                var ownerViewPosition = ownerLayer.getViewPosition()
                var ownerViewX = ownerViewPosition.getX()
                var ownerViewY = ownerViewPosition.getY()
                var viewPosition = customGameLayer.getViewPosition()
                var viewX = viewPosition.getX()
                var viewY = viewPosition.getY()
                if (customGameLayer.hasCollisionMask()) {
                    var frame2 = customGameLayer.getIndexedAnimationInterface().getFrame()
                    var maskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame2]
                    var maskPoint = maskRectangle.getPoint()
                    return _rectangleCollisionUtil.isCollision((ownerViewX + ownerMaskPoint.getX()), (ownerViewY + ownerMaskPoint.getY()), ((ownerViewX + ownerMaskPoint.getX()) + ownerMaskRectangle.getWidth()), ((ownerViewY + ownerMaskPoint.getY()) + ownerMaskRectangle.getHeight()), (viewX + maskPoint.getX()), (viewY + maskPoint.getY()), ((viewX + maskPoint.getX()) + maskRectangle.getWidth()), ((viewY + maskPoint.getY()) + maskRectangle.getHeight()))
                } else {
                    return _rectangleCollisionUtil.isCollision((ownerViewX + ownerMaskPoint.getX()), (ownerViewY + ownerMaskPoint.getY()), ((ownerViewX + ownerMaskPoint.getX()) + ownerMaskRectangle.getWidth()), ((ownerViewY + ownerMaskPoint.getY()) + ownerMaskRectangle.getHeight()), viewX, viewY, (viewX + customGameLayer.getWidth()), (viewY + customGameLayer.getHeight()))
                }
            }
        } else {
        }
        return false
    }
    

    collide(ownerLayer, collisionLayer) {
        if ((collisionLayer).isDestroyed()) {
            return
        }
        if ((ownerLayer).isDestroyed()) {
            return
        }
        if ((_conditionWIthGroupActions.groupWithActionsList.size() &gt; 0)) {
            var groupInterfaceArray = collisionLayer.getGroupInterface()
            var size = groupInterfaceArray.count
            var indexOfGroup = 0
            var node = null
            if (true) {
                var index = 0
                var jfirst = true
                while (true) {
                    if (!jfirst) {
                        index = JR.i32(index + 1)
                    }
                    jfirst = false
                    if (!((index &lt; size))) break
                indexOfGroup = _conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray[index])
                if ((indexOfGroup &gt;= 0)) {
                    node = (_conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup))
                    if (true) {
                        Fiber.abort(JR.exception("RuntimeException", ""))
                    }
                    var tempGameLayerUtil = TempGameLayerUtil.getInstance()
                    tempGameLayerUtil.clear()
                    tempGameLayerUtil.gameLayerArray[0] = ownerLayer
                    tempGameLayerUtil.gameLayerArray[1] = collisionLayer
                    tempGameLayerUtil.clear2()
                }
                }
            }
        } else {
        }
    }
    

    isCollisionInterface(ownerLayer, collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log("No Longer Used", this)
        return false
    }
    

    collideInterface(ownerLayer, collidableInterfaceCompositeInterface) {
        ForcedLogUtil.log("No Longer Used", this)
    }
    

    paint(ownerLayer, graphics) {
        var jerror0 = Fiber.new {
            var customGameLayer = ownerLayer
            var frame = customGameLayer.getIndexedAnimationInterface().getFrame()
            var ownerMaskRectangle = customGameLayer.rectangleArrayOfArrays[customGameLayer.gdObject.animation][frame]
            var ownerMaskPoint = ownerMaskRectangle.getPoint()
            var viewPosition = ownerLayer.getViewPosition()
            var viewX = viewPosition.getX()
            var viewY = viewPosition.getY()
            _basicColorUtil.setBasicColorP(graphics, _COLLISION_MASK_COLOR)
            graphics.drawRect((viewX + ownerMaskPoint.getX()), (viewY + ownerMaskPoint.getY()), ownerMaskRectangle.getWidth(), ownerMaskRectangle.getHeight())
        }.try()
        if (jerror0 != null) {
            var e = JR.caught(jerror0)
            this.logUtil.put(JR.str(this.commonStrings.EXCEPTION) + JR.str(ownerLayer.getName()), this, this.commonStrings.CONSTRUCTOR, e)
        }
    }
    

    toString(ownerLayer, collisionLayer, stringBuilder) {
        var size = ownerLayer.getGroupInterface().count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            stringBuilder.append(_stringUtil.toString(ownerLayer.getGroupInterface()[index]))
            }
        }
        stringBuilder.append(" != ")
        size = collisionLayer.getGroupInterface().count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index &lt; size))) break
            stringBuilder.append(_stringUtil.toString(collisionLayer.getGroupInterface()[index]))
            }
        }
        return JR.objectString(stringBuilder)
    }
}

import "../../../../../org/allbinary/game/canvas/GDGameGlobals" for GDGameGlobals
import "../../../../../org/allbinary/graphics/color/BasicColorFactory" for BasicColorFactory
import "../../../../../org/allbinary/graphics/color/BasicColorSetUtil" for BasicColorSetUtil
import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "../../../../../org/allbinary/math/RectangleCollisionUtil" for RectangleCollisionUtil
import "./TempGameLayerUtil" for TempGameLayerUtil

</xsl:text>
</xsl:template></xsl:stylesheet>
