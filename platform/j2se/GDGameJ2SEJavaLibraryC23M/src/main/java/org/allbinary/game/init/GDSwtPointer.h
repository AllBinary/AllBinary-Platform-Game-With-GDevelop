#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_H
#define ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_H
// Generated Code Do Not Modify
// package org.allbinary.game.init

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDPointer GDPointer;
typedef struct SWT SWT;
typedef struct Cursor Cursor;
typedef struct ImageData ImageData;
typedef struct PaletteData PaletteData;
typedef struct EclipseDisplay EclipseDisplay;
typedef struct EclipseEvent EclipseEvent;
typedef struct Listener Listener;
typedef struct Shell Shell;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layout/GDPointer.h"
#include "java/lang/Runnable.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSwtPointer GDSwtPointer;
struct GDSwtPointer {
    GDPointer base;
    bool tracking;
};
extern const JavaRefs GDSwtPointer_refs;


GDSwtPointer* GDSwtPointer_new(void);
void GDSwtPointer_init(GDSwtPointer* this);
#define GDSwtPointer_new0 GDSwtPointer_new
#define GDSwtPointer_init0 GDSwtPointer_init

void GDSwtPointer_watchButtons(GDSwtPointer* this);


void GDSwtPointer_updateCursor(GDSwtPointer* this, bool show);


#ifndef GDSwtPointer_recordButton
#define GDSwtPointer_recordButton GDPointer_recordButton
#endif
#ifndef GDSwtPointer_rightPresses
#define GDSwtPointer_rightPresses GDPointer_rightPresses
#endif
#ifndef GDSwtPointer_latestButton
#define GDSwtPointer_latestButton GDPointer_latestButton
#endif
#ifndef GDSwtPointer_getInstance
#define GDSwtPointer_getInstance GDPointer_getInstance
#endif
#ifndef GDSwtPointer_install
#define GDSwtPointer_install GDPointer_install
#endif
#ifndef GDSwtPointer_setVisible
#define GDSwtPointer_setVisible GDPointer_setVisible
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSwtPointer_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSwtPointer_register(void);


#endif // ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_H_AFTER_STRUCT

#include "org/allbinary/game/layout/GDPointer.h"
#include "java/lang/Runnable.h"



#endif // ORG_ALLBINARY_GAME_INIT_GDSWTPOINTER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
