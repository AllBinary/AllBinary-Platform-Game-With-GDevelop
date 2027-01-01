#ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H
#define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H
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
// package org.allbinary.input.motion.button

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct TouchScreenFactory TouchScreenFactory;
typedef struct GDGameNeededMultiTouchButtonsBuilder GDGameNeededMultiTouchButtonsBuilder;
typedef struct GDGameNeededWithSensorTouchButtonsBuilder GDGameNeededWithSensorTouchButtonsBuilder;
typedef struct BaseTouchInput BaseTouchInput;
typedef struct SensorGameUpdateProcessor SensorGameUpdateProcessor;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameNeededTouchButtonsBuilder GDGameNeededTouchButtonsBuilder;
struct GDGameNeededTouchButtonsBuilder {
    char unused;
};
extern const JavaRefs GDGameNeededTouchButtonsBuilder_refs;


GDGameNeededTouchButtonsBuilder* GDGameNeededTouchButtonsBuilder_new(void);
void GDGameNeededTouchButtonsBuilder_init(GDGameNeededTouchButtonsBuilder* this);
#define GDGameNeededTouchButtonsBuilder_new0 GDGameNeededTouchButtonsBuilder_new
#define GDGameNeededTouchButtonsBuilder_init0 GDGameNeededTouchButtonsBuilder_init

BaseTouchInput* GDGameNeededTouchButtonsBuilder_getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameNeededTouchButtonsBuilder_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameNeededTouchButtonsBuilder_register(void);


#endif // ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H_AFTER_STRUCT
#define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMENEEDEDTOUCHBUTTONSBUILDER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
