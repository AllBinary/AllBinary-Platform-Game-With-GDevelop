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
module org_allbinary_game_layer_behavior_PathFindingBehavior;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layer_PathFindingLayerInterface;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_behavior_GDBehavior;

class PathFindingBehavior : org_allbinary_game_layer_behavior_GDBehavior.GDBehavior
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias PathFindingLayerInterface = org_allbinary_game_layer_PathFindingLayerInterface.PathFindingLayerInterface;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDBehavior = org_allbinary_game_layer_behavior_GDBehavior.GDBehavior;
    private static __gshared PathFindingBehavior jcell_instance;
    private static ref PathFindingBehavior instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new PathFindingBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_layer_behavior_GDBehavior.GDBehavior, "process") && __traits(getOverloads, org_allbinary_game_layer_behavior_GDBehavior.GDBehavior, "process").length > 0) alias process = org_allbinary_game_layer_behavior_GDBehavior.GDBehavior.process;
    

    static PathFindingBehavior getInstance()
    {
        return PathFindingBehavior.instance;
    }
    

    this()
    {
    }
    

    override bool process(BasicArrayList gameLayerList, int index, Graphics graphics)
    {
        GDGameLayer gameLayer = jcast!(GDGameLayer)(gameLayerList.get(index));
        GDObject gdObject = gameLayer.gdObject;
        if (gdObject is null) {
            return false;
        }
        return false;
    }
    

    void setTarget(GDGameLayer sourceGameLayer, GDGameLayer targetGameLayer, int x, int y)
    {
        targetGameLayer.setAllBinaryGameLayerManager(sourceGameLayer.allBinaryGameLayerManagerP);
        PathFindingLayerInterface pathFindingLayerInterface = (jcast!(PathFindingLayerInterface)(sourceGameLayer));
        pathFindingLayerInterface.setTarget(jcast!(PathFindingLayerInterface)(targetGameLayer));
    }
}

