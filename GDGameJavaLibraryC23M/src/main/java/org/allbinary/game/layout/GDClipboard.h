#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_H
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

// Host capability to edit text inputs with all keys of the keyboard and the clipboard. A host without it does nothing. 
typedef struct GDClipboard GDClipboard;
struct GDClipboard {
    char unused;
};
extern const JavaRefs GDClipboard_refs;


GDClipboard* GDClipboard_new(void);
void GDClipboard_init(GDClipboard* this);
#define GDClipboard_new0 GDClipboard_new
#define GDClipboard_init0 GDClipboard_init

GDClipboard* GDClipboard_getInstance(void);

void GDClipboard_install(GDClipboard* clipboard);

void GDClipboard_watchPaste(GDClipboard* this);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDClipboard_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDClipboard_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYOUT_GDCLIPBOARD_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
