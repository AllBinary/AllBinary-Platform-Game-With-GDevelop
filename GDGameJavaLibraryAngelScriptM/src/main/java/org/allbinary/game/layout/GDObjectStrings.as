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
// package org.allbinary.game.layout

class GDObjectStrings : JObjectBase
{
    string GDOBJECT;
    string NAME;
    string GD_GAME_LAYER_WAS_NULL;
    string CALLING_GDNODE;

    // Java field initializers run after the super constructor
    void jfields_GDObjectStrings()
    {
    this.GDOBJECT = "GDObject";
    this.NAME = "name";
    this.GD_GAME_LAYER_WAS_NULL = "GDGameLayer was null";
    this.CALLING_GDNODE = " calling GDNode: ";
    }

    GDObjectStrings@ jinit_GDObjectStrings()
    {
        this.jfields_GDObjectStrings();
        return this;
    }
}

namespace GDObjectStrings
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDObjectStrings().jinit_GDObjectStrings();
    }

    GDObjectStrings@ jcell_instance;
    GDObjectStrings@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDObjectStrings@ value) property { jclinit(); @jcell_instance = value; }
    

    GDObjectStrings@ getInstance()
    {
        return GDObjectStrings::instance;
    }
}

