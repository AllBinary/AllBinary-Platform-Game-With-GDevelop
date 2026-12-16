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

class GDRGameInputProcessor : GameInputProcessor
{
    GameInputProcessor@ releasedGameInputProcessor;

    // Java field initializers run after the super constructor
    void jfields_GDRGameInputProcessor()
    {
    @this.releasedGameInputProcessor = GameInputProcessor::getInstance();
    }

    GDRGameInputProcessor@ jinit_GDRGameInputProcessor()
    {
        this.jinit_GameInputProcessor();
        this.jfields_GDRGameInputProcessor();
        return this;
    }
    

    void processReleasedEvent(AllBinaryLayerManager@ allbinaryLayerManager, GameKeyEvent@ gameKeyEvent)
    {
    }
}

