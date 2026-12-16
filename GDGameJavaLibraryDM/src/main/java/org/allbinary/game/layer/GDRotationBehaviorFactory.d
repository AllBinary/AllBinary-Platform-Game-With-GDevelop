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
module org_allbinary_game_layer_GDRotationBehaviorFactory;

import jall;
static import org_allbinary_game_layer_GDAnimationBehaviorBaseFactory;
static import org_allbinary_game_layer_GDRotationBehavior;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;

class GDRotationBehaviorFactory : org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory
{
    alias GDAnimationBehaviorBaseFactory = org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory;
    alias GDRotationBehavior = org_allbinary_game_layer_GDRotationBehavior.GDRotationBehavior;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    private static __gshared GDRotationBehaviorFactory jcell_instance;
    private static ref GDRotationBehaviorFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDRotationBehaviorFactory();
}
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory, "create") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory, "create").length > 0) alias create = org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory.create;
    

    static GDAnimationBehaviorBaseFactory getInstance()
    {
        return GDRotationBehaviorFactory.instance;
    }
    

    override GDAnimationBehaviorBase create()
    {
        return new GDRotationBehavior();
    }
}

