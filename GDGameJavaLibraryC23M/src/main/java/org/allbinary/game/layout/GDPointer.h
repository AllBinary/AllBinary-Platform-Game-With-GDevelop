#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_H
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
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDPointer GDPointer;
struct GDPointer {
    bool visible;
    int32_t latestButton;
    int32_t rightPresses;
};
extern const JavaRefs GDPointer_refs;


GDPointer* GDPointer_new(void);
void GDPointer_init(GDPointer* this);
#define GDPointer_new0 GDPointer_new
#define GDPointer_init0 GDPointer_init

void GDPointer_watchButtons(GDPointer* this);

void GDPointer_recordButton(GDPointer* this, int32_t button);

int32_t GDPointer_rightPresses(GDPointer* this);

int32_t GDPointer_latestButton(GDPointer* this);

GDPointer* GDPointer_getInstance(void);

void GDPointer_install(GDPointer* pointer);

void GDPointer_setVisible(GDPointer* this, bool show);

void GDPointer_updateCursor(GDPointer* this, bool show);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPointer_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPointer_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYOUT_GDPOINTER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
