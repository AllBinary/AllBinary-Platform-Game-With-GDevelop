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
// package org.allbinary.game.init

import "../../../../allbinary_java" for JObject, JException, JR, Exception
import "../../../../org/allbinary/game/resource/ResourceInitialization" for ResourceInitialization

class GDGameJ2MEAnimationInterfaceFactoryResourceInitialization is ResourceInitialization {
  javaClassName { "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization" }


  initZeroes_GDGameJ2MEAnimationInterfaceFactoryResou57ialization() {
  }
  initFields_GDGameJ2MEAnimationInterfaceFactoryResou57ialization() {
  }
    
    construct new() {
    initZeroes_GDGameJ2MEAnimationInterfaceFactoryResou57ialization()
        super()
        initFields_GDGameJ2MEAnimationInterfaceFactoryResou57ialization()
    }
    

    init() {
        var featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()
        featuredAnimationInterfaceFactoryInterfaceFactory.add(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.new(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS))
        featuredAnimationInterfaceFactoryInterfaceFactory.add(GDGameOpenGLESImageBasedAnimationInterfa65aceFactory.new())
    }
}

import "../../../../org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" for GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
import "../../../../org/allbinary/animation/image/GDGameOpenGLESImageBasedAnimationInterfa65aceFactory" for GDGameOpenGLESImageBasedAnimationInterfa65aceFactory
import "../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" for FeaturedAnimationInterfaceFactoryInterfaceFactory

