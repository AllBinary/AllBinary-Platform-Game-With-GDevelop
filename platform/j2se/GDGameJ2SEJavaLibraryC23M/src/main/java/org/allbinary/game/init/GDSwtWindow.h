#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_H
#define ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_H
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
typedef struct GDProjectEditor GDProjectEditor;
typedef struct GDWindow GDWindow;
typedef struct SWT SWT;
typedef struct EclipseDisplay EclipseDisplay;
typedef struct EclipseEvent EclipseEvent;
typedef struct Listener Listener;
typedef struct Shell Shell;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layout/GDWindow.h"
#include "java/lang/Runnable.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSwtWindow GDSwtWindow;
struct GDSwtWindow {
    GDWindow base;
    bool isWatching;
};
extern const JavaRefs GDSwtWindow_refs;


GDSwtWindow* GDSwtWindow_new(void);
void GDSwtWindow_init(GDSwtWindow* this);
#define GDSwtWindow_new0 GDSwtWindow_new
#define GDSwtWindow_init0 GDSwtWindow_init

void GDSwtWindow_watchClose(GDSwtWindow* this);


void GDSwtWindow_close(GDSwtWindow* this);

#ifndef GDSwtWindow_getInstance
#define GDSwtWindow_getInstance GDWindow_getInstance
#endif
#ifndef GDSwtWindow_install
#define GDSwtWindow_install GDWindow_install
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSwtWindow_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSwtWindow_register(void);


#endif // ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_H_AFTER_STRUCT

#include "org/allbinary/game/layout/GDWindow.h"
#include "java/lang/Runnable.h"



#endif // ORG_ALLBINARY_GAME_INIT_GDSWTWINDOW_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
