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
package allbinary
// jpackage org.allbinary.media.audio.music
// jimport org.allbinary.media.audio.music.MusicManager
// jimport org.allbinary.media.audio.music.MusicService
// jimport org.allbinary.util.BasicArrayList

// jclass MusicManagerFactory extends Object
MusicManagerFactory__sinit: i64 = 0;
MusicManagerFactory__clinit :: proc() -> i64 {
    if MusicManagerFactory__sinit != 0 { return 0; }
    MusicManagerFactory__sinit = 1;
    Object__clinit();
    return 0;
}
MusicManagerFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
MusicManagerFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return MusicManagerFactory__initFields(this);
}
MusicManagerFactory__new_0 :: proc() -> i64 {
    MusicManagerFactory__clinit();
    this := jnew(jcid_MusicManagerFactory, jsize_MusicManagerFactory);
    MusicManagerFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
MusicManagerFactory__s_createMusicManager_1 :: proc(p_list: i64) -> i64 {
    MusicManagerFactory__clinit();
    l_list: i64 = p_list;
        { return MusicManager__new_2(jr_classRef(jcid_MusicService), l_list); }
    return 0;
}

