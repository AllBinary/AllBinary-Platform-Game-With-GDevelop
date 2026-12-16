/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
module org_allbinary_game_layer_behavior_DraggableBehavior;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_behavior_GDBehavior;

class DraggableBehavior : org_allbinary_game_layer_behavior_GDBehavior.GDBehavior
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDBehavior = org_allbinary_game_layer_behavior_GDBehavior.GDBehavior;
    private static __gshared DraggableBehavior jcell_instance;
    private static ref DraggableBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new DraggableBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_layer_behavior_GDBehavior.GDBehavior, "process") && __traits(getOverloads, org_allbinary_game_layer_behavior_GDBehavior.GDBehavior, "process").length > 0) alias process = org_allbinary_game_layer_behavior_GDBehavior.GDBehavior.process;
    

    static DraggableBehavior getInstance()
    {
        return DraggableBehavior.instance;
    }
    

    this()
    {
    }
    

    override bool process(BasicArrayList gameLayerList, int index, Graphics graphics)
    {
        return false;
    }
}

