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
static import org_allbinary_game_layout_GDUtil;
static import org_allbinary_util_BasicArrayList;
static import org_allbinary_game_layer_behavior_GDBehavior;

class DestroyOutsideBehavior : org_allbinary_game_layer_behavior_GDBehavior.GDBehavior
{
    alias Graphics = javax_microedition_lcdui_Graphics.Graphics;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias GDUtil = org_allbinary_game_layout_GDUtil.GDUtil;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    alias GDBehavior = org_allbinary_game_layer_behavior_GDBehavior.GDBehavior;
    private GDUtil gdUtil; alias gdUtil_jfield = gdUtil;

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_DestroyOutsideBehavior()
{
    this.gdUtil = GDUtil.getInstance();
}

this()
{
    this.jfields_DestroyOutsideBehavior();
}
    static if (__traits(hasMember, org_allbinary_game_layer_behavior_GDBehavior.GDBehavior, "process") && __traits(getOverloads, org_allbinary_game_layer_behavior_GDBehavior.GDBehavior, "process").length > 0) alias process = org_allbinary_game_layer_behavior_GDBehavior.GDBehavior.process;
    

    override bool process(BasicArrayList gameLayerList, int index, Graphics graphics)
    {
        return this.process(gameLayerList, index, graphics, 0);
    }
    

    bool process(BasicArrayList gameLayerList, int index, Graphics graphics, double border)
    {
        return this.process(gameLayerList, index, graphics, border, this.SceneWindowWidth(), this.SceneWindowHeight());
    }
    

    bool process(BasicArrayList gameLayerList, int index, Graphics graphics, double border, int sceneWidth, int sceneHeight)
    {
        GDGameLayer gameLayer = jcast!(GDGameLayer)(gameLayerList.get(index));
        GDObject gdObject = gameLayer.gdObject;
        if (gdObject is null) {
            return false;
        }
        if (cast(double) (gdObject.xP) > cast(double) (sceneWidth + gdObject.Width(graphics)) + border) {
            return true;
        }
        if (cast(double) (gdObject.yP) > cast(double) (sceneHeight + gdObject.Height(graphics)) + border) {
            return true;
        }
        if (cast(double) (gdObject.yP + gdObject.Height(graphics)) < -border) {
            return true;
        }
        if (cast(double) (gdObject.xP + gdObject.Width(graphics)) < -border) {
            return true;
        }
        return false;
    }
    

    int SceneWindowWidth()
    {
        return this.gdUtil.SceneWindowWidth();
    }
    

    int SceneWindowHeight()
    {
        return this.gdUtil.SceneWindowHeight();
    }
}

