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
// package org.allbinary.game.input
// import org.allbinary.game.input.event.GameKeyEvent
// import org.allbinary.layer.AllBinaryLayerManager

@global export class GDRGameInputProcessor extends GameInputProcessor {

    jclassName(): string {
        return "org.allbinary.game.input.GDRGameInputProcessor";
    }
    releasedGameInputProcessor: GameInputProcessor | null = null;

    jfields_GDRGameInputProcessor(): void {
    this.releasedGameInputProcessor = GameInputProcessor.getInstance();
    }

    jinit_GDRGameInputProcessor_0(): GDRGameInputProcessor {
        super.jinit_GameInputProcessor_0();
        this.jfields_GDRGameInputProcessor();
        return this;
    }
    

    processReleasedEvent(allbinaryLayerManager: AllBinaryLayerManager | null, gameKeyEvent: GameKeyEvent | null): void {
    }
}

