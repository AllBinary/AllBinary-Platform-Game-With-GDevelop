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
module org_allbinary_game_layer_GDAnimationBehaviorBaseFactory;

import jall;
static import org_allbinary_game_layer_GDAnimationBehaviorBase;

class GDAnimationBehaviorBaseFactory : JObjectBase
{
    alias GDAnimationBehaviorBase = org_allbinary_game_layer_GDAnimationBehaviorBase.GDAnimationBehaviorBase;
    private static __gshared GDAnimationBehaviorBaseFactory jcell_instance;
    private static ref GDAnimationBehaviorBaseFactory instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDAnimationBehaviorBaseFactory();
}
    

    static GDAnimationBehaviorBaseFactory getInstance()
    {
        return GDAnimationBehaviorBaseFactory.instance;
    }
    

    GDAnimationBehaviorBase create()
    {
        return GDAnimationBehaviorBase.getInstance();
    }
}

