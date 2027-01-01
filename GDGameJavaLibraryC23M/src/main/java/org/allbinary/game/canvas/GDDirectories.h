#ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_H
#define ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_H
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
typedef struct FileSystem FileSystem;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Host capability for the synchronous, single-directory GDevelop action. 
typedef struct GDDirectories GDDirectories;
struct GDDirectories {
    char unused;
};
extern const JavaRefs GDDirectories_refs;

extern const char* GDDirectories_OK;
extern const char* GDDirectories_ERROR;

GDDirectories* GDDirectories_new(void);
void GDDirectories_init(GDDirectories* this);
#define GDDirectories_new0 GDDirectories_new
#define GDDirectories_init0 GDDirectories_init

void GDDirectories_install(GDDirectories* service);

GDDirectories* GDDirectories_getInstance(void);

const char* GDDirectories_desktopPath(GDDirectories* this);

const char* GDDirectories_documentsPath(GDDirectories* this);

bool GDDirectories_makeDirectory(GDDirectories* this, const char* path);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDDirectories_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDDirectories_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_CANVAS_GDDIRECTORIES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
