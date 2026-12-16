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
module org_allbinary_game_layer_behavior_DestroyOutsideBehavior;

import jall;
static import javax_microedition_lcdui_Graphics;
static import org_allbinary_game_layer_GDGameLayer;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_behavior_GDBehavior;

class DestroyOutsideBehavior : org_allbinary_game_layer_behavior_GDBehavior.GDBehavior
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GameTickDisplayInfoSingleton = org_allbinary_graphics_displayable_GameTickDisplayInfoSingleton.GameTickDisplayInfoSingleton;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDBehavior = org_allbinary_game_layer_behavior_GDBehavior.GDBehavior;
    private GameTickDisplayInfoSingleton gameTickDisplayInfoSingleton;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DestroyOutsideBehavior()
{
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
}

this()
{
    this.jfields_DestroyOutsideBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_layer_behavior_GDBehavior.GDBehavior, "process") && __traits(getOverloads, org_allbinary_game_layer_behavior_GDBehavior.GDBehavior, "process").length > 0) alias process = org_allbinary_game_layer_behavior_GDBehavior.GDBehavior.process;
    

    override bool process(BasicArrayList gameLayerList, int index, Graphics graphics)
    {
        GDGameLayer gameLayer = jcast!(GDGameLayer)(gameLayerList.get(index));
        GDObject gdObject = gameLayer.gdObject;
        if (gdObject is null) {
            return false;
        }
        if (gdObject.xP > this.SceneWindowWidth() + gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.yP > this.SceneWindowHeight() + gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.yP < -gdObject.Width(graphics)) {
            return true;
        }
        if (gdObject.xP < -gdObject.Height(graphics)) {
            return true;
        }
        return false;
    }
    

    int SceneWindowWidth()
    {
        return this.gameTickDisplayInfoSingleton.getLastWidth();
    }
    

    int SceneWindowHeight()
    {
        return this.gameTickDisplayInfoSingleton.getLastHeight();
    }
}

