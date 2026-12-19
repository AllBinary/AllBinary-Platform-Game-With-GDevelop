/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.special

import "../../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../../org/allbinary/game/collision/CollidableBaseBehavior" for CollidableBaseBehavior

class GDWithAllBinaryCollidableBehavior is CollidableBaseBehavior {
  javaClassName { "org.allbinary.game.layer.special.GDWithAllBinaryCollidableBehavior" }

  conditionWIthGroupActions { _conditionWIthGroupActions }
  conditionWIthGroupActions=(value) { _conditionWIthGroupActions = value }
  IS_COLLISION { _IS_COLLISION }
  IS_COLLISION=(value) { _IS_COLLISION = value }

  initZeroes_GDWithAllBinaryCollidableBehavior() {
    _conditionWIthGroupActions = null
    _IS_COLLISION = null
  }
  initFields_GDWithAllBinaryCollidableBehavior() {
        
        _IS_COLLISION = "isCollision"
  }
    
    construct new(collidableBehavior, collidable) {
    initZeroes_GDWithAllBinaryCollidableBehavior()
        super(collidable)
        initFields_GDWithAllBinaryCollidableBehavior()
        _conditionWIthGroupActions = collidableBehavior
    }
    

    isCollision(ownerLayer, collisionLayer) {
        var gdWithAllBinaryCollidableBehavior = (collisionLayer.getCollidableInferface())
        if ((gdWithAllBinaryCollidableBehavior.conditionWIthGroupActions.groupWithActionsList.size() > 0)) {
            if ((ownerLayer.getGroupInterface()[0] != collisionLayer.getGroupInterface()[0])) {
                if ((ownerLayer != collisionLayer)) {
                    return super.isCollision(ownerLayer, collisionLayer)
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
        if ((_conditionWIthGroupActions.groupWithActionsList.size() > 0)) {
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
                    if (!((index < size))) break
                indexOfGroup = _conditionWIthGroupActions.groupWithActionsList.indexOf(groupInterfaceArray[index])
                if ((indexOfGroup >= 0)) {
                    node = (_conditionWIthGroupActions.actionForGroupsList.get(indexOfGroup))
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
        var stringUtil = StringUtil.getInstance()
        var size = ownerLayer.getGroupInterface().count
        if (true) {
            var index = 0
            var jfirst = true
            while (true) {
                if (!jfirst) {
                    index = JR.i32(index + 1)
                }
                jfirst = false
                if (!((index < size))) break
            stringBuilder.append(stringUtil.toString(ownerLayer.getGroupInterface()[index]))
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
                if (!((index < size))) break
            stringBuilder.append(stringUtil.toString(collisionLayer.getGroupInterface()[index]))
            }
        }
        return JR.objectString(stringBuilder)
    }
}

import "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" for ForcedLogUtil
import "../../../../../org/allbinary/logic/string/StringUtil" for StringUtil
import "./TempGameLayerUtil" for TempGameLayerUtil

