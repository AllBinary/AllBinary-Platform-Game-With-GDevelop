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

using System;
using System.Linq;

namespace org.allbinary.game.layout;

public class GDStrings
{
    private static readonly GDStrings instance = new GDStrings();
    public static GDStrings getInstance()
    {
        return GDStrings.instance;
    }

    public readonly string CANVAS_NEW = "Canvas is to new to process this action: ";
    public readonly string SCENE_NEW = "Scene is to new to process this action: ";
    public readonly string LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: ";
}

