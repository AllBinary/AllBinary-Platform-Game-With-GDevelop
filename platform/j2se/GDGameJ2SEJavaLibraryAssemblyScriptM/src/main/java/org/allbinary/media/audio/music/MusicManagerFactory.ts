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
// import org.allbinary.media.audio.music.MusicManager
// import org.allbinary.media.audio.music.MusicService
// import org.allbinary.util.BasicArrayList

@global export class MusicManagerFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.media.audio.music.MusicManagerFactory";
    }

    jinit_MusicManagerFactory_0(): MusicManagerFactory {
        super.jinit_JObject_0();
        return this;
    }
    

    static createMusicManager(list: BasicArrayList | null): MusicManager | null {
        if (JThrowable.pending !== null) return null;
        return new MusicManager().jinit_MusicManager_2(JClass.ofName("MusicService"), list);
    }
}

