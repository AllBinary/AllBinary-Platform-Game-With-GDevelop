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
using StringMaker = org.allbinary.logic.@string.StringMaker;

namespace org.allbinary.game.layout;

public class GDNodeStatsFactory : BaseGDNodeStats
{
    private static readonly BaseGDNodeStats instance = new BaseGDNodeStats();
    public static BaseGDNodeStats getInstance()
    {
        return GDNodeStatsFactory.instance;
    }

    private readonly CallCountGDNodeStats callCountGDNodeStats = new CallCountGDNodeStats();
    private readonly CallStackGDNodeStats callStackGDNodeStats = new CallStackGDNodeStats();
    public override void reset()
    {
        this.callCountGDNodeStats.reset();
        this.callStackGDNodeStats.reset();
    }

    public override void push(int index, int name)
    {
        this.callCountGDNodeStats.push(index, name);
        this.callStackGDNodeStats.push(index, name);
    }

    public override void log(StringMaker stringBuilder, object anyType)
    {
        this.callCountGDNodeStats.log(stringBuilder);
        this.callStackGDNodeStats.log(stringBuilder, anyType);
    }

}

