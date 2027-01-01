#ifndef ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_H
#define ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_H
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDDirectories GDDirectories;
typedef struct AbFileSystem AbFileSystem;
typedef struct FileSystem FileSystem;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/io/File.h"
#include "java/io/IOException.h"
#include "java/lang/System.h"
#include "java/lang/Character.h"
#include "org/allbinary/game/canvas/GDDirectories.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Native host opt-in. Only single folder names under existing, trusted roots are writable. 
typedef struct GDNativeDirectories GDNativeDirectories;
struct GDNativeDirectories {
    GDDirectories base;
    File* desktop;
    File* documents;
};
extern const JavaRefs GDNativeDirectories_refs;


GDNativeDirectories* GDNativeDirectories_new(File* root);

void GDNativeDirectories_installConfigured(void);

void GDNativeDirectories_init(GDNativeDirectories* this, File* root);


const char* GDNativeDirectories_desktopPath(GDNativeDirectories* this);

const char* GDNativeDirectories_documentsPath(GDNativeDirectories* this);


bool GDNativeDirectories_makeDirectory(GDNativeDirectories* this, const char* path);
#define GDNativeDirectories_new1 GDNativeDirectories_new
#define GDNativeDirectories_init1 GDNativeDirectories_init
#ifndef GDNativeDirectories_install
#define GDNativeDirectories_install GDDirectories_install
#endif
#ifndef GDNativeDirectories_getInstance
#define GDNativeDirectories_getInstance GDDirectories_getInstance
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDNativeDirectories_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDNativeDirectories_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_H_AFTER_STRUCT

#include "java/io/File.h"
#include "java/io/IOException.h"
#include "java/lang/System.h"
#include "java/lang/Character.h"
#include "org/allbinary/game/canvas/GDDirectories.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDNATIVEDIRECTORIES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
