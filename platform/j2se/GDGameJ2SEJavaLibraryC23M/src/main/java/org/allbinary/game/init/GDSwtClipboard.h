#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_H
#define ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_H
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
typedef struct GDTextInputFocus GDTextInputFocus;
typedef struct GDClipboard GDClipboard;
typedef struct SWT SWT;
typedef struct Clipboard Clipboard;
typedef struct TextTransfer TextTransfer;
typedef struct Transfer Transfer;
typedef struct EclipseDisplay EclipseDisplay;
typedef struct EclipseEvent EclipseEvent;
typedef struct Listener Listener;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/layout/GDClipboard.h"
#include "java/lang/Runnable.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSwtClipboard GDSwtClipboard;
struct GDSwtClipboard {
    GDClipboard base;
    bool isWatching;
};
extern const JavaRefs GDSwtClipboard_refs;


GDSwtClipboard* GDSwtClipboard_new(void);
void GDSwtClipboard_init(GDSwtClipboard* this);
#define GDSwtClipboard_new0 GDSwtClipboard_new
#define GDSwtClipboard_init0 GDSwtClipboard_init

void GDSwtClipboard_watchPaste(GDSwtClipboard* this);





#ifndef GDSwtClipboard_getInstance
#define GDSwtClipboard_getInstance GDClipboard_getInstance
#endif
#ifndef GDSwtClipboard_install
#define GDSwtClipboard_install GDClipboard_install
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSwtClipboard_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSwtClipboard_register(void);


#endif // ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_H_AFTER_STRUCT

#include "org/allbinary/game/layout/GDClipboard.h"
#include "java/lang/Runnable.h"



#endif // ORG_ALLBINARY_GAME_INIT_GDSWTCLIPBOARD_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
