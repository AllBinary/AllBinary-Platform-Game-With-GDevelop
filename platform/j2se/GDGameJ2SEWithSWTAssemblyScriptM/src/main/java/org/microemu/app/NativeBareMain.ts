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

@global export class NativeBareMain extends JObject {

    jclassName(): string {
        return "org.microemu.app.NativeBareMain";
    }

    jinit_NativeBareMain_0(): NativeBareMain {
        super.jinit_JObject_0();
        return this;
    }
    

    static main(args: StaticArray<string | null> | null): void {
        if (JThrowable.pending !== null) return;
        BareMain.main2(args, "GDGameDesktopMIDlet", "/gd_icon.ico", 1280, 720, false, false); if (JThrowable.pending !== null) return;
    }
}

