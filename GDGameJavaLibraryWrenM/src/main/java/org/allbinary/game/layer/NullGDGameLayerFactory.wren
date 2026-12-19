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
// package org.allbinary.game.layer

import "../../../../allbinary_java" for JObject, JException, JR, RuntimeException
import "./GDGameLayerFactory" for GDGameLayerFactory

class NullGDGameLayerFactory is GDGameLayerFactory {
  javaClassName { "org.allbinary.game.layer.NullGDGameLayerFactory" }

    static NULL_GD_GAME_LAYER_FACTORY {
    if (__NULL_GD_GAME_LAYER_FACTORY_set == null) {
      __NULL_GD_GAME_LAYER_FACTORY_set = true
      __NULL_GD_GAME_LAYER_FACTORY = NullGDGameLayerFactory.new()
    }
    return __NULL_GD_GAME_LAYER_FACTORY
  }
  static NULL_GD_GAME_LAYER_FACTORY=(value) {
    __NULL_GD_GAME_LAYER_FACTORY_set = true
    __NULL_GD_GAME_LAYER_FACTORY = value
  }

  initZeroes_NullGDGameLayerFactory() {
  }
  initFields_NullGDGameLayerFactory() {
  }
    
    construct new() {
    initZeroes_NullGDGameLayerFactory()
        super(BasicArrayListUtil.getInstance().getImmutableInstance(), BasicArrayListUtil.getInstance().getImmutableInstance(), GroupFactory.getInstance().NULL_GROUP_ARRAY, BasicArrayListUtil.getInstance().getImmutableInstance(), [NullRotationAnimationFactory.getFactoryInstance()], [NullRotationAnimationFactory.getFactoryInstance()], RectangleFactory.SINGLETON, RectangleFactory.ARRAY_OF_ARRAYS, GDRotationBehaviorFactory.getInstance(), false)
    }
    

    create(gdObject) {
        Fiber.abort(JR.exception("RuntimeException", ""))
    }
}

import "../../../../org/allbinary/animation/NullRotationAnimationFactory" for NullRotationAnimationFactory
import "../../../../org/allbinary/game/identification/GroupFactory" for GroupFactory
import "../../../../org/allbinary/graphics/RectangleFactory" for RectangleFactory
import "../../../../org/allbinary/util/BasicArrayListUtil" for BasicArrayListUtil
import "./GDRotationBehaviorFactory" for GDRotationBehaviorFactory

