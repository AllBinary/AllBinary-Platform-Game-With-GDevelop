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
import "./AbeClientInformation" for AbeClientInformation

class GDGamePCClientInformation is AbeClientInformation {
  javaClassName { "org.allbinary.logic.system.security.licensing.GDGamePCClientInformation" }

    static instance {
    if (__instance_set == null) {
      __instance_set = true
      __instance = GDGamePCClientInformation.new()
    }
    return __instance
  }
  static instance=(value) {
    __instance_set = true
    __instance = value
  }
    static PC_DESC { "PC" }

  initZeroes_GDGamePCClientInformation() {
  }
  initFields_GDGamePCClientInformation() {
  }
    
    construct new() {
    initZeroes_GDGamePCClientInformation()
        super(JR.str(GDGameSoftwareInfo.getInstance().getName()) + JR.str(GDGamePCClientInformation.PC_DESC), GDGameSoftwareInfo.getInstance().getVersion(), JR.str(JR.str(JR.str(GDGameSoftwareInfo.getInstance().getName()) + JR.str(GDGamePCClientInformation.PC_DESC)) + JR.str(CommonSeps.getInstance().SPACE)) + JR.str(GDGameSoftwareInfo.getInstance().getVersion()), GDGameSoftwareInfo.getInstance().toShortString())
    }
}

import "../../../../../../org/allbinary/string/CommonSeps" for CommonSeps
import "../../../../../../org/allbinary/game/canvas/GDGameSoftwareInfo" for GDGameSoftwareInfo

