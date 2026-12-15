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
using CollidableCompositeLayer = org.allbinary.game.layer.CollidableCompositeLayer;

namespace org.allbinary.game.layer.special;

public class TempGameLayerUtil
{
    private static readonly TempGameLayerUtil instance = new TempGameLayerUtil();
    public static TempGameLayerUtil getInstance()
    {
        return TempGameLayerUtil.instance;
    }

    public readonly CollidableCompositeLayer[] gameLayerArray = new CollidableCompositeLayer[5];
    public virtual void clear()
    {
        for (int index = 0; index < 5; index++) {
            this.gameLayerArray[index] = null;
        }
    }

    public virtual void clear2()
    {
        this.clear();
    }

}

