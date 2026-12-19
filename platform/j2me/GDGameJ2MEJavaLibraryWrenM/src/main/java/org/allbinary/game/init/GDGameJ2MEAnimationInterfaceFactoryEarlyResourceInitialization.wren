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

class GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization is ResourceInitialization {
  javaClassName { "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization" }


  initZeroes_GDGameJ2MEAnimationInterfaceFactoryEarly62ialization() {
  }
  initFields_GDGameJ2MEAnimationInterfaceFactoryEarly62ialization() {
  }
    
    construct new() {
    initZeroes_GDGameJ2MEAnimationInterfaceFactoryEarly62ialization()
        super()
        initFields_GDGameJ2MEAnimationInterfaceFactoryEarly62ialization()
    }
    

    init() {
        var featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()
        featuredAnimationInterfaceFactoryInterfaceFactory.add(GDGameEarlyResourcesImageBasedAnimationI71aceFactory.new(GDGameEarlyResourcesImageBasedAnimationI71aceFactory.DEFAULT_EARLY_IMAGE_ANIMATIONS))
        featuredAnimationInterfaceFactoryInterfaceFactory.add(GDGameEarlyResourcesOpenGLESImageBasedAn79aceFactory.new())
    }
}

import "../../../../org/allbinary/animation/image/GDGameEarlyResourcesImageBasedAnimationI71aceFactory" for GDGameEarlyResourcesImageBasedAnimationI71aceFactory
import "../../../../org/allbinary/animation/image/GDGameEarlyResourcesOpenGLESImageBasedAn79aceFactory" for GDGameEarlyResourcesOpenGLESImageBasedAn79aceFactory
import "../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" for FeaturedAnimationInterfaceFactoryInterfaceFactory

