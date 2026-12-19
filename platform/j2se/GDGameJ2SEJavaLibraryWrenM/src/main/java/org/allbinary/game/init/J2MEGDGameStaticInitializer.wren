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
import "../../../../org/allbinary/game/init/GDGameStaticInitializer" for GDGameStaticInitializer

class J2MEGDGameStaticInitializer is GDGameStaticInitializer {
  javaClassName { "org.allbinary.game.init.J2MEGDGameStaticInitializer" }


  initZeroes_J2MEGDGameStaticInitializer() {
  }
  initFields_J2MEGDGameStaticInitializer() {
  }
    
    construct new(resourceInitializationArray, portion) {
    initZeroes_J2MEGDGameStaticInitializer()
        super(resourceInitializationArray, portion)
    }
    

    initFeatureResources() {
        FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().add(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.new(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.DEFAULT_IMAGE_ANIMATIONS))
    }
}

import "../../../../org/allbinary/animation/image/GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" for GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
import "../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" for FeaturedAnimationInterfaceFactoryInterfaceFactory

