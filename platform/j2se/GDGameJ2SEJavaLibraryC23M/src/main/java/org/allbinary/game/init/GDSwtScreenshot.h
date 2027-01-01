#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_H
#define ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_H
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
typedef struct GDScreenshot GDScreenshot;
typedef struct SWT SWT;
typedef struct ImageData ImageData;
typedef struct ImageLoader ImageLoader;
typedef struct EclipseDisplay EclipseDisplay;
typedef struct DeviceFactory DeviceFactory;
typedef struct SwtDeviceDisplay SwtDeviceDisplay;
typedef struct SwtMutableImage SwtMutableImage;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/nio/file/Files.h"
#include "java/nio/file/Path.h"
#include "java/nio/file/Paths.h"
#include "org/allbinary/game/layout/GDScreenshot.h"
#include "java/lang/Runnable.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSwtScreenshot GDSwtScreenshot;
struct GDSwtScreenshot {
    GDScreenshot base;
};
extern const JavaRefs GDSwtScreenshot_refs;


GDSwtScreenshot* GDSwtScreenshot_new(void);
void GDSwtScreenshot_init(GDSwtScreenshot* this);
#define GDSwtScreenshot_new0 GDSwtScreenshot_new
#define GDSwtScreenshot_init0 GDSwtScreenshot_init

void GDSwtScreenshot_save(GDSwtScreenshot* this, const char* filename);
#ifndef GDSwtScreenshot_install
#define GDSwtScreenshot_install GDScreenshot_install
#endif
#ifndef GDSwtScreenshot_getInstance
#define GDSwtScreenshot_getInstance GDScreenshot_getInstance
#endif
#ifndef GDSwtScreenshot_desktopPath
#define GDSwtScreenshot_desktopPath GDScreenshot_desktopPath
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSwtScreenshot_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSwtScreenshot_register(void);


#endif // ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_H_AFTER_STRUCT

#include "java/nio/file/Files.h"
#include "java/nio/file/Path.h"
#include "java/nio/file/Paths.h"
#include "org/allbinary/game/layout/GDScreenshot.h"
#include "java/lang/Runnable.h"



#endif // ORG_ALLBINARY_GAME_INIT_GDSWTSCREENSHOT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
