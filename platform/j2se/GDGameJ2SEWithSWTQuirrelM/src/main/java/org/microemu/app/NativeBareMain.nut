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

::NativeBareMain <- class(::JObject) {
    static jclassname = "NativeBareMain";
    static jpackage = "org.microemu.app";
    static jinterfaces = " ";

    function initFields_NativeBareMain() {
    }

    function jinit_NativeBareMain_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NativeBareMain();
        return this;
    }
    

    function main_1(args) {
        ::BareMain.main2_7(args, "GDGameMIDlet", "/gd_icon.ico", 1280, 720, false, false);
    }
}


