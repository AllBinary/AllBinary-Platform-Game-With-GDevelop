/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
module org_allbinary_gdevelop_extensions_GDPlatformExtension;

import jall;
static import org_allbinary_gdevelop_extensions_builtin_metadata_GDBehaviorMetadata;
static import org_allbinary_gdevelop_project_GDProjectBehavior;
static import org_allbinary_gdevelop_project_GDProjectBehaviorsSharedData;
static import org_allbinary_logic_string_StringUtil;

class GDPlatformExtension : org_allbinary_gdevelop_extensions_builtin_metadata_GDBehaviorMetadata.GDBehaviorMetadata
{
    alias GDBehaviorMetadata = org_allbinary_gdevelop_extensions_builtin_metadata_GDBehaviorMetadata.GDBehaviorMetadata;
    alias GDProjectBehavior = org_allbinary_gdevelop_project_GDProjectBehavior.GDProjectBehavior;
    alias GDProjectBehaviorsSharedData = org_allbinary_gdevelop_project_GDProjectBehaviorsSharedData.GDProjectBehaviorsSharedData;
    alias StringUtil = org_allbinary_logic_string_StringUtil.StringUtil;
    string NAMESPACE_SEP = "::";
    private static __gshared GDPlatformExtension jcell_instance;
    private static ref GDPlatformExtension instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDPlatformExtension();
}
    static if (__traits(hasMember, org_allbinary_gdevelop_extensions_builtin_metadata_GDBehaviorMetadata.GDBehaviorMetadata, "getInstance") && __traits(getOverloads, org_allbinary_gdevelop_extensions_builtin_metadata_GDBehaviorMetadata.GDBehaviorMetadata, "getInstance").length > 0) alias getInstance = org_allbinary_gdevelop_extensions_builtin_metadata_GDBehaviorMetadata.GDBehaviorMetadata.getInstance;
    

    static GDPlatformExtension getInstance()
    {
        return GDPlatformExtension.instance;
    }
    

    this()
    {
        super(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, GDProjectBehavior.NULL_GDBEHAVIOR, GDProjectBehaviorsSharedData.NULL_GDBEHAVIORSHAREDDATA);
    }
}

