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
module org_allbinary_media_audio_GDGameSoundsFactory;

import jall;
static import org_allbinary_media_audio_SoundsFactoryInterface;
static import org_allbinary_media_audio_GDGameSounds;

class GDGameSoundsFactory : JObjectBase
{
    alias SoundsFactoryInterface = org_allbinary_media_audio_SoundsFactoryInterface.SoundsFactoryInterface;
    alias GDGameSounds = org_allbinary_media_audio_GDGameSounds.GDGameSounds;
    private static __gshared SoundsFactoryInterface jcell_STATIC;
    private static ref SoundsFactoryInterface STATIC() { jclinit(); return jcell_STATIC; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_STATIC = new GDGameSounds();
}
    

    static SoundsFactoryInterface getInstance()
    {
        return GDGameSoundsFactory.STATIC;
    }
}

