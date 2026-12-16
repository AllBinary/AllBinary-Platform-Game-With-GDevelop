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
// package org.allbinary.game.layout

class GDInitialVariables : JObjectBase
{

    GDInitialVariables@ jinit_GDInitialVariables()
    {
        return this;
    }
    

    void reset()
    {
    }
}

namespace GDInitialVariables
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDInitialVariables().jinit_GDInitialVariables();
    }

    GDInitialVariables@ jcell_instance;
    GDInitialVariables@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDInitialVariables@ value) property { jclinit(); @jcell_instance = value; }
    

    GDInitialVariables@ getInstance()
    {
        return GDInitialVariables::instance;
    }
}

