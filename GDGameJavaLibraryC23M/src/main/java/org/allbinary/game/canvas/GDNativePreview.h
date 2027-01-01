#ifndef ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_H
#define ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_H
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
typedef struct GDPreview GDPreview;
typedef struct Process Process;
typedef struct LogUtil LogUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/io/File.h"
#include "java/io/FileOutputStream.h"
#include "java/io/IOException.h"
#include "java/io/InputStream.h"
#include "java/net/HttpURLConnection.h"
#include "java/net/URL.h"
#include "java/net/URLEncoder.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Thread.h"
#include "java/lang/Runnable.h"
#include "java/lang/StringBuilder.h"
#include "java/lang/ProcessBuilder.h"
#include "org/allbinary/game/canvas/GDPreview.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDNativePreview_Output GDNativePreview_Output;
typedef struct GDNativePreview GDNativePreview;
struct GDNativePreview {
    GDPreview base;
    Runnable Runnable_interface;
    LogUtil* logUtil;
    void* lockObject;
    File* home;
    const char* address;
    const char* project;
    const char* edited;
    const char* shownEdited;
    bool isShown;
    int64_t lastShow;
    bool isRunning;
    Process* process;
    const char* lastProject;
};
extern const JavaRefs GDNativePreview_refs;


GDNativePreview* GDNativePreview_new(File* home, int32_t port);

void GDNativePreview_installConfigured(void);

void GDNativePreview_init(GDNativePreview* this, File* home, int32_t port);


void GDNativePreview_load(GDNativePreview* this, const char* path);

void GDNativePreview_show1(GDNativePreview* this);

void GDNativePreview_show3(GDNativePreview* this, const char* path, const char* text);



void GDNativePreview_run(GDNativePreview* this);





#define GDNativePreview_show(...) JAVA_OVERLOADED(GDNativePreview_show, __VA_ARGS__)
#define GDNativePreview_new2 GDNativePreview_new
#define GDNativePreview_init2 GDNativePreview_init
#ifndef GDNativePreview_install
#define GDNativePreview_install GDPreview_install
#endif
#ifndef GDNativePreview_getInstance
#define GDNativePreview_getInstance GDPreview_getInstance
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDNativePreview_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDNativePreview_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_H_AFTER_STRUCT

#include "java/io/File.h"
#include "java/io/FileOutputStream.h"
#include "java/io/IOException.h"
#include "java/io/InputStream.h"
#include "java/net/HttpURLConnection.h"
#include "java/net/URL.h"
#include "java/net/URLEncoder.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Thread.h"
#include "java/lang/Runnable.h"
#include "java/lang/StringBuilder.h"
#include "java/lang/ProcessBuilder.h"
#include "org/allbinary/game/canvas/GDPreview.h"

#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/Process.h")
#include "org/allbinary/game/canvas/Process.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDNATIVEPREVIEW_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
