// Generated Code Do Not Modify
#include "org/allbinary/media/audio/music/MusicService.h"
#if __has_include("org/allbinary/media/audio/music/BaseMusicService.h")
#include "org/allbinary/media/audio/music/BaseMusicService.h"
#endif



void MusicService_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void MusicService_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("MusicService", "BaseMusicService");
    java_register_method("MusicService", "<new>", (void*) MusicService_new);
}

void MusicService_init(MusicService* this) {
    MusicService_register();
    MusicService_staticInit();
    BaseMusicService_init(&this->base);
}

MusicService* MusicService_new(void) {
    MusicService* this = java_object_alloc(sizeof(MusicService), "MusicService");
    MusicService_init(this);
    return this;
}

