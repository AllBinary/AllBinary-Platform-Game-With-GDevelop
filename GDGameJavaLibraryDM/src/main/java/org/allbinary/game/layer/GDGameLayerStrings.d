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
module org_allbinary_game_layer_GDGameLayerStrings;

import jall;

class GDGameLayerStrings : JObjectBase
{
    string ADD_FORCE_AL = "AddForceUsingPolarCoordinates";
    string LENGTH = "length: ";
    string MULTIPLE_TIMES = "Attempting to add to cache more than 1 time: ";
    private static __gshared GDGameLayerStrings jcell_instance;
    private static ref GDGameLayerStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDGameLayerStrings();
}
    

    static GDGameLayerStrings getInstance()
    {
        return GDGameLayerStrings.instance;
    }
}

