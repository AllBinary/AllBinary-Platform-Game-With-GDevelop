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
module org_allbinary_game_layer_ScalableProcessor;

import jall;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_game_layout_GDObject;
static import org_allbinary_game_layer_ScalableBaseProcessor;
static import org_allbinary_game_layer_GDGameLayer;

class ScalableProcessor : org_allbinary_game_layer_ScalableBaseProcessor.ScalableBaseProcessor
{
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias GDObject = org_allbinary_game_layout_GDObject.GDObject;
    alias ScalableBaseProcessor = org_allbinary_game_layer_ScalableBaseProcessor.ScalableBaseProcessor;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private static __gshared ScalableProcessor jcell_instance;
    private static ref ScalableProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ScalableProcessor();
}
    static if (__traits(hasMember, org_allbinary_game_layer_ScalableBaseProcessor.ScalableBaseProcessor, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_ScalableBaseProcessor.ScalableBaseProcessor, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_ScalableBaseProcessor.ScalableBaseProcessor.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_ScalableBaseProcessor.ScalableBaseProcessor, "process") && __traits(getOverloads, org_allbinary_game_layer_ScalableBaseProcessor.ScalableBaseProcessor, "process").length > 0) alias process = org_allbinary_game_layer_ScalableBaseProcessor.ScalableBaseProcessor.process;
    

    static ScalableProcessor getInstance()
    {
        return ScalableProcessor.instance;
    }
    

    override void process(GDGameLayer gameLayer, IndexedAnimation initIndexedAnimationInterface)
    {
        GDObject gdObject = gameLayer.gdObject;
        initIndexedAnimationInterface.setScale(gdObject.scaleX, gdObject.scaleY);
    }
}

