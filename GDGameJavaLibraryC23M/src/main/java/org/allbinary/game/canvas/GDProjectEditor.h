#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_H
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
typedef struct Graphics Graphics;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Host capability to edit the JSON of GDevelop projects. A host without it does nothing. 
typedef struct GDProjectEditor GDProjectEditor;
struct GDProjectEditor {
    char unused;
};
extern const JavaRefs GDProjectEditor_refs;


GDProjectEditor* GDProjectEditor_new(void);
void GDProjectEditor_init(GDProjectEditor* this);
#define GDProjectEditor_new0 GDProjectEditor_new
#define GDProjectEditor_init0 GDProjectEditor_init

void GDProjectEditor_install(GDProjectEditor* service);

GDProjectEditor* GDProjectEditor_getInstance(void);

const char* GDProjectEditor_run(GDProjectEditor* this, const char* command, const char* argument);

const char* GDProjectEditor_text(GDProjectEditor* this, const char* part, int32_t row, const char* key);

int32_t GDProjectEditor_number(GDProjectEditor* this, const char* part, int32_t row, const char* key);

bool GDProjectEditor_mayClose(GDProjectEditor* this);

void GDProjectEditor_paintPart(GDProjectEditor* this, Graphics* graphics, const char* part, int32_t x, int32_t y, int32_t width, int32_t height);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDProjectEditor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDProjectEditor_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_CANVAS_GDPROJECTEDITOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
