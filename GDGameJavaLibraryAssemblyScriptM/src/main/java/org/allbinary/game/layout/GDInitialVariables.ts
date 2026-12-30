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
// package org.allbinary.game.layout

@global export class GDInitialVariables extends JObject {

    jclassName(): string {
        return "org.allbinary.game.layout.GDInitialVariables";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDInitialVariables.jclinitDone) return;
        const jsaved = JThrowable.take(); GDInitialVariables.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDInitialVariables.jclinitDone = true;
        GDInitialVariables.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDInitialVariables | null = null;
    static get instance(): GDInitialVariables | null {
        GDInitialVariables.jclinit();
        return GDInitialVariables.jv_instance;
    }
    static set instance(value: GDInitialVariables | null) {
        GDInitialVariables.jclinit();
        GDInitialVariables.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDInitialVariables.jv_instance = new GDInitialVariables().jinit_GDInitialVariables_0();
    }

    jinit_GDInitialVariables_0(): GDInitialVariables {
        super.jinit_JObject_0();
        return this;
    }
    

    static getInstance(): GDInitialVariables | null {
        return GDInitialVariables.instance;
    }
    

    reset(): void {
    }
}

