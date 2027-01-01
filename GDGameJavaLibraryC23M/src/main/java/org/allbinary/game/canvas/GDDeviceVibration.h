#ifndef ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// A vibration pattern alternates motor pulses and silent intervals, starting with a pulse. 
typedef struct GDDeviceVibration_Output GDDeviceVibration_Output;
typedef struct GDDeviceVibration GDDeviceVibration;
struct GDDeviceVibration {
    int32_t* pattern;
    int32_t index;
    int32_t remaining;
    int32_t pulseCount;
    int32_t lastPulse;
};
extern const JavaRefs GDDeviceVibration_refs;

extern GDDeviceVibration_Output* GDDeviceVibration_output;

GDDeviceVibration* GDDeviceVibration_new(void);
void GDDeviceVibration_init(GDDeviceVibration* this);
#define GDDeviceVibration_new0 GDDeviceVibration_new
#define GDDeviceVibration_init0 GDDeviceVibration_init

void GDDeviceVibration_installPlatform(GDDeviceVibration_Output* output);

void GDDeviceVibration_installDisplay(GDDeviceVibration_Output* output);

int32_t GDDeviceVibration_pulseCount(GDDeviceVibration* this);

int32_t GDDeviceVibration_lastPulse(GDDeviceVibration* this);

bool GDDeviceVibration_active(GDDeviceVibration* this);

void GDDeviceVibration_stop(GDDeviceVibration* this);

void GDDeviceVibration_start(GDDeviceVibration* this, int32_t duration);

void GDDeviceVibration_startPattern(GDDeviceVibration* this, const char* text);


void GDDeviceVibration_advance2(GDDeviceVibration* this, int64_t elapsed);

#define GDDeviceVibration_advance(...) JAVA_OVERLOADED(GDDeviceVibration_advance, __VA_ARGS__)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDDeviceVibration_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDDeviceVibration_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDDeviceVibration_Output GDDeviceVibration_Output;
struct GDDeviceVibration_Output {
    char unused;
};
extern const JavaRefs GDDeviceVibration_Output_refs;


GDDeviceVibration_Output* GDDeviceVibration_Output_new(void);
void GDDeviceVibration_Output_init(GDDeviceVibration_Output* this);
#define GDDeviceVibration_Output_new0 GDDeviceVibration_Output_new
#define GDDeviceVibration_Output_init0 GDDeviceVibration_Output_init
    
void GDDeviceVibration_Output_vibrate(GDDeviceVibration_Output* this, int32_t milliseconds);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDDeviceVibration_Output_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDDeviceVibration_Output_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_H_AFTER_STRUCT

#include "java/lang/Integer.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDDEVICEVIBRATION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
