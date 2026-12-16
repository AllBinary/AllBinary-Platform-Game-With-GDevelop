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
module org_allbinary_game_canvas_GDSceneGlobals;

import jall;
static import org_allbinary_game_input_GameInputProcessor;
static import org_allbinary_game_input_InputFactory;

class GDSceneGlobals : JObjectBase
{
    alias GameInputProcessor = org_allbinary_game_input_GameInputProcessor.GameInputProcessor;
    alias InputFactory = org_allbinary_game_input_InputFactory.InputFactory;
    GameInputProcessor[] anyKeyProcessorArray;
    GameInputProcessor[] inputProcessorArray;
    GameInputProcessor[] unmappedInputProcessorArray;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDSceneGlobals()
{
    this.anyKeyProcessorArray = new GameInputProcessor[](1);
    this.inputProcessorArray = new GameInputProcessor[](InputFactory.getInstance().MAX);
    this.unmappedInputProcessorArray = new GameInputProcessor[](InputFactory.getInstance().MAX);
}

this()
{
    this.jfields_GDSceneGlobals();
}
}

