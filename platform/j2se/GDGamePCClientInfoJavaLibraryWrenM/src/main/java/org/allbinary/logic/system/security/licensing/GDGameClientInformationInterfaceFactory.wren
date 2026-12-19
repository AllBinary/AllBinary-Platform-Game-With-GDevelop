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
// package org.allbinary.logic.system.security.licensing

import "../../../../../../allbinary_java" for JObject, JException, JR
import "./ClientInformationFactory" for ClientInformationFactory

class GDGameClientInformationInterfaceFactory is ClientInformationFactory {
  javaClassName { "org.allbinary.logic.system.security.licensing.GDGameClientInformationInterfaceFactory" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDGameClientInformationInterfaceFactory.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }

  initZeroes_GDGameClientInformationInterfaceFactory() {
  }
  initFields_GDGameClientInformationInterfaceFactory() {
  }

  construct new() {
    initZeroes_GDGameClientInformationInterfaceFactory()
    super()
    initFields_GDGameClientInformationInterfaceFactory()
  }
    

    static getFactoryInstance() {
        return GDGameClientInformationInterfaceFactory.instance
    }
    

    getInstance() {
        return GDGamePCClientInformation.instance
    }
}

import "./GDGamePCClientInformation" for GDGamePCClientInformation

