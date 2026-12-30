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
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.gd.input.GDGameGameInputMappingFactory
// import org.allbinary.animation.AnimationInterface
// import org.allbinary.game.paint.help.HelpPaintable
// import org.allbinary.game.paint.help.InputMappingHelpPaintable
// import org.allbinary.graphics.color.BasicColorFactory

@global export class GDGameInputMappingHelpPaintable extends InputMappingHelpPaintable implements AnimationInterface {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGameInputMappingHelpPaintable";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameInputMappingHelpPaintable.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameInputMappingHelpPaintable.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameInputMappingHelpPaintable.jclinitDone = true;
        GDGameInputMappingHelpPaintable.jclinit_SINGLETON(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_SINGLETON: HelpPaintable | null = null;
    static get SINGLETON(): HelpPaintable | null {
        GDGameInputMappingHelpPaintable.jclinit();
        return GDGameInputMappingHelpPaintable.jv_SINGLETON;
    }
    static set SINGLETON(value: HelpPaintable | null) {
        GDGameInputMappingHelpPaintable.jclinit();
        GDGameInputMappingHelpPaintable.jv_SINGLETON = value;
    }
    static jclinit_SINGLETON(): void {
        GDGameInputMappingHelpPaintable.jv_SINGLETON = new GDGameInputMappingHelpPaintable().jinit_GDGameInputMappingHelpPaintable_0();
    }
    

    static getInstance(): HelpPaintable | null {
        return GDGameInputMappingHelpPaintable.SINGLETON;
    }
    

    jinit_GDGameInputMappingHelpPaintable_0(): GDGameInputMappingHelpPaintable {
        if (JThrowable.pending !== null) return this;
        super.jinit_InputMappingHelpPaintable_3(jnp<GDGameGameInputMappingFactory | null>(GDGameGameInputMappingFactory.getInstance()).get(), jnp(BasicColorFactory.getInstance()).BLACK, jnp(BasicColorFactory.getInstance()).YELLOW); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    paintXY(graphics: Graphics | null, x: i32, y: i32): void {
    }
    

    paintThreedXYZ(graphics: Graphics | null, x: i32, y: i32, z: i32): void {
    }
    

    nextFrame(): void {
    }
}

