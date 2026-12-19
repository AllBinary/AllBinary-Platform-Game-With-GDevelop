<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:template match="/game">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.layer.special

import "../../../../../allbinary_java" for JObject, JException, JR, Exception, RuntimeException
import "../../../../../org/allbinary/game/collision/CollidableBaseBehavior" for CollidableBaseBehavior

class GDCustomCollidableBehavior is CollidableBaseBehavior {
  javaClassName { "org.allbinary.game.layer.special.GDCustomCollidableBehavior" }

  stringUtil { _stringUtil }
  stringUtil=(value) { _stringUtil = value }
  conditionWIthGroupActions { _conditionWIthGroupActions }
  conditionWIthGroupActions=(value) { _conditionWIthGroupActions = value }

  initZeroes_GDCustomCollidableBehavior() {
    _stringUtil = null
    _conditionWIthGroupActions = null
  }
  initFields_GDCustomCollidableBehavior() {
        _stringUtil = StringUtil.getInstance()
        
  }
    
    construct new(collidableBehavior, collidable) {
    initZeroes_GDCustomCollidableBehavior()
        super(collidable)
        initFields_GDCustomCollidableBehavior()
        _conditionWIthGroupActions = collidableBehavior
    }
    

    isCollision(ownerLayer, collisionLayer) {
        var collisionMaskCustomGameLayer = (collisionLayer)
        return super.isCollision(ownerLayer, collisionLayer)
    }
    

    isCollision2(ownerLayer, collisionLayer) {
        if (((collisionLayer.getCollidableInferface()).conditionWIthGroupActions.groupWithActionsList.size() &gt; 0)) {
            if ((ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0])) {
                return super.isCollision(ownerLayer, collisionLayer)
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

import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "./TempGameLayerUtil" for TempGameLayerUtil

</xsl:text>
</xsl:template></xsl:stylesheet>
