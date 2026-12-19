/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.microemu.app

import "../../../allbinary_java" for JObject, JException, JR

class NativeBareMain is JObject {
  javaClassName { "org.microemu.app.NativeBareMain" }


  initZeroes_NativeBareMain() {
  }
  initFields_NativeBareMain() {
  }

  construct new() {
    initZeroes_NativeBareMain()
    super()
    initFields_NativeBareMain()
  }
    

    static main(args) {
        BareMain.main2(args, "GDGameDesktopMIDlet", "/gd_icon.ico", 1280, 720, false, false)
    }
}

import "./BareMain" for BareMain

