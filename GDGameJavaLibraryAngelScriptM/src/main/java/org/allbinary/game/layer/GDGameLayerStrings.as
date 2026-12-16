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
// package org.allbinary.game.layer

class GDGameLayerStrings : JObjectBase
{
    string ADD_FORCE_AL;
    string LENGTH;
    string MULTIPLE_TIMES;

    // Java field initializers run after the super constructor
    void jfields_GDGameLayerStrings()
    {
    this.ADD_FORCE_AL = "AddForceUsingPolarCoordinates";
    this.LENGTH = "length: ";
    this.MULTIPLE_TIMES = "Attempting to add to cache more than 1 time: ";
    }

    GDGameLayerStrings@ jinit_GDGameLayerStrings()
    {
        this.jfields_GDGameLayerStrings();
        return this;
    }
}

namespace GDGameLayerStrings
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = GDGameLayerStrings().jinit_GDGameLayerStrings();
    }

    GDGameLayerStrings@ jcell_instance;
    GDGameLayerStrings@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(GDGameLayerStrings@ value) property { jclinit(); @jcell_instance = value; }
    

    GDGameLayerStrings@ getInstance()
    {
        return GDGameLayerStrings::instance;
    }
}

