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
// package org.allbinary.media.audio.music

class MusicManagerFactory : JObjectBase
{

    MusicManagerFactory@ jinit_MusicManagerFactory()
    {
        return this;
    }
}

namespace MusicManagerFactory
{
    

    MusicManager@ createMusicManager(BasicArrayList@ list)
    {
        return MusicManager().jinit_MusicManager("org.allbinary.media.audio.music.MusicService", list);
    }
}

