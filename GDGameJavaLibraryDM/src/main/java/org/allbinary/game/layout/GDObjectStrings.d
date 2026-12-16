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
module org_allbinary_game_layout_GDObjectStrings;

import jall;

class GDObjectStrings : JObjectBase
{
    string GDOBJECT = "GDObject";
    string NAME = "name";
    string GD_GAME_LAYER_WAS_NULL = "GDGameLayer was null";
    string CALLING_GDNODE = " calling GDNode: ";
    private static __gshared GDObjectStrings jcell_instance;
    private static ref GDObjectStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDObjectStrings();
}
    

    static GDObjectStrings getInstance()
    {
        return GDObjectStrings.instance;
    }
}

