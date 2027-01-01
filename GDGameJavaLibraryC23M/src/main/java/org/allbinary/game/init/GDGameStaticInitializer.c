// Generated Code Do Not Modify
#include "org/allbinary/game/init/GDGameStaticInitializer.h"
#include "org/allbinary/game/resource/ResourceInitialization.h"
#if __has_include("org/allbinary/game/init/CommonGameInitialization.h")
#include "org/allbinary/game/init/CommonGameInitialization.h"
#endif


JAVA_REFS_OF(GDGameStaticInitializer, &CommonGameInitialization_refs, -1);




static void GDGameStaticInitializer_staticInitBody(void) {
    CommonGameInitialization_staticInit();
}

void GDGameStaticInitializer_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.init.GDGameStaticInitializer", GDGameStaticInitializer_staticInitBody);
}

void GDGameStaticInitializer_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameStaticInitializer", "CommonGameInitialization");
    java_register_class_name("GDGameStaticInitializer", "org.allbinary.game.init.GDGameStaticInitializer");
    java_register_method("GDGameStaticInitializer", "initGame", (void*) GDGameStaticInitializer_initGame);
    java_register_method("GDGameStaticInitializer", "initGame()", (void*) GDGameStaticInitializer_initGame);
    java_register_method("GDGameStaticInitializer", "initGame@1", (void*) GDGameStaticInitializer_initGame);
    registered = true;
}


void GDGameStaticInitializer_init(GDGameStaticInitializer* this, ResourceInitialization** resourceInitializationArray, int32_t portion) {
    GDGameStaticInitializer_register();
    GDGameStaticInitializer_staticInit();
        J_S(CommonGameInitialization_init(&this->base, resourceInitializationArray, portion));
}

GDGameStaticInitializer* GDGameStaticInitializer_new(ResourceInitialization** resourceInitializationArray, int32_t portion) {
    GDGameStaticInitializer* this = JAVA_NEW(GDGameStaticInitializer);
    GDGameStaticInitializer_init(this, resourceInitializationArray, portion);
    return this;
}


// throws Exception
void GDGameStaticInitializer_initGame(GDGameStaticInitializer* this) {
}

