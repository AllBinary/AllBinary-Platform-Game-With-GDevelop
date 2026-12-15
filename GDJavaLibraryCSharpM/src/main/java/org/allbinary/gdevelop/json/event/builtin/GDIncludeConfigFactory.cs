/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;

namespace org.allbinary.gdevelop.json.@event.builtin;

public class GDIncludeConfigFactory
{
    private static readonly GDIncludeConfigFactory instance = new GDIncludeConfigFactory();
    public static GDIncludeConfigFactory getInstance()
    {
        return GDIncludeConfigFactory.instance;
    }

    public readonly int INCLUDE_ALL = 0;
    public readonly int INCLUDE_EVENTS_GROUP = 1;
}

