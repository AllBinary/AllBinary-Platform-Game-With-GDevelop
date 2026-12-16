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

class ScalableBaseProcessor : JObjectBase
{

    ScalableBaseProcessor@ jinit_ScalableBaseProcessor()
    {
        return this;
    }
    

    void process(GDGameLayer@ gameLayer, IndexedAnimation@ initIndexedAnimationInterface)
    {
    }
}

namespace ScalableBaseProcessor
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ScalableBaseProcessor().jinit_ScalableBaseProcessor();
    }

    ScalableBaseProcessor@ jcell_instance;
    ScalableBaseProcessor@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ScalableBaseProcessor@ value) property { jclinit(); @jcell_instance = value; }
    

    ScalableBaseProcessor@ getInstance()
    {
        return ScalableBaseProcessor::instance;
    }
}

