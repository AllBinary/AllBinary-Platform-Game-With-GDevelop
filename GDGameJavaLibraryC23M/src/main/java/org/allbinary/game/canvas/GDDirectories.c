// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDDirectories.h"
#include "org/allbinary/logic/io/file/FileSystem.h"


const char* GDDirectories_OK = "ok";
const char* GDDirectories_ERROR = "error";
static GDDirectories* GDDirectories_service;
JAVA_REFS_OF(GDDirectories, nullptr, -1);







static void GDDirectories_staticInitBody(void) {
    J_S(J_SET(GDDirectories_service, J_X(GDDirectories_new())));
}

void GDDirectories_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDDirectories", GDDirectories_staticInitBody);
}

void GDDirectories_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDDirectories", nullptr);
    java_register_class_name("GDDirectories", "org.allbinary.game.canvas.GDDirectories");
    java_register_method("GDDirectories", "<new>", (void*) GDDirectories_new);
    java_register_method("GDDirectories", "desktopPath", (void*) GDDirectories_desktopPath);
    java_register_method("GDDirectories", "desktopPath()", (void*) GDDirectories_desktopPath);
    java_register_method("GDDirectories", "desktopPath@1", (void*) GDDirectories_desktopPath);
    java_register_method("GDDirectories", "documentsPath", (void*) GDDirectories_documentsPath);
    java_register_method("GDDirectories", "documentsPath()", (void*) GDDirectories_documentsPath);
    java_register_method("GDDirectories", "documentsPath@1", (void*) GDDirectories_documentsPath);
    java_register_method("GDDirectories", "makeDirectory", (void*) GDDirectories_makeDirectory);
    java_register_method("GDDirectories", "makeDirectory(String|)", (void*) GDDirectories_makeDirectory);
    java_register_method("GDDirectories", "makeDirectory@2", (void*) GDDirectories_makeDirectory);
    registered = true;
}

void GDDirectories_init(GDDirectories* this) {
    GDDirectories_register();
    GDDirectories_staticInit();
}

GDDirectories* GDDirectories_new(void) {
    GDDirectories* this = JAVA_NEW(GDDirectories);
    GDDirectories_init(this);
    return this;
}


void GDDirectories_install(GDDirectories* service) {
    GDDirectories_staticInit();
        J_S(J_SET(GDDirectories_service, service));
}


GDDirectories* GDDirectories_getInstance(void) {
    GDDirectories_staticInit();
        return J_X(J_LS(GDDirectories_staticInit(), GDDirectories_service));
}


const char* GDDirectories_desktopPath(GDDirectories* this) {
        return J_X(J_X(FileSystem_DesktopPath()));
}


const char* GDDirectories_documentsPath(GDDirectories* this) {
        return "";
}


bool GDDirectories_makeDirectory(GDDirectories* this, const char* path) {
        return false;
}

