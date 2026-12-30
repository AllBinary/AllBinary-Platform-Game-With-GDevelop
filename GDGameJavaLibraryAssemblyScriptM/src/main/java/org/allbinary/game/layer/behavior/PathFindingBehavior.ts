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
// package org.allbinary.game.layer.behavior
// import javax.microedition.lcdui.Graphics
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.PathFindingLayerInterface
// import org.allbinary.game.layout.GDObject
// import org.allbinary.util.BasicArrayList

@global export class PathFindingBehavior extends GDBehavior {

    jclassName(): string {
        return "org.allbinary.game.layer.behavior.PathFindingBehavior";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (PathFindingBehavior.jclinitDone) return;
        const jsaved = JThrowable.take(); PathFindingBehavior.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        PathFindingBehavior.jclinitDone = true;
        PathFindingBehavior.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: PathFindingBehavior | null = null;
    static get instance(): PathFindingBehavior | null {
        PathFindingBehavior.jclinit();
        return PathFindingBehavior.jv_instance;
    }
    static set instance(value: PathFindingBehavior | null) {
        PathFindingBehavior.jclinit();
        PathFindingBehavior.jv_instance = value;
    }
    static jclinit_instance(): void {
        PathFindingBehavior.jv_instance = new PathFindingBehavior().jinit_PathFindingBehavior_0();
    }
    

    static getInstance(): PathFindingBehavior | null {
        return PathFindingBehavior.instance;
    }
    

    jinit_PathFindingBehavior_0(): PathFindingBehavior {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDBehavior_0();
        return this;
    }
    

    process(gameLayerList: BasicArrayList | null, index: i32, graphics: Graphics | null): bool {
        if (JThrowable.pending !== null) return false;
        let gameLayer: GDGameLayer | null = changetype<GDGameLayer | null>(gameLayerList!.get(index)); if (JThrowable.pending !== null) return false;
        let gdObject: GDObject | null = gameLayer!.gdObject;
        if (gdObject == null) {
            return false;
        }
        return false;
    }
    

    setTarget(sourceGameLayer: GDGameLayer | null, targetGameLayer: GDGameLayer | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        targetGameLayer!.setAllBinaryGameLayerManager(sourceGameLayer!.allBinaryGameLayerManagerP); if (JThrowable.pending !== null) return;
        let pathFindingLayerInterface: PathFindingLayerInterface | null = (changetype<PathFindingLayerInterface | null>(sourceGameLayer));
        pathFindingLayerInterface!.setTarget(changetype<PathFindingLayerInterface | null>(targetGameLayer)); if (JThrowable.pending !== null) return;
    }
}

