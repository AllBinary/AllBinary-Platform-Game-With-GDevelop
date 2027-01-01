#ifndef ORG_ALLBINARY_GAME_STARTRUNNABLE_H
#define ORG_ALLBINARY_GAME_STARTRUNNABLE_H
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.game

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct DemoGameMidlet DemoGameMidlet;
typedef struct DemoGameMidletEvent DemoGameMidletEvent;
typedef struct DemoGameMidletEventHandler DemoGameMidletEventHandler;
typedef struct DemoGameMidletStateFactory DemoGameMidletStateFactory;
typedef struct CommonStrings CommonStrings;
typedef struct LogUtil LogUtil;
typedef struct ProgressCanvasFactory ProgressCanvasFactory;
typedef struct MyCommandsFactory MyCommandsFactory;
typedef struct CommonLabels CommonLabels;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Runnable.h"
#pragma pop_macro("C23_STRUCT_ONLY")

//Similar to DemoRunnable
typedef struct StartRunnable StartRunnable;
struct StartRunnable {
    Runnable Runnable_interface;
    LogUtil* logUtil;
    CommonStrings* commonStrings;
    DemoGameMidlet* demoGameMidlet;
    DemoGameMidletEvent* startDemoGameMidletEvent;
};
extern const JavaRefs StartRunnable_refs;


StartRunnable* StartRunnable_new(DemoGameMidlet* demoGameMidlet);

void StartRunnable_init(StartRunnable* this, DemoGameMidlet* demoGameMidlet);

void StartRunnable_run(StartRunnable* this);
#define StartRunnable_new1 StartRunnable_new
#define StartRunnable_init1 StartRunnable_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void StartRunnable_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void StartRunnable_register(void);


#endif // ORG_ALLBINARY_GAME_STARTRUNNABLE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_STARTRUNNABLE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_STARTRUNNABLE_H_AFTER_STRUCT

#include "java/lang/Runnable.h"

#if __has_include("org/allbinary/game/midlet/DemoGameMidlet.h")
#include "org/allbinary/game/midlet/DemoGameMidlet.h"
#endif
#if __has_include("org/allbinary/game/midlet/DemoGameMidletEvent.h")
#include "org/allbinary/game/midlet/DemoGameMidletEvent.h"
#endif
#if __has_include("org/allbinary/string/CommonStrings.h")
#include "org/allbinary/string/CommonStrings.h"
#endif
#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif


#endif // ORG_ALLBINARY_GAME_STARTRUNNABLE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
