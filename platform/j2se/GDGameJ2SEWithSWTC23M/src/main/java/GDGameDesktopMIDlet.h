#ifndef GDGAMEDESKTOPMIDLET_H
#define GDGAMEDESKTOPMIDLET_H
// Generated Code Do Not Modify

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct LogUtil LogUtil;
typedef struct ResourceUtil ResourceUtil;
typedef struct GDGameSoftwareInfo GDGameSoftwareInfo;
typedef struct GameConfigurationCentral GameConfigurationCentral;
typedef struct Features Features;
typedef struct GameFeatureFactory GameFeatureFactory;
typedef struct GraphicsFeatureFactory GraphicsFeatureFactory;
typedef struct InputFeatureFactory InputFeatureFactory;
typedef struct SensorFeatureFactory SensorFeatureFactory;
typedef struct AllMotionRecognizer AllMotionRecognizer;
typedef struct BasicMotionGesturesHandler BasicMotionGesturesHandler;
typedef struct GDGameMotionGestureListener GDGameMotionGestureListener;
typedef struct MotionGestureReceiveInterfaceFactory MotionGestureReceiveInterfaceFactory;
typedef struct SmallIntegerSingletonFactory SmallIntegerSingletonFactory;
typedef struct EarlySoundsFactory EarlySoundsFactory;
typedef struct Sounds Sounds;
typedef struct DefaultGameInitializationListener DefaultGameInitializationListener;
typedef struct GameMotionGestureListener GameMotionGestureListener;
typedef struct GDGameClientInformationInterfaceFactory GDGameClientInformationInterfaceFactory;
typedef struct GDGameSoundsFactory GDGameSoundsFactory;
typedef struct MidletJOGLInterface MidletJOGLInterface;
typedef struct org org;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include <org/microemu/app/MidletJOGLInterface.h>
#include <org/allbinary/game/GDGameMIDlet.h>
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameDesktopMIDlet GDGameDesktopMIDlet;
struct GDGameDesktopMIDlet {
    GDGameMIDlet base;
    MidletJOGLInterface MidletJOGLInterface_interface;
    int32_t DEVICE_ID;
    AllMotionRecognizer* motionRecognizer;
    bool dragged;
};


GDGameDesktopMIDlet* GDGameDesktopMIDlet_new(void);

void GDGameDesktopMIDlet_init(GDGameDesktopMIDlet* this);

void GDGameDesktopMIDlet_initMethod(GDGameDesktopMIDlet* this);

void GDGameDesktopMIDlet_stopAll(GDGameDesktopMIDlet* this);

void GDGameDesktopMIDlet_mouseClicked(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button);

void GDGameDesktopMIDlet_mousePressed(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button);

void GDGameDesktopMIDlet_mouseReleased(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button);

void GDGameDesktopMIDlet_mouseMoved(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button);

void GDGameDesktopMIDlet_mouseDragged(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button);

void GDGameDesktopMIDlet_mouseWheelMoved(GDGameDesktopMIDlet* this, int32_t x, int32_t y, int32_t button);
#define GDGameDesktopMIDlet_new0 GDGameDesktopMIDlet_new
#define GDGameDesktopMIDlet_init0 GDGameDesktopMIDlet_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameDesktopMIDlet_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameDesktopMIDlet_register(void);


#endif // GDGAMEDESKTOPMIDLET_H
#ifndef C23_STRUCT_ONLY
#ifndef GDGAMEDESKTOPMIDLET_H_AFTER_STRUCT
#define GDGAMEDESKTOPMIDLET_H_AFTER_STRUCT

#include <org/microemu/app/MidletJOGLInterface.h>
#include <org/allbinary/game/GDGameMIDlet.h>

#if __has_include("org/allbinary/input/motion/AllMotionRecognizer.h")
#include <org/allbinary/input/motion/AllMotionRecognizer.h>
#endif


#endif // GDGAMEDESKTOPMIDLET_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
