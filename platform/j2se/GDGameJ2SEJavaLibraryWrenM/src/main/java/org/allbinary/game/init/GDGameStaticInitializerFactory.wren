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

import "../../../../allbinary_java" for JObject, JException, JR
import "./BasicBuildGameInitializerFactory" for BasicBuildGameInitializerFactory

class GDGameStaticInitializerFactory is BasicBuildGameInitializerFactory {
  javaClassName { "org.allbinary.game.init.GDGameStaticInitializerFactory" }

    static STATIC {
    if (__STATIC_set == null) {
      __STATIC_set = true
      __STATIC = J2MEGDGameStaticInitializer.new([GDGameJ2MEEarlyResourceInitialization.new(), GDGameResourceInitialization.new(), GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.new(), GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.new()], 15)
    }
    return __STATIC
  }
  static STATIC=(value) {
    __STATIC_set = true
    __STATIC = value
  }

  initZeroes_GDGameStaticInitializerFactory() {
  }
  initFields_GDGameStaticInitializerFactory() {
  }

  construct new() {
    initZeroes_GDGameStaticInitializerFactory()
    super()
    initFields_GDGameStaticInitializerFactory()
  }
    

    getInstance() {
        return GDGameStaticInitializerFactory.STATIC
    }
}

import "../../../../org/allbinary/game/resource/GDGameJ2MEEarlyResourceInitialization" for GDGameJ2MEEarlyResourceInitialization
import "./J2MEGDGameStaticInitializer" for J2MEGDGameStaticInitializer
import "./GDGameResourceInitialization" for GDGameResourceInitialization
import "./GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization" for GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization
import "./GDGameJ2MEAnimationInterfaceFactoryResourceInitialization" for GDGameJ2MEAnimationInterfaceFactoryResourceInitialization

