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
module org_allbinary_game_layout_GDNodeStatsFactory;

import jall;
static import org_allbinary_logic_string_StringMaker;
static import org_allbinary_game_layout_BaseGDNodeStats;
static import org_allbinary_game_layout_CallCountGDNodeStats;
static import org_allbinary_game_layout_CallStackGDNodeStats;

class GDNodeStatsFactory : org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats
{
    alias StringMaker = org_allbinary_logic_string_StringMaker.StringMaker;
    alias BaseGDNodeStats = org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats;
    alias CallCountGDNodeStats = org_allbinary_game_layout_CallCountGDNodeStats.CallCountGDNodeStats;
    alias CallStackGDNodeStats = org_allbinary_game_layout_CallStackGDNodeStats.CallStackGDNodeStats;
    private CallCountGDNodeStats callCountGDNodeStats;
    private CallStackGDNodeStats callStackGDNodeStats;
    private static __gshared BaseGDNodeStats jcell_instance;
    private static ref BaseGDNodeStats instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new BaseGDNodeStats();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_GDNodeStatsFactory()
{
    this.callCountGDNodeStats = new CallCountGDNodeStats();
    this.callStackGDNodeStats = new CallStackGDNodeStats();
}

this()
{
    this.jfields_GDNodeStatsFactory();
}
    static if (__traits(hasMember, org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats, "reset") && __traits(getOverloads, org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats, "reset").length > 0) alias reset = org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats.reset;
    static if (__traits(hasMember, org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats, "push") && __traits(getOverloads, org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats, "push").length > 0) alias push = org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats.push;
    static if (__traits(hasMember, org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats, "log") && __traits(getOverloads, org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats, "log").length > 0) alias log = org_allbinary_game_layout_BaseGDNodeStats.BaseGDNodeStats.log;
    

    static BaseGDNodeStats getInstance()
    {
        return GDNodeStatsFactory.instance;
    }
    

    override void reset()
    {
        this.callCountGDNodeStats.reset();
        this.callStackGDNodeStats.reset();
    }
    

    override void push(int index, int name)
    {
        this.callCountGDNodeStats.push(index, name);
        this.callStackGDNodeStats.push(index, name);
    }
    

    override void log(StringMaker stringBuilder, JObject anyType)
    {
        this.callCountGDNodeStats.log(stringBuilder);
        this.callStackGDNodeStats.log(stringBuilder, anyType);
    }
}

