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

public class BaseOffsetBehavior
{
    private static readonly BaseOffsetBehavior instance = new BaseOffsetBehavior();
    public static BaseOffsetBehavior getInstance()
    {
        return BaseOffsetBehavior.instance;
    }

    public virtual int PointX(int value)
    {
        return 0;
    }

    public virtual int PointY(int value)
    {
        return 0;
    }

}

