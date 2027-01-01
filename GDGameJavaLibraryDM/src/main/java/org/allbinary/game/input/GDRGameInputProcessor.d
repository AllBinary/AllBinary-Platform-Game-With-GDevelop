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
module org_allbinary_game_input_GDRGameInputProcessor;

import jall;
static import org_allbinary_game_input_event_GameKeyEvent;
static import org_allbinary_layer_AllBinaryLayerManager;
static import org_allbinary_game_input_GameInputProcessor;

class GDRGameInputProcessor : org_allbinary_game_input_GameInputProcessor.GameInputProcessor
{
    alias GameKeyEvent = org_allbinary_game_input_event_GameKeyEvent.GameKeyEvent;
    alias AllBinaryLayerManager = org_allbinary_layer_AllBinaryLayerManager.AllBinaryLayerManager;
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    GameInputProcessor releasedGameInputProcessor; alias releasedGameInputProcessor_jfield = releasedGameInputProcessor;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDRGameInputProcessor()
{
    this.releasedGameInputProcessor = GameInputProcessor.getInstance();
}

this()
{
    this.jfields_GDRGameInputProcessor();
}
    static if (__traits(hasMember, org_allbinary_game_input_GameInputProcessor.GameInputProcessor, "processReleasedEvent") && __traits(getOverloads, org_allbinary_game_input_GameInputProcessor.GameInputProcessor, "processReleasedEvent").length > 0) alias processReleasedEvent = org_allbinary_game_input_GameInputProcessor.GameInputProcessor.processReleasedEvent;
    

    override void processReleasedEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
    {
    }
}

