/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.threed.min3d

@global export class PlatformAppShaderResources extends JObject {

    jclassName(): string {
        return "org.allbinary.graphics.threed.min3d.PlatformAppShaderResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (PlatformAppShaderResources.jclinitDone) return;
        const jsaved = JThrowable.take(); PlatformAppShaderResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        PlatformAppShaderResources.jclinitDone = true;
        PlatformAppShaderResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: PlatformAppShaderResources | null = null;
    static get instance(): PlatformAppShaderResources | null {
        PlatformAppShaderResources.jclinit();
        return PlatformAppShaderResources.jv_instance;
    }
    static set instance(value: PlatformAppShaderResources | null) {
        PlatformAppShaderResources.jclinit();
        PlatformAppShaderResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        PlatformAppShaderResources.jv_instance = new PlatformAppShaderResources().jinit_PlatformAppShaderResources_0();
    }

    jinit_PlatformAppShaderResources_0(): PlatformAppShaderResources {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): PlatformAppShaderResources | null {
        return PlatformAppShaderResources.instance;
    }
    

    add(): void {
    }
}

