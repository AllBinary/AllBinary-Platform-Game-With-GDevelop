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

using System;
using System.Linq;
using SoundsFactoryInterface = org.allbinary.media.audio.SoundsFactoryInterface;

namespace org.allbinary.media.audio;

public class GDGameSoundsFactory
{
    private static SoundsFactoryInterface STATIC = new GDGameSounds();
    public static SoundsFactoryInterface getInstance()
    {
        return GDGameSoundsFactory.STATIC;
    }

}

