// Generated Code Do Not Modify
#include "org/allbinary/media/audio/music/MusicService.h"
#if __has_include("org/allbinary/media/audio/music/BaseMusicService.h")
#include "org/allbinary/media/audio/music/BaseMusicService.h"
#endif


JAVA_REFS_OF(MusicService, &BaseMusicService_refs, -1);


static void MusicService_staticInitBody(void) {
    BaseMusicService_staticInit();
}

void MusicService_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.media.audio.music.MusicService", MusicService_staticInitBody);
}

void MusicService_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("MusicService", "BaseMusicService");
    java_register_class_name("MusicService", "org.allbinary.media.audio.music.MusicService");
    java_register_method("MusicService", "<new>", (void*) MusicService_new);
    registered = true;
}

void MusicService_init(MusicService* this) {
    MusicService_register();
    MusicService_staticInit();
    BaseMusicService_init(&this->base);
}

MusicService* MusicService_new(void) {
    MusicService* this = JAVA_NEW(MusicService);
    MusicService_init(this);
    return this;
}

