#ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_H
#define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_H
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
typedef struct BaseTouchInput BaseTouchInput;
typedef struct LogUtil LogUtil;
typedef struct SensorGameUpdateProcessor SensorGameUpdateProcessor;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
// #include "org/allbinary/string/CommonStrings.h"
// #include "org/allbinary/logic/communication/log/LogFactory.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameTouchButtonsBuilder GDGameTouchButtonsBuilder;
struct GDGameTouchButtonsBuilder {
    BaseTouchInput base;
    LogUtil* logUtil;
};


GDGameTouchButtonsBuilder* GDGameTouchButtonsBuilder_new(void);
void GDGameTouchButtonsBuilder_init(GDGameTouchButtonsBuilder* this);

BaseTouchInput* GDGameTouchButtonsBuilder_getInstance(SensorGameUpdateProcessor* sensorGameUpdateProcessor);

void GDGameTouchButtonsBuilder_build(GDGameTouchButtonsBuilder* this);
#ifndef GDGameTouchButtonsBuilder_getList
#define GDGameTouchButtonsBuilder_getList BaseTouchInput_getList
#endif
#ifndef GDGameTouchButtonsBuilder_toString
#define GDGameTouchButtonsBuilder_toString BaseTouchInput_toString
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameTouchButtonsBuilder_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameTouchButtonsBuilder_register(void);


#endif // ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_H_AFTER_STRUCT
#define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_H_AFTER_STRUCT

#include "org/allbinary/input/motion/button/BaseTouchInput.h"
// #include "org/allbinary/string/CommonStrings.h"
// #include "org/allbinary/logic/communication/log/LogFactory.h"

#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif

#if __has_include("org/allbinary/input/motion/button/BaseTouchInput.h")
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#endif

#endif // ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMETOUCHBUTTONSBUILDER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
