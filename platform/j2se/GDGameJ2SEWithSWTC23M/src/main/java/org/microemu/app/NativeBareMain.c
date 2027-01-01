// Generated Code Do Not Modify
#include "org/microemu/app/NativeBareMain.h"
#if __has_include("org/microemu/app/BareMain.h")
#include "org/microemu/app/BareMain.h"
#endif


JAVA_REFS_OF(NativeBareMain, nullptr, -1);



static void NativeBareMain_staticInitBody(void) {
}

void NativeBareMain_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.microemu.app.NativeBareMain", NativeBareMain_staticInitBody);
}

void NativeBareMain_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("NativeBareMain", nullptr);
    java_register_class_name("NativeBareMain", "org.microemu.app.NativeBareMain");
    java_register_method("NativeBareMain", "<new>", (void*) NativeBareMain_new);
    registered = true;
}

void NativeBareMain_init(NativeBareMain* this) {
    NativeBareMain_register();
    NativeBareMain_staticInit();
}

NativeBareMain* NativeBareMain_new(void) {
    NativeBareMain* this = JAVA_NEW(NativeBareMain);
    NativeBareMain_init(this);
    return this;
}


void NativeBareMain_main(const char** args) {
    NativeBareMain_staticInit();
        J_S(BareMain_main2(args, "GDGameMIDlet", "/gd_icon.ico", 1280, 720, false, false));
}

