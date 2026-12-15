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

using System;
using System.Linq;
using GameInputProcessor = org.allbinary.game.input.GameInputProcessor;
using InputFactory = org.allbinary.game.input.InputFactory;

namespace org.allbinary.game.canvas;

public class GDSceneGlobals
{
    public readonly GameInputProcessor[] anyKeyProcessorArray = new GameInputProcessor[1];
    public readonly GameInputProcessor[] inputProcessorArray = new GameInputProcessor[InputFactory.getInstance().MAX];
    public readonly GameInputProcessor[] unmappedInputProcessorArray = new GameInputProcessor[InputFactory.getInstance().MAX];
}

