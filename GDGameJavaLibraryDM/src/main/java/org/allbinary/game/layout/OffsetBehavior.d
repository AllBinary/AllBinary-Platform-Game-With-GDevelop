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
module org_allbinary_game_layout_OffsetBehavior;

import jall;
static import org_allbinary_game_layout_BaseOffsetBehavior;

class OffsetBehavior : org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior
{
    alias BaseOffsetBehavior = org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior;
    private static __gshared OffsetBehavior jcell_instance;
    private static ref OffsetBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new OffsetBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior, "getInstance") && __traits(getOverloads, org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior, "getInstance").length > 0) alias getInstance = org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior, "PointX") && __traits(getOverloads, org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior, "PointX").length > 0) alias PointX = org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior.PointX;
    static if (__traits(hasMember, org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior, "PointY") && __traits(getOverloads, org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior, "PointY").length > 0) alias PointY = org_allbinary_game_layout_BaseOffsetBehavior.BaseOffsetBehavior.PointY;
    

    static OffsetBehavior getInstance()
    {
        return OffsetBehavior.instance;
    }
    

    override int PointX(int value)
    {
        return value;
    }
    

    override int PointY(int value)
    {
        return value;
    }
}

