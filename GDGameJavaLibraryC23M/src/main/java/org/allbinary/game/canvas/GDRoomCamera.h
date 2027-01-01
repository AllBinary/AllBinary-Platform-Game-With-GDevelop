#ifndef ORG_ALLBINARY_GAME_CANVAS_GDROOMCAMERA_H
#define ORG_ALLBINARY_GAME_CANVAS_GDROOMCAMERA_H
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
typedef struct GDInstructionState GDInstructionState;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// State for the RoomBasedCameraMovement extension in one scene. 
typedef struct GDRoomCamera GDRoomCamera;
struct GDRoomCamera {
    ArrayList* active;
    double centerX;
    double centerY;
    bool changed;
    bool moving;
    bool zooming;
};
extern const JavaRefs GDRoomCamera_refs;


GDRoomCamera* GDRoomCamera_new(void);
void GDRoomCamera_init(GDRoomCamera* this);
#define GDRoomCamera_new0 GDRoomCamera_new
#define GDRoomCamera_init0 GDRoomCamera_init

void GDRoomCamera_reset(GDRoomCamera* this);


void GDRoomCamera_follow(GDRoomCamera* this, GDInstructionState* state, ArrayList* rooms, GDObject* trigger, const char* camera, double speed, double maxZoom, double minZoom, double margin, int32_t width, int32_t height);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRoomCamera_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRoomCamera_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDROOMCAMERA_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDROOMCAMERA_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDROOMCAMERA_H_AFTER_STRUCT

#include "java/util/ArrayList.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDROOMCAMERA_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
