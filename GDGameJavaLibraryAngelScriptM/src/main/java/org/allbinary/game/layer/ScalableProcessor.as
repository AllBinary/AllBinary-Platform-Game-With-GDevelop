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

class ScalableProcessor : ScalableBaseProcessor
{

    ScalableProcessor@ jinit_ScalableProcessor()
    {
        this.jinit_ScalableBaseProcessor();
        return this;
    }
    

    void process(GDGameLayer@ gameLayer, IndexedAnimation@ initIndexedAnimationInterface)
    {
        GDObject@ gdObject = gameLayer.gdObject;
        initIndexedAnimationInterface.setScale(gdObject.scaleX, gdObject.scaleY);
    }
}

namespace ScalableProcessor
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = ScalableProcessor().jinit_ScalableProcessor();
    }

    ScalableProcessor@ jcell_instance;
    ScalableProcessor@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(ScalableProcessor@ value) property { jclinit(); @jcell_instance = value; }
    

    ScalableProcessor@ getInstance()
    {
        return ScalableProcessor::instance;
    }
}

