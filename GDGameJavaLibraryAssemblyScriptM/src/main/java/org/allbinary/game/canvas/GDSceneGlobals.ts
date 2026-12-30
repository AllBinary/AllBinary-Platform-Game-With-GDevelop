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
// package org.allbinary.game.canvas
// import org.allbinary.game.input.GameInputProcessor
// import org.allbinary.game.input.InputFactory

@global export class GDSceneGlobals extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDSceneGlobals";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDSceneGlobals.jclinitDone) return;
        const jsaved = JThrowable.take(); GDSceneGlobals.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDSceneGlobals.jclinitDone = true;
        GDSceneGlobals.jclinit_ACTIVE(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_ACTIVE: JThreadLocal | null = null;
    static get ACTIVE(): JThreadLocal | null {
        GDSceneGlobals.jclinit();
        return GDSceneGlobals.jv_ACTIVE;
    }
    static set ACTIVE(value: JThreadLocal | null) {
        GDSceneGlobals.jclinit();
        GDSceneGlobals.jv_ACTIVE = value;
    }
    static jclinit_ACTIVE(): void {
        GDSceneGlobals.jv_ACTIVE = new JThreadLocal().jinit_JThreadLocal_0();
    }
    instructions: GDInstructionState | null = null;
    anyKeyProcessorArray: StaticArray<GameInputProcessor | null> | null = null;
    inputProcessorArray: StaticArray<GameInputProcessor | null> | null = null;
    unmappedInputProcessorArray: StaticArray<GameInputProcessor | null> | null = null;

    jfields_GDSceneGlobals(): void {
    this.instructions = new GDInstructionState().jinit_GDInstructionState_0();
    this.anyKeyProcessorArray = new StaticArray<GameInputProcessor | null>(1);
    this.inputProcessorArray = new StaticArray<GameInputProcessor | null>(jnp(InputFactory.getInstance()).MAX);
    this.unmappedInputProcessorArray = new StaticArray<GameInputProcessor | null>(jnp(InputFactory.getInstance()).MAX);
    }

    jinit_GDSceneGlobals_0(): GDSceneGlobals {
        super.jinit_JObject_0();
        this.jfields_GDSceneGlobals();
        return this;
    }
    

    static hasCurrent(): bool {
        if (JThrowable.pending !== null) return false;
        return GDSceneGlobals.ACTIVE!.get() != null;
    }
    

    deactivate(): void {
        if (JThrowable.pending !== null) return;
        if (GDSceneGlobals.ACTIVE!.get() == this) { if (JThrowable.pending !== null) return;
            GDSceneGlobals.ACTIVE!.remove0(); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    static current(): GDSceneGlobals | null {
        if (JThrowable.pending !== null) return null;
        let globals: GDSceneGlobals | null = changetype<GDSceneGlobals | null>(GDSceneGlobals.ACTIVE!.get()); if (JThrowable.pending !== null) return null;
        if (globals == null) {
            { JThrowable.raise(new JIllegalStateException().jinit_JIllegalStateException_1("No active GDevelop scene")); return null; }
        } if (JThrowable.pending !== null) return null;
        return globals;
    }
    

    activate(): void {
        if (JThrowable.pending !== null) return;
        GDSceneGlobals.ACTIVE!.set1(this); if (JThrowable.pending !== null) return;
    }
}

// Public field names match the named children in a GDevelop coordinate array. 
@global export class VariablePoint extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.VariablePoint";
    }
    X: f64 = 0.0;
    Y: f64 = 0.0;

    jfields_VariablePoint(): void {
        
        
    }
        

        jinit_VariablePoint_2(x: f64, y: f64): VariablePoint {
            if (JThrowable.pending !== null) return this;
            super.jinit_JObject_0();
            this.jfields_VariablePoint();
            this.X = x;
            this.Y = y;
            return this;
        }
}

