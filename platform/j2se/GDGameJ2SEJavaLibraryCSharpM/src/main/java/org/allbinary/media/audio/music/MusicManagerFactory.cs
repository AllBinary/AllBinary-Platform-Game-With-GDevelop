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

using System;
using System.Linq;
using MusicManager = org.allbinary.media.audio.music.MusicManager;
using MusicService = org.allbinary.media.audio.music.MusicService;
using BasicArrayList = org.allbinary.util.BasicArrayList;

namespace org.allbinary.media.audio.music;

public class MusicManagerFactory
{
    public static MusicManager createMusicManager(BasicArrayList list)
    {
        return new MusicManager(typeof(MusicService), list);
    }

}

