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

class GDTextInputAnimationBehaviorFactory : GDAnimationBehaviorBaseFactory
{

    GDTextInputAnimationBehaviorFactory@ jinit_GDTextInputAnimationBehaviorFactory()
    {
        this.jinit_GDAnimationBehaviorBaseFactory();
        return this;
    }
    

    GDAnimationBehaviorBase@ create()
    {
        return GDTextInputAnimationBehavior().jinit_GDTextInputAnimationBehavior();
    }
}

namespace GDTextInputAnimationBehaviorFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDTextInputAnimationBehaviorFactory().jinit_GDTextInputAnimationBehaviorFactory();
    }

    GDTextInputAnimationBehaviorFactory@ jcell_instance;
    GDTextInputAnimationBehaviorFactory@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDTextInputAnimationBehaviorFactory@ value) property { jclinit(); @jcell_instance = value; }
    

    GDTextInputAnimationBehaviorFactory@ getInstance()
    {
        return GDTextInputAnimationBehaviorFactory::instance;
    }
}

