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
module org_allbinary_game_layer_ScalableBaseProcessor;

import jall;
static import org_allbinary_animation_IndexedAnimation;
static import org_allbinary_game_layer_GDGameLayer;

class ScalableBaseProcessor : JObjectBase
{
    alias IndexedAnimation = org_allbinary_animation_IndexedAnimation.IndexedAnimation;
    alias GDGameLayer = org_allbinary_game_layer_GDGameLayer.GDGameLayer;
    private static __gshared ScalableBaseProcessor jcell_instance;
    private static ref ScalableBaseProcessor instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new ScalableBaseProcessor();
}
    

    static ScalableBaseProcessor getInstance()
    {
        return ScalableBaseProcessor.instance;
    }
    

    void process(GDGameLayer gameLayer, IndexedAnimation initIndexedAnimationInterface)
    {
    }
}

