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
// package org.allbinary.game.layer.special

class TempGameLayerUtil : JObjectBase
{
    CollidableCompositeLayer@[]@ gameLayerArray;

    // Java field initializers run after the super constructor
    void jfields_TempGameLayerUtil()
    {
    @this.gameLayerArray = array<CollidableCompositeLayer@>(5);
    }

    TempGameLayerUtil@ jinit_TempGameLayerUtil()
    {
        this.jfields_TempGameLayerUtil();
        return this;
    }
    

    void clear()
    {
        for (int index = 0; index < 5; index++) {
            @this.gameLayerArray[index] = null;
        }
    }
    

    void clear2()
    {
        this.clear();
    }
}

namespace TempGameLayerUtil
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = TempGameLayerUtil().jinit_TempGameLayerUtil();
    }

    TempGameLayerUtil@ jcell_instance;
    TempGameLayerUtil@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(TempGameLayerUtil@ value) property { jclinit(); @jcell_instance = value; }
    

    TempGameLayerUtil@ getInstance()
    {
        return TempGameLayerUtil::instance;
    }
}

