#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_H
// Generated Code Do Not Modify
// package org.allbinary.game.layout

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/io/File.h"
#include "java/lang/System.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Capture the game's published frame through the current rendering backend. 
typedef struct GDScreenshot GDScreenshot;
struct GDScreenshot {
    char unused;
};
extern const JavaRefs GDScreenshot_refs;


GDScreenshot* GDScreenshot_new(void);
void GDScreenshot_init(GDScreenshot* this);
#define GDScreenshot_new0 GDScreenshot_new
#define GDScreenshot_init0 GDScreenshot_init

void GDScreenshot_install(GDScreenshot* service);

GDScreenshot* GDScreenshot_getInstance(void);

const char* GDScreenshot_desktopPath(GDScreenshot* this);

void GDScreenshot_save(GDScreenshot* this, const char* filename);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDScreenshot_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDScreenshot_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_H_AFTER_STRUCT

#include "java/io/File.h"
#include "java/lang/System.h"



#endif // ORG_ALLBINARY_GAME_LAYOUT_GDSCREENSHOT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
