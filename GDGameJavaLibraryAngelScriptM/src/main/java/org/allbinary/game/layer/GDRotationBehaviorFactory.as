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

class GDRotationBehaviorFactory : GDAnimationBehaviorBaseFactory
{

    GDRotationBehaviorFactory@ jinit_GDRotationBehaviorFactory()
    {
        this.jinit_GDAnimationBehaviorBaseFactory();
        return this;
    }
    

    GDAnimationBehaviorBase@ create()
    {
        return GDRotationBehavior().jinit_GDRotationBehavior();
    }
}

namespace GDRotationBehaviorFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDRotationBehaviorFactory().jinit_GDRotationBehaviorFactory();
    }

    GDRotationBehaviorFactory@ jcell_instance;
    GDRotationBehaviorFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDRotationBehaviorFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDAnimationBehaviorBaseFactory@ getInstance()
    {
        return GDRotationBehaviorFactory::instance;
    }
}

