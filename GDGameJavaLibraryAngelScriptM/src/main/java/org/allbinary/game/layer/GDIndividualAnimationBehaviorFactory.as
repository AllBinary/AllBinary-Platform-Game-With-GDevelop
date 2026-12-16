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

class GDIndividualAnimationBehaviorFactory : GDAnimationBehaviorBaseFactory
{

    GDIndividualAnimationBehaviorFactory@ jinit_GDIndividualAnimationBehaviorFactory()
    {
        this.jinit_GDAnimationBehaviorBaseFactory();
        return this;
    }
    

    GDAnimationBehaviorBase@ create()
    {
        return GDIndividualAnimationBehavior().jinit_GDIndividualAnimationBehavior();
    }
}

namespace GDIndividualAnimationBehaviorFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDIndividualAnimationBehaviorFactory().jinit_GDIndividualAnimationBehaviorFactory();
    }

    GDIndividualAnimationBehaviorFactory@ jcell_instance;
    GDIndividualAnimationBehaviorFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDIndividualAnimationBehaviorFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDAnimationBehaviorBaseFactory@ getInstance()
    {
        return GDIndividualAnimationBehaviorFactory::instance;
    }
}

