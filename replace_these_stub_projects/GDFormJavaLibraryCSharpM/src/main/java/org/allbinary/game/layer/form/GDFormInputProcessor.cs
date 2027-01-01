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

namespace org.allbinary.game.layer.form;

public class GDFormInputProcessor
{
    private static readonly GDFormInputProcessor instance = new GDFormInputProcessor();
    public static readonly GDForm gdForm = new GDForm();
    public static GDFormInputProcessor getInstance()
    {
        return GDFormInputProcessor.instance;
    }

    public virtual void append(GDFormInput gdFormInput)
    {
    }

    public virtual void open()
    {
    }

    public virtual void close()
    {
    }

    public virtual void reset()
    {
    }

}

