// Generated Code Do Not Modify
#include "org/allbinary/media/audio/music/MusicManagerFactory.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/media/audio/music/MusicManager.h")
#include "org/allbinary/media/audio/music/MusicManager.h"
#endif
#if __has_include("org/allbinary/media/audio/music/MusicService.h")
#include "org/allbinary/media/audio/music/MusicService.h"
#endif




void MusicManagerFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void MusicManagerFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("MusicManagerFactory", nullptr);
    java_register_method("MusicManagerFactory", "<new>", (void*) MusicManagerFactory_new);
}

void MusicManagerFactory_init(MusicManagerFactory* this) {
    MusicManagerFactory_register();
    MusicManagerFactory_staticInit();
}

MusicManagerFactory* MusicManagerFactory_new(void) {
    MusicManagerFactory* this = java_object_alloc(sizeof(MusicManagerFactory), "MusicManagerFactory");
    MusicManagerFactory_init(this);
    return this;
}


MusicManager* MusicManagerFactory_createMusicManager(BasicArrayList* list) {
    MusicManagerFactory_staticInit();
        return MusicManager_new("MusicService", list);
}

