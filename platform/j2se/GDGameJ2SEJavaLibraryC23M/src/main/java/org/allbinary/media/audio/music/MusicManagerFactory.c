// Generated Code Do Not Modify
#include "org/allbinary/media/audio/music/MusicManagerFactory.h"
#include "org/allbinary/media/audio/music/MusicManager.h"
#include "org/allbinary/media/audio/music/MusicService.h"
#include "org/allbinary/util/BasicArrayList.h"


JAVA_REFS_OF(MusicManagerFactory, nullptr, -1);



static void MusicManagerFactory_staticInitBody(void) {
}

void MusicManagerFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.media.audio.music.MusicManagerFactory", MusicManagerFactory_staticInitBody);
}

void MusicManagerFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("MusicManagerFactory", nullptr);
    java_register_class_name("MusicManagerFactory", "org.allbinary.media.audio.music.MusicManagerFactory");
    java_register_method("MusicManagerFactory", "<new>", (void*) MusicManagerFactory_new);
    registered = true;
}

void MusicManagerFactory_init(MusicManagerFactory* this) {
    MusicManagerFactory_register();
    MusicManagerFactory_staticInit();
}

MusicManagerFactory* MusicManagerFactory_new(void) {
    MusicManagerFactory* this = JAVA_NEW(MusicManagerFactory);
    MusicManagerFactory_init(this);
    return this;
}


MusicManager* MusicManagerFactory_createMusicManager(BasicArrayList* list) {
    MusicManagerFactory_staticInit();
        return J_X(J_X(MusicManager_new("MusicService", list)));
}

