// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDSourceFile.h"



void GDSourceFile_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDSourceFile_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDSourceFile", nullptr);
    java_register_method("GDSourceFile", "<new>", (void*) GDSourceFile_new);
}

void GDSourceFile_init(GDSourceFile* this) {
    GDSourceFile_register();
    GDSourceFile_staticInit();
}

GDSourceFile* GDSourceFile_new(void) {
    GDSourceFile* this = java_object_alloc(sizeof(GDSourceFile), "GDSourceFile");
    GDSourceFile_init(this);
    return this;
}

