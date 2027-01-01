#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Host capability to preview the game of a GDevelop JSON file. A host without it does nothing. 
typedef struct GDPreview GDPreview;
struct GDPreview {
    char unused;
};
extern const JavaRefs GDPreview_refs;


GDPreview* GDPreview_new(void);
void GDPreview_init(GDPreview* this);
#define GDPreview_new0 GDPreview_new
#define GDPreview_init0 GDPreview_init

void GDPreview_install(GDPreview* service);

GDPreview* GDPreview_getInstance(void);

void GDPreview_load(GDPreview* this, const char* path);

void GDPreview_show1(GDPreview* this);

void GDPreview_show3(GDPreview* this, const char* path, const char* text);
#define GDPreview_show(...) JAVA_OVERLOADED(GDPreview_show, __VA_ARGS__)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPreview_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPreview_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_CANVAS_GDPREVIEW_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
