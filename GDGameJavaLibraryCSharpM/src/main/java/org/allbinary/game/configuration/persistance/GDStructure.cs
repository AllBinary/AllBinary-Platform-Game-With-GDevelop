/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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

namespace org.allbinary.game.configuration.persistance;

public class GDStructure
{
    private static readonly GDStructure instance = new GDStructure();
    public static GDStructure getInstance()
    {
        return GDStructure.instance;
    }

    public int Size = -1;
    public virtual int getJSONType()
    {
        throw new SystemException();
    }

    public virtual string toJSONAsString()
    {
        throw new SystemException();
    }

}

