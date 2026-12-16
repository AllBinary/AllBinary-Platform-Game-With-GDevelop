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
// package org.allbinary.media.audio

class GDGameSoundsFactory : JObjectBase
{

    GDGameSoundsFactory@ jinit_GDGameSoundsFactory()
    {
        return this;
    }
}

namespace GDGameSoundsFactory
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_STATIC = GDGameSounds().jinit_GDGameSounds();
    }

    SoundsFactoryInterface@ jcell_STATIC;
    SoundsFactoryInterface@ get_STATIC() property { jclinit(); return jcell_STATIC; }
    void set_STATIC(SoundsFactoryInterface@ value) property { jclinit(); @jcell_STATIC = value; }
    

    SoundsFactoryInterface@ getInstance()
    {
        return GDGameSoundsFactory::STATIC;
    }
}

