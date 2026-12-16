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
// package org.allbinary.game.layer.form

class GDSliderAnimationBehaviorFactory : GDAnimationBehaviorBaseFactory
{

    GDSliderAnimationBehaviorFactory@ jinit_GDSliderAnimationBehaviorFactory()
    {
        this.jinit_GDAnimationBehaviorBaseFactory();
        return this;
    }
    

    GDAnimationBehaviorBase@ create()
    {
        return GDSliderAnimationBehavior().jinit_GDSliderAnimationBehavior();
    }
}

namespace GDSliderAnimationBehaviorFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDSliderAnimationBehaviorFactory().jinit_GDSliderAnimationBehaviorFactory();
    }

    GDSliderAnimationBehaviorFactory@ jcell_instance;
    GDSliderAnimationBehaviorFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDSliderAnimationBehaviorFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDSliderAnimationBehaviorFactory@ getInstance()
    {
        return GDSliderAnimationBehaviorFactory::instance;
    }
}

