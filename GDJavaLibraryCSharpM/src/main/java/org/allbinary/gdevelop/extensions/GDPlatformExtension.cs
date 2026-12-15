/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify

using System;
using System.Linq;
using GDBehaviorMetadata = org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata;
using GDProjectBehavior = org.allbinary.gdevelop.project.GDProjectBehavior;
using GDProjectBehaviorsSharedData = org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData;
using StringUtil = org.allbinary.logic.@string.StringUtil;

namespace org.allbinary.gdevelop.extensions;

public class GDPlatformExtension : GDBehaviorMetadata
{
    private static readonly GDPlatformExtension instance = new GDPlatformExtension();
    public static GDPlatformExtension getInstance()
    {
        return GDPlatformExtension.instance;
    }

    public readonly string NAMESPACE_SEP = "::";
    private GDPlatformExtension() : base(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, GDProjectBehavior.NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA)
    {
        // Constructor invocation emitted in the initializer.
    }

}

