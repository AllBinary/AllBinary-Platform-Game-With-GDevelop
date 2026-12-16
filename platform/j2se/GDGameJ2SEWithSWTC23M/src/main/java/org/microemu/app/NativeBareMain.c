// Generated Code Do Not Modify
#include "org/microemu/app/NativeBareMain.h"
#if __has_include("org/microemu/app/BareMain.h")
#include "org/microemu/app/BareMain.h"
#endif




void NativeBareMain_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void NativeBareMain_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("NativeBareMain", nullptr);
    java_register_method("NativeBareMain", "<new>", (void*) NativeBareMain_new);
}

void NativeBareMain_init(NativeBareMain* this) {
    NativeBareMain_register();
    NativeBareMain_staticInit();
}

NativeBareMain* NativeBareMain_new(void) {
    NativeBareMain* this = java_object_alloc(sizeof(NativeBareMain), "NativeBareMain");
    NativeBareMain_init(this);
    return this;
}


void NativeBareMain_main(const char** args) {
    NativeBareMain_staticInit();
        BareMain_main27(args, "GDGameDesktopMIDlet", "/gd_icon.ico", 1280, 720, false, false);
}

