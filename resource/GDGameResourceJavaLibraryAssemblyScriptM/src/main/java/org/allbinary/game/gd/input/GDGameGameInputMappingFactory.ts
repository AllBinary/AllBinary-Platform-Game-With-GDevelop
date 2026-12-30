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
// package org.allbinary.game.gd.input
// import org.allbinary.game.input.GameKeyFactory
// import org.allbinary.game.input.mapping.GameInputMapping

@global export class GDGameGameInputMappingFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.game.gd.input.GDGameGameInputMappingFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameGameInputMappingFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameGameInputMappingFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameGameInputMappingFactory.jclinitDone = true;
        GDGameGameInputMappingFactory.jclinit_SINGLETON(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_SINGLETON: GDGameGameInputMappingFactory | null = null;
    static get SINGLETON(): GDGameGameInputMappingFactory | null {
        GDGameGameInputMappingFactory.jclinit();
        return GDGameGameInputMappingFactory.jv_SINGLETON;
    }
    static set SINGLETON(value: GDGameGameInputMappingFactory | null) {
        GDGameGameInputMappingFactory.jclinit();
        GDGameGameInputMappingFactory.jv_SINGLETON = value;
    }
    static jclinit_SINGLETON(): void {
        GDGameGameInputMappingFactory.jv_SINGLETON = new GDGameGameInputMappingFactory().jinit_GDGameGameInputMappingFactory_0();
    }
    gameInputMappingArray: StaticArray<GameInputMapping | null> | null = null;

    jfields_GDGameGameInputMappingFactory(): void {
    this.gameInputMappingArray = new StaticArray<GameInputMapping | null>(7);
    }
    

    static getInstance(): GDGameGameInputMappingFactory | null {
        return GDGameGameInputMappingFactory.SINGLETON;
    }
    

    jinit_GDGameGameInputMappingFactory_0(): GDGameGameInputMappingFactory {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GDGameGameInputMappingFactory();
        let gameKeyFactory: GameKeyFactory | null = GameKeyFactory.getInstance(); if (JThrowable.pending !== null) return this;
        JArrays.put(this.gameInputMappingArray, 0, new GameInputMapping().jinit_GameInputMapping_2("Fire", gameKeyFactory!.KEY_NUM1)); if (JThrowable.pending !== null) return this;
        JArrays.put(this.gameInputMappingArray, 1, new GameInputMapping().jinit_GameInputMapping_2("Up", gameKeyFactory!.UP)); if (JThrowable.pending !== null) return this;
        JArrays.put(this.gameInputMappingArray, 2, new GameInputMapping().jinit_GameInputMapping_2("Left", gameKeyFactory!.LEFT)); if (JThrowable.pending !== null) return this;
        JArrays.put(this.gameInputMappingArray, 3, new GameInputMapping().jinit_GameInputMapping_2("Right", gameKeyFactory!.RIGHT)); if (JThrowable.pending !== null) return this;
        JArrays.put(this.gameInputMappingArray, 4, new GameInputMapping().jinit_GameInputMapping_2("Down", gameKeyFactory!.DOWN)); if (JThrowable.pending !== null) return this;
        JArrays.put(this.gameInputMappingArray, 5, new GameInputMapping().jinit_GameInputMapping_2("Zoom Out", gameKeyFactory!.KEY_NUM3)); if (JThrowable.pending !== null) return this;
        JArrays.put(this.gameInputMappingArray, 6, new GameInputMapping().jinit_GameInputMapping_2("Zoom In", gameKeyFactory!.KEY_NUM0)); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    get(): StaticArray<GameInputMapping | null> | null {
        return this.gameInputMappingArray;
    }
}

