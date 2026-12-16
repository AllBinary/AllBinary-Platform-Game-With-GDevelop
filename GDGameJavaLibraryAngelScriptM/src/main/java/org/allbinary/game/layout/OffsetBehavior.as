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
// package org.allbinary.game.layout

class OffsetBehavior : BaseOffsetBehavior
{

    OffsetBehavior@ jinit_OffsetBehavior()
    {
        this.jinit_BaseOffsetBehavior();
        return this;
    }
    

    int PointX(int value)
    {
        return value;
    }
    

    int PointY(int value)
    {
        return value;
    }
}

namespace OffsetBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = OffsetBehavior().jinit_OffsetBehavior();
    }

    OffsetBehavior@ jcell_instance;
    OffsetBehavior@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(OffsetBehavior@ value) property { jclinit(); @jcell_instance = value; }
    

    OffsetBehavior@ getInstance()
    {
        return OffsetBehavior::instance;
    }
}

