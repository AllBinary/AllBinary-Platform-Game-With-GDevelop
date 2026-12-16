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
module org_allbinary_media_audio_music_MusicManagerFactory;

import jall;
static import org_allbinary_media_audio_music_MusicManager;
static import org_allbinary_media_audio_music_MusicService;
static import org_allbinary_util_BasicArrayList;

class MusicManagerFactory : JObjectBase
{
    alias MusicManager = org_allbinary_media_audio_music_MusicManager.MusicManager;
    alias MusicService = org_allbinary_media_audio_music_MusicService.MusicService;
    alias BasicArrayList = org_allbinary_util_BasicArrayList.BasicArrayList;
    

    static MusicManager createMusicManager(BasicArrayList list)
    {
        return new MusicManager("org.allbinary.media.audio.music.MusicService", list);
    }
}

