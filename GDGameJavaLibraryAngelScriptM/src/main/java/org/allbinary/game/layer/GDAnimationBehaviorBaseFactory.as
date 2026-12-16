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

class GDAnimationBehaviorBaseFactory : JObjectBase
{

    GDAnimationBehaviorBaseFactory@ jinit_GDAnimationBehaviorBaseFactory()
    {
        return this;
    }
    

    GDAnimationBehaviorBase@ create()
    {
        return GDAnimationBehaviorBase::getInstance();
    }
}

namespace GDAnimationBehaviorBaseFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDAnimationBehaviorBaseFactory().jinit_GDAnimationBehaviorBaseFactory();
    }

    GDAnimationBehaviorBaseFactory@ jcell_instance;
    GDAnimationBehaviorBaseFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDAnimationBehaviorBaseFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDAnimationBehaviorBaseFactory@ getInstance()
    {
        return GDAnimationBehaviorBaseFactory::instance;
    }
}

