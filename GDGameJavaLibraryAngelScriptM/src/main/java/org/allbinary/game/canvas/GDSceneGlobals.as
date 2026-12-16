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

class GDSceneGlobals : JObjectBase
{
    GameInputProcessor@[]@ anyKeyProcessorArray;
    GameInputProcessor@[]@ inputProcessorArray;
    GameInputProcessor@[]@ unmappedInputProcessorArray;

    // Java field initializers run after the super constructor
    void jfields_GDSceneGlobals()
    {
    @this.anyKeyProcessorArray = array<GameInputProcessor@>(1);
    @this.inputProcessorArray = array<GameInputProcessor@>(InputFactory::getInstance().MAX);
    @this.unmappedInputProcessorArray = array<GameInputProcessor@>(InputFactory::getInstance().MAX);
    }

    GDSceneGlobals@ jinit_GDSceneGlobals()
    {
        this.jfields_GDSceneGlobals();
        return this;
    }
}

