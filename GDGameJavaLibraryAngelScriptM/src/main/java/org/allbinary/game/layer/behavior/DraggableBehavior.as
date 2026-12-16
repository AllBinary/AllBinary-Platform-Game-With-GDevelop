/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.game.layer.behavior

class DraggableBehavior : GDBehavior
{
    

    DraggableBehavior@ jinit_DraggableBehavior()
    {
        this.jinit_GDBehavior();
        return this;
    }
    

    bool process(BasicArrayList@ gameLayerList, int index, Graphics@ graphics)
    {
        return false;
    }
}

namespace DraggableBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = DraggableBehavior().jinit_DraggableBehavior();
    }

    DraggableBehavior@ jcell_instance;
    DraggableBehavior@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(DraggableBehavior@ value) property { jclinit(); @jcell_instance = value; }
    

    DraggableBehavior@ getInstance()
    {
        return DraggableBehavior::instance;
    }
}

