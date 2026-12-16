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

class BaseOffsetBehavior : JObjectBase
{

    BaseOffsetBehavior@ jinit_BaseOffsetBehavior()
    {
        return this;
    }
    

    int PointX(int value)
    {
        return 0;
    }
    

    int PointY(int value)
    {
        return 0;
    }
}

namespace BaseOffsetBehavior
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = BaseOffsetBehavior().jinit_BaseOffsetBehavior();
    }

    BaseOffsetBehavior@ jcell_instance;
    BaseOffsetBehavior@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(BaseOffsetBehavior@ value) property { jclinit(); @jcell_instance = value; }
    

    BaseOffsetBehavior@ getInstance()
    {
        return BaseOffsetBehavior::instance;
    }
}

