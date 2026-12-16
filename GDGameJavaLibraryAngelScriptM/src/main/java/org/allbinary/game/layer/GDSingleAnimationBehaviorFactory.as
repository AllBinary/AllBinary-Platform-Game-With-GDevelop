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
// package org.allbinary.game.layer

class GDSingleAnimationBehaviorFactory : GDAnimationBehaviorBaseFactory
{

    GDSingleAnimationBehaviorFactory@ jinit_GDSingleAnimationBehaviorFactory()
    {
        this.jinit_GDAnimationBehaviorBaseFactory();
        return this;
    }
    

    GDAnimationBehaviorBase@ create()
    {
        return GDSingleAnimationBehavior().jinit_GDSingleAnimationBehavior();
    }
}

namespace GDSingleAnimationBehaviorFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDSingleAnimationBehaviorFactory().jinit_GDSingleAnimationBehaviorFactory();
    }

    GDSingleAnimationBehaviorFactory@ jcell_instance;
    GDSingleAnimationBehaviorFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDSingleAnimationBehaviorFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDAnimationBehaviorBaseFactory@ getInstance()
    {
        return GDSingleAnimationBehaviorFactory::instance;
    }
}

