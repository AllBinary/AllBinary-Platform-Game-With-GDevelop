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
// package org.allbinary.game.canvas
// import org.allbinary.game.paint.help.HelpPaintable
// import org.allbinary.graphics.color.BasicColorFactory

@global export class GDGameHelpPaintable extends HelpPaintable {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGameHelpPaintable";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameHelpPaintable.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameHelpPaintable.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameHelpPaintable.jclinitDone = true;
        GDGameHelpPaintable.jclinit_SINGLETON(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_SINGLETON: HelpPaintable | null = null;
    static get SINGLETON(): HelpPaintable | null {
        GDGameHelpPaintable.jclinit();
        return GDGameHelpPaintable.jv_SINGLETON;
    }
    static set SINGLETON(value: HelpPaintable | null) {
        GDGameHelpPaintable.jclinit();
        GDGameHelpPaintable.jv_SINGLETON = value;
    }
    static jclinit_SINGLETON(): void {
        GDGameHelpPaintable.jv_SINGLETON = new GDGameHelpPaintable().jinit_GDGameHelpPaintable_0();
    }
    

    static getInstance(): HelpPaintable | null {
        return GDGameHelpPaintable.SINGLETON;
    }
    

    jinit_GDGameHelpPaintable_0(): GDGameHelpPaintable {
        if (JThrowable.pending !== null) return this;
        super.jinit_HelpPaintable_3("Help Screen", jnp(BasicColorFactory.getInstance()).BLACK, jnp(BasicColorFactory.getInstance()).RED); if (JThrowable.pending !== null) return this;
        this.setInputInfoP(StaticArray.fromArray<string | null>(["Line 1", "Line 2"])); if (JThrowable.pending !== null) return this;
        return this;
    }
}

