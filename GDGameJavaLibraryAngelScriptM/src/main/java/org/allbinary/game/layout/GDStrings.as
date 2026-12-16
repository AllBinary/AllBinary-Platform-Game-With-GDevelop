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

class GDStrings : JObjectBase
{
    string CANVAS_NEW;
    string SCENE_NEW;
    string LONG_RUNNING_WHILE_LOOP;

    // Java field initializers run after the super constructor
    void jfields_GDStrings()
    {
    this.CANVAS_NEW = "Canvas is to new to process this action: ";
    this.SCENE_NEW = "Scene is to new to process this action: ";
    this.LONG_RUNNING_WHILE_LOOP = " Long Running While Loop: ";
    }

    GDStrings@ jinit_GDStrings()
    {
        this.jfields_GDStrings();
        return this;
    }
}

namespace GDStrings
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDStrings().jinit_GDStrings();
    }

    GDStrings@ jcell_instance;
    GDStrings@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDStrings@ value) property { jclinit(); @jcell_instance = value; }
    

    GDStrings@ getInstance()
    {
        return GDStrings::instance;
    }
}

