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
module org_allbinary_game_layout_GDStrings;

import jall;

class GDStrings : JObjectBase
{
    string CANVAS_NEW = "Canvas is to new to process this action: ";
    string SCENE_NEW = "Scene is to new to process this action: ";
    string LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: ";
    private static __gshared GDStrings jcell_instance;
    private static ref GDStrings instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new GDStrings();
}
    

    static GDStrings getInstance()
    {
        return GDStrings.instance;
    }
}

