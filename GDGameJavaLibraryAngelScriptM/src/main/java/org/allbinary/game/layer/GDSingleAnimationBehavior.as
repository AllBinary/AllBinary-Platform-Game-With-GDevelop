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
// package org.allbinary.game.layer

class GDSingleAnimationBehavior : GDAnimationBehaviorBase
{
    int64 elapsedTime_GDSingleAnimationBehavior;

    // Java field initializers run after the super constructor
    void jfields_GDSingleAnimationBehavior()
    {
    this.elapsedTime_GDSingleAnimationBehavior = 0;
    }

    GDSingleAnimationBehavior@ jinit_GDSingleAnimationBehavior()
    {
        this.jinit_GDAnimationBehaviorBase();
        this.jfields_GDSingleAnimationBehavior();
        return this;
    }
    

    void animate(GDObject@ gdObject, IndexedAnimation@[]@ initIndexedAnimationInterfaceArray, int64 timeDelta)
    {
        try {
            this.elapsedTime_GDSingleAnimationBehavior += timeDelta;
            if (this.elapsedTime_GDSingleAnimationBehavior > 200) {
                this.elapsedTime_GDSingleAnimationBehavior = this.elapsedTime_GDSingleAnimationBehavior - 200;
                initIndexedAnimationInterfaceArray[gdObject.animation].nextFrame();
            }
        } catch {
            Throwable@ jex0 = jcatch();
            if (cast<Exception>(jex0) !is null) {
                Exception@ e = cast<Exception>(jex0);
            CommonStrings@ commonStrings = CommonStrings::getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "animate", e);
            }
            else { jthrow(jex0); }
        }
    }
}

namespace GDSingleAnimationBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDSingleAnimationBehavior().jinit_GDSingleAnimationBehavior();
    }

    GDSingleAnimationBehavior@ jcell_instance;
    GDSingleAnimationBehavior@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDSingleAnimationBehavior@ value) property { jclinit(); @jcell_instance = value; }
    

    GDSingleAnimationBehavior@ getInstance()
    {
        return GDSingleAnimationBehavior::instance;
    }
}

