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
module org_allbinary_game_layer_special_TempGameLayerUtil;

import jall;
static import org_allbinary_game_layer_CollidableCompositeLayer;

class TempGameLayerUtil : JObjectBase
{
    alias CollidableCompositeLayer = org_allbinary_game_layer_CollidableCompositeLayer.CollidableCompositeLayer;
    CollidableCompositeLayer[] gameLayerArray;
    private static __gshared TempGameLayerUtil jcell_instance;
    private static ref TempGameLayerUtil instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new TempGameLayerUtil();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_TempGameLayerUtil()
{
    this.gameLayerArray = new CollidableCompositeLayer[](5);
}

this()
{
    this.jfields_TempGameLayerUtil();
}
    

    static TempGameLayerUtil getInstance()
    {
        return TempGameLayerUtil.instance;
    }
    

    void clear()
    {
        for (int index = 0; index < 5; index++) {
            this.gameLayerArray[index] = null;
        }
    }
    

    void clear2()
    {
        this.clear();
    }
}

