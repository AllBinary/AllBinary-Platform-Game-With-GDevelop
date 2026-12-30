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
// package org.allbinary.game.layer
// import org.allbinary.graphics.GPoint

@global export interface SoftJoystickInterface {
    

    setId(id: i32): void;
    

    getId(): i32;
    

    setPoint(point: GPoint | null): void;
    

    getPoint(): GPoint | null;
    

    setStickForceX(stickForceX: f32): void;
    

    setStickForceY(stickForceY: f32): void;
    

    StickForceX(): f32;
    

    StickForceY(): f32;
}

