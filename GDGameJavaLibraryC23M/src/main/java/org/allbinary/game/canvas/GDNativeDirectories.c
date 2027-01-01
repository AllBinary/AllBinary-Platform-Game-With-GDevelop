// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDNativeDirectories.h"
#include "org/allbinary/logic/io/file/AbFileSystem.h"
#include "org/allbinary/logic/io/file/FileSystem.h"
#if __has_include("org/allbinary/game/canvas/GDDirectories.h")
#include "org/allbinary/game/canvas/GDDirectories.h"
#endif
#if __has_include("org/allbinary/logic/io/file/AbFileSystem.h")
#include "org/allbinary/logic/io/file/AbFileSystem.h"
#endif
#if __has_include("org/allbinary/logic/io/file/AbFileSystem.h")
#include "org/allbinary/logic/io/file/AbFileSystem.h"
#endif


JAVA_REFS_OF(GDNativeDirectories, &GDDirectories_refs, JAVA_FIELD_OFFSET(GDNativeDirectories, desktop), JAVA_FIELD_OFFSET(GDNativeDirectories, documents), -1);




static File* GDNativeDirectories_existing(File* directory);



static bool GDNativeDirectories_validLeaf(const char* name);


static void GDNativeDirectories_staticInitBody(void) {
    GDDirectories_staticInit();
}

void GDNativeDirectories_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDNativeDirectories", GDNativeDirectories_staticInitBody);
}

void GDNativeDirectories_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDNativeDirectories", "GDDirectories");
    java_register_class_name("GDNativeDirectories", "org.allbinary.game.canvas.GDNativeDirectories");
    java_register_method("GDNativeDirectories", "desktopPath", (void*) GDNativeDirectories_desktopPath);
    java_register_method("GDNativeDirectories", "desktopPath()", (void*) GDNativeDirectories_desktopPath);
    java_register_method("GDNativeDirectories", "desktopPath@1", (void*) GDNativeDirectories_desktopPath);
    java_register_method("GDNativeDirectories", "documentsPath", (void*) GDNativeDirectories_documentsPath);
    java_register_method("GDNativeDirectories", "documentsPath()", (void*) GDNativeDirectories_documentsPath);
    java_register_method("GDNativeDirectories", "documentsPath@1", (void*) GDNativeDirectories_documentsPath);
    java_register_method("GDNativeDirectories", "makeDirectory", (void*) GDNativeDirectories_makeDirectory);
    java_register_method("GDNativeDirectories", "makeDirectory(String|)", (void*) GDNativeDirectories_makeDirectory);
    java_register_method("GDNativeDirectories", "makeDirectory@2", (void*) GDNativeDirectories_makeDirectory);
    registered = true;
}

static void GDNativeDirectories_initFields(GDNativeDirectories* this) {
    
    
}


void GDNativeDirectories_installConfigured(void) {
    GDNativeDirectories_staticInit();
        J_VAR(const char*, root, J_X(System_getProperty("allbinary.gd.directoryRoot", "")));
        if (J_X((root[0] == '\0'))) {
            return;
        }
        { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
            J_S(GDDirectories_install(J_X(GDNativeDirectories_new(J_X(File_new(root))))));
        } else if (java_catches(&jtry1, "IOException") || java_catches(&jtry1, "SecurityException")) { JAVA_CATCH_BEGIN(invalidRoot, jtry1);
            J_S(GDDirectories_install(J_X(GDDirectories_new())));
        } else { java_throw_exception(jtry1.exception); } }
}


void GDNativeDirectories_init(GDNativeDirectories* this, File* root) {
    GDNativeDirectories_register();
    GDNativeDirectories_staticInit();
    GDDirectories_init(&this->base);
    GDNativeDirectories_initFields(this);
        J_VAR(File*, approved, J_X(GDNativeDirectories_existing(root)));
        J_S(J_SET(this->desktop, J_X(GDNativeDirectories_existing(J_X(File_new(approved, "Desktop"))))));
        J_S(J_SET(this->documents, J_X(GDNativeDirectories_existing(J_X(File_new(approved, "Documents"))))));
}

GDNativeDirectories* GDNativeDirectories_new(File* root) {
    GDNativeDirectories* this = JAVA_NEW(GDNativeDirectories);
    GDNativeDirectories_init(this, root);
    return this;
}


// throws IOException
static File* GDNativeDirectories_existing(File* directory) {
    GDNativeDirectories_staticInit();
        if (J_X(J_X(J_X(J_X(!J_X(File_isAbsolute(directory))) || J_X(J_X(File_getParentFile(directory)) == nullptr)) || J_X(!J_X(({ auto jo1 = J_X(J_X(AbFileSystem_getInstance())); ({ void* c23_receiver = (void*) (jo1); ((typeof(&AbFileSystem_isDirectory)) java_virtual_method(c23_receiver, "isDirectory", "isDirectory(String|)", (void*) &AbFileSystem_isDirectory))(c23_receiver, J_X(File_getPath(directory))); }); })))) || J_X(!J_X(File_equals(directory, J_X(File_getCanonicalFile(directory))))))) {
            java_throw(J_X(java_exception_new("IOException", "Expected an existing, canonical directory")));
        }
        return J_X(directory);
}


