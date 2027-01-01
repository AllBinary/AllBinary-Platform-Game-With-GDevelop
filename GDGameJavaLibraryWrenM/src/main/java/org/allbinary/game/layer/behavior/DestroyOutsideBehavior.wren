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
// package org.allbinary.game.layer.behavior

import "../../../../../allbinary_java" for JObject, JException, JR
import "./GDBehavior" for GDBehavior

class DestroyOutsideBehavior is GDBehavior {
  javaClassName { "org.allbinary.game.layer.behavior.DestroyOutsideBehavior" }

  gdUtil { _gdUtil }
  gdUtil=(value) { _gdUtil = value }

  initZeroes_DestroyOutsideBehavior() {
    _gdUtil = null
  }
  initFields_DestroyOutsideBehavior() {
        _gdUtil = GDUtil.getInstance()
  }

  construct new() {
    initZeroes_DestroyOutsideBehavior()
    super()
    initFields_DestroyOutsideBehavior()
  }
    

    process(gameLayerList, index, graphics) {
        return this.process(gameLayerList, index, graphics, 0)
    }
    

    process(gameLayerList, index, graphics, border) {
        return this.process(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight())
    }
    

    process(gameLayerList, index, graphics, border, sceneWidth, sceneHeight) {
        var gameLayer = gameLayerList.get(index)
        var gdObject = gameLayer.gdObject
        if ((gdObject == null)) {
            return false
        }
        if ((gdObject.xP > (JR.i32(sceneWidth + gdObject.Width(graphics)) + border))) {
            return true
        }
        if ((gdObject.yP > (JR.i32(sceneHeight + gdObject.Height(graphics)) + border))) {
            return true
        }
        if ((JR.i32(gdObject.yP + gdObject.Height(graphics)) < -border)) {
            return true
        }
        if ((JR.i32(gdObject.xP + gdObject.Width(graphics)) < -border)) {
            return true
        }
        return false
    }
    

    SceneWindowWidth() {
        return _gdUtil.SceneWindowWidth()
    }
    

    SceneWindowHeight() {
        return _gdUtil.SceneWindowHeight()
    }
}

import "../../../../../org/allbinary/game/layout/GDUtil" for GDUtil

