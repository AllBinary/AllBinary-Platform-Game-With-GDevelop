#ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEWITHSENSORTOUCHBUTTONSBUILDER_H
#define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEWITHSENSORTOUCHBUTTONSBUILDER_H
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
typedef struct TouchButtonLocationHelper TouchButtonLocationHelper;
typedef struct BasicTouchButtonCellPositionFactory BasicTouchButtonCellPositionFactory;
typedef struct CommonButtons CommonButtons;
typedef struct BasicTouchInputFactory BasicTouchInputFactory;
typedef struct FullTouchButton FullTouchButton;
typedef struct TouchButtonTurnLeftResource TouchButtonTurnLeftResource;
typedef struct TouchButton TouchButton;
typedef struct TouchButtonTurnRightResource TouchButtonTurnRightResource;
typedef struct TouchButtonGenericActionResource TouchButtonGenericActionResource;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct BasicArrayListUtil BasicArrayListUtil;
typedef struct LogUtil LogUtil;
typedef struct Animation Animation;
typedef struct NullAnimationFactory NullAnimationFactory;
typedef struct CellPositionFactory CellPositionFactory;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/input/motion/button/BaseTouchInput.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameWithSensorTouchButtonsBuilder GDGameWithSensorTouchButtonsBuilder;
struct GDGameWithSensorTouchButtonsBuilder {
    BaseTouchInput base;
    LogUtil* logUtil;
};
extern const JavaRefs GDGameWithSensorTouchButtonsBuilder_refs;


GDGameWithSensorTouchButtonsBuilder* GDGameWithSensorTouchButtonsBuilder_new(void);
void GDGameWithSensorTouchButtonsBuilder_init(GDGameWithSensorTouchButtonsBuilder* this);
#define GDGameWithSensorTouchButtonsBuilder_new0 GDGameWithSensorTouchButtonsBuilder_new
#define GDGameWithSensorTouchButtonsBuilder_init0 GDGameWithSensorTouchButtonsBuilder_init

BasicArrayList* GDGameWithSensorTouchButtonsBuilder_getList(GDGameWithSensorTouchButtonsBuilder* this);
#ifndef GDGameWithSensorTouchButtonsBuilder_toString
#define GDGameWithSensorTouchButtonsBuilder_toString BaseTouchInput_toString
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameWithSensorTouchButtonsBuilder_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameWithSensorTouchButtonsBuilder_register(void);


#endif // ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEWITHSENSORTOUCHBUTTONSBUILDER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEWITHSENSORTOUCHBUTTONSBUILDER_H_AFTER_STRUCT
#define ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEWITHSENSORTOUCHBUTTONSBUILDER_H_AFTER_STRUCT

#include "org/allbinary/input/motion/button/BaseTouchInput.h"

#if __has_include("org/allbinary/logic/communication/log/LogUtil.h")
#include "org/allbinary/logic/communication/log/LogUtil.h"
#endif

#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif

#endif // ORG_ALLBINARY_INPUT_MOTION_BUTTON_GDGAMEWITHSENSORTOUCHBUTTONSBUILDER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
