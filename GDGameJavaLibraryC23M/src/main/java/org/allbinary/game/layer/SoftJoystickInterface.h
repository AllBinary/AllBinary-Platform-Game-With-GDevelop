#ifndef ORG_ALLBINARY_GAME_LAYER_SOFTJOYSTICKINTERFACE_H
#define ORG_ALLBINARY_GAME_LAYER_SOFTJOYSTICKINTERFACE_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.layer

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GPoint GPoint;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct SoftJoystickInterface SoftJoystickInterface;
struct SoftJoystickInterface {
    void (*setId)(void* this, int32_t id);
    int32_t (*getId)(void* this);
    void (*setPoint)(void* this, GPoint* point);
    GPoint* (*getPoint)(void* this);
    void (*setStickForceX)(void* this, float stickForceX);
    void (*setStickForceY)(void* this, float stickForceY);
    float (*StickForceX)(void* this);
    float (*StickForceY)(void* this);
};

// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void SoftJoystickInterface_staticInit(void);

static inline void SoftJoystickInterface_setId(void* this, int32_t id) {
    ((__typeof__(((SoftJoystickInterface*) nullptr)->setId)) java_method_call(this, "setId"))(this, id);
}

static inline int32_t SoftJoystickInterface_getId(void* this) {
    return ((__typeof__(((SoftJoystickInterface*) nullptr)->getId)) java_method_call(this, "getId"))(this);
}

static inline void SoftJoystickInterface_setPoint(void* this, GPoint* point) {
    ((__typeof__(((SoftJoystickInterface*) nullptr)->setPoint)) java_method_call(this, "setPoint"))(this, point);
}

static inline GPoint* SoftJoystickInterface_getPoint(void* this) {
    return ((__typeof__(((SoftJoystickInterface*) nullptr)->getPoint)) java_method_call(this, "getPoint"))(this);
}

static inline void SoftJoystickInterface_setStickForceX(void* this, float stickForceX) {
    ((__typeof__(((SoftJoystickInterface*) nullptr)->setStickForceX)) java_method_call(this, "setStickForceX"))(this, stickForceX);
}

static inline void SoftJoystickInterface_setStickForceY(void* this, float stickForceY) {
    ((__typeof__(((SoftJoystickInterface*) nullptr)->setStickForceY)) java_method_call(this, "setStickForceY"))(this, stickForceY);
}

static inline float SoftJoystickInterface_StickForceX(void* this) {
    return ((__typeof__(((SoftJoystickInterface*) nullptr)->StickForceX)) java_method_call(this, "StickForceX"))(this);
}

static inline float SoftJoystickInterface_StickForceY(void* this) {
    return ((__typeof__(((SoftJoystickInterface*) nullptr)->StickForceY)) java_method_call(this, "StickForceY"))(this);
}


#endif // ORG_ALLBINARY_GAME_LAYER_SOFTJOYSTICKINTERFACE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_SOFTJOYSTICKINTERFACE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_SOFTJOYSTICKINTERFACE_H_AFTER_STRUCT



#if __has_include("org/allbinary/graphics/GPoint.h")
#include "org/allbinary/graphics/GPoint.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYER_SOFTJOYSTICKINTERFACE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
