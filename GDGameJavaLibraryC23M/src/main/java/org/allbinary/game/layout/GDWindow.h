#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_H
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

// Host capability to ask before the window of the program closes. A host without it closes at once. 
typedef struct GDWindow GDWindow;
struct GDWindow {
    char unused;
};
extern const JavaRefs GDWindow_refs;


GDWindow* GDWindow_new(void);
void GDWindow_init(GDWindow* this);
#define GDWindow_new0 GDWindow_new
#define GDWindow_init0 GDWindow_init

GDWindow* GDWindow_getInstance(void);

void GDWindow_install(GDWindow* window);

void GDWindow_watchClose(GDWindow* this);

void GDWindow_close(GDWindow* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDWindow_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDWindow_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYOUT_GDWINDOW_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
