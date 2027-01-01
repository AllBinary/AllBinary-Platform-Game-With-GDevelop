// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.media.audio.music

// jclass MusicService extends BaseMusicService
MusicService__sinit: i64 = 0;
MusicService__clinit :: proc() -> i64 {
    if MusicService__sinit != 0 { return jr_classInitAgain(MusicService__sinit, "org.allbinary.media.audio.music.MusicService"); }
    MusicService__sinit = 1;
    BaseMusicService__clinit();
    if jexc != 0 { MusicService__sinit = 2; }
    return 0;
}
MusicService__initFields :: proc(this: i64) -> i64 {
    return 0;
}
MusicService__init_0 :: proc(this: i64) -> i64 {
    BaseMusicService__init_0(this);
    if jexc != 0 { return 0; }
    return MusicService__initFields(this);
}
MusicService__new_0 :: proc() -> i64 {
    if MusicService__sinit != 1 { MusicService__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_MusicService, jsize_MusicService);
    MusicService__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