const char* GDNativeDirectories_desktopPath(GDNativeDirectories* this) {
        return J_X(J_X(File_getPath(J_F(this->desktop))));
}


const char* GDNativeDirectories_documentsPath(GDNativeDirectories* this) {
        return J_X(J_X(File_getPath(J_F(this->documents))));
}


static bool GDNativeDirectories_validLeaf(const char* name) {
    GDNativeDirectories_staticInit();
        if (J_X(J_X(J_X(J_X((name[0] == '\0')) || J_X(J_X(((int32_t) strlen(name))) > 255)) || J_X(!J_X(java_string_equals(name, J_X(java_string_trim(name)))))) || J_X(java_string_endsWith(name, ".")))) {
            return false;
        }
        for (int32_t index = 0; J_X(index < J_X(((int32_t) strlen(name)))); index++) {
            uint16_t c = J_X(J_X(java_string_charAt(name, index)));
            if (J_X(J_X(J_X(J_X(J_X(!J_X(Character_isLetterOrDigit(c))) && c != u' ') && c != u'_') && c != u'-') && c != u'.')) {
                return false;
            }
        }
        int32_t dot = J_X(J_X(java_string_indexOf(name, u'.')));
        J_VAR(const char*, base, J_X(java_string_trim((J_X((dot < 0 ? name : J_X(java_substring(name, 0, dot))))))));
        if (J_X(J_X(J_X(J_X(J_X((base[0] == '\0')) || J_X(java_string_equalsIgnoreCase(base, "con"))) || J_X(java_string_equalsIgnoreCase(base, "prn"))) || J_X(java_string_equalsIgnoreCase(base, "aux"))) || J_X(java_string_equalsIgnoreCase(base, "nul")))) {
            return false;
        }
        return J_X(J_X(J_X(J_X(J_X(((int32_t) strlen(base))) != 4) || J_X(!J_X(isdigit(J_X(java_string_charAt(base, 3)))))) || (J_X(J_X(!J_X(java_string_regionMatches(base, true, 0, "com", 0, 3))) && J_X(!J_X(java_string_regionMatches(base, true, 0, "lpt", 0, 3)))))));
}


bool GDNativeDirectories_makeDirectory(GDNativeDirectories* this, const char* path) {
        { JAVA_TRY_BEGIN(jtry2); if (setjmp(jtry2.jumpBuffer) == 0) {
            J_VAR0(File*, parent);
            if (J_X(java_string_startsWith(path, J_X(({ auto jo1 = J_X(J_X(((typeof(&GDNativeDirectories_desktopPath)) java_virtual_method(this, "desktopPath", "desktopPath()", (void*) &GDNativeDirectories_desktopPath))(this))); java_concat(jo1, java_string_of_char(J_X(FileSystem_PathDelimiter()))); }))))) {
                J_S(J_SETV(parent, J_F(this->desktop)));
            } else if (J_X(java_string_startsWith(path, J_X(({ auto jo2 = J_X(J_X(((typeof(&GDNativeDirectories_documentsPath)) java_virtual_method(this, "documentsPath", "documentsPath()", (void*) &GDNativeDirectories_documentsPath))(this))); java_concat(jo2, java_string_of_char(J_X(FileSystem_PathDelimiter()))); }))))) {
                J_S(J_SETV(parent, J_F(this->documents)));
            } else {
                return false;
            }
            J_VAR(const char*, leaf, J_X(java_substring_from(path, J_X(J_X(((int32_t) strlen(J_X(File_getPath(parent))))) + 1))));
            if (J_X(!J_X(GDNativeDirectories_validLeaf(leaf)))) {
                return false;
            }
            J_VAR(File*, child, J_X(File_new(J_X(GDNativeDirectories_existing(parent)), leaf)));
            if (J_X(J_X(!J_X(File_equals(child, J_X(File_getCanonicalFile(child))))) || J_X(({ auto jo3 = J_X(J_X(AbFileSystem_getInstance())); ({ void* c23_receiver = (void*) (jo3); ((typeof(&AbFileSystem_isDirectoryOrFile)) java_virtual_method(c23_receiver, "isDirectoryOrFile", "isDirectoryOrFile(String|)", (void*) &AbFileSystem_isDirectoryOrFile))(c23_receiver, J_X(File_getPath(child))); }); })))) {
                return false;
            }
            return J_X(J_X(File_mkdir(child)));
        } else if (java_catches(&jtry2, "IOException") || java_catches(&jtry2, "SecurityException")) { JAVA_CATCH_BEGIN(invalidDirectory, jtry2);
            return false;
        } else { java_throw_exception(jtry2.exception); } }
}

