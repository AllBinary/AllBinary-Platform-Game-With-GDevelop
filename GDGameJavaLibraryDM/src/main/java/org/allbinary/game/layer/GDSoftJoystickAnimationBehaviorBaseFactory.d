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
module org_allbinary_game_layer_GDSoftJoystickAnimationBehaviorBaseFactory;

import jall;
static import org_allbinary_game_layer_GDAnimationBehaviorBaseFactory;
static import org_allbinary_game_layer_GDSoftJoystickAnimationBehavior;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;

class GDSoftJoystickAnimationBehaviorBaseFactory : org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory
{
    alias GDAnimationBehaviorBaseFactory = org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory;
    alias GDSoftJoystickAnimationBehavior = org_allbinary_game_layer_GDSoftJoystickAnimationBehavior.GDSoftJoystickAnimationBehavior;
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    private static __gshared GDSoftJoystickAnimationBehaviorBaseFactory jcell_instance;
    private static ref GDSoftJoystickAnimationBehaviorBaseFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDSoftJoystickAnimationBehaviorBaseFactory();
}
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory, "getInstance") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory, "getInstance").length > 0) alias getInstance = org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory.getInstance;
    static if (__traits(hasMember, org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory, "create") && __traits(getOverloads, org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory, "create").length > 0) alias create = org_allbinary_game_layer_GDAnimationBehaviorBaseFactory.GDAnimationBehaviorBaseFactory.create;
    

    static GDAnimationBehaviorBaseFactory getInstance()
    {
        return GDSoftJoystickAnimationBehaviorBaseFactory.instance;
    }
    

    override GDAnimationBehaviorBase create()
    {
        return new GDSoftJoystickAnimationBehavior();
    }
}

