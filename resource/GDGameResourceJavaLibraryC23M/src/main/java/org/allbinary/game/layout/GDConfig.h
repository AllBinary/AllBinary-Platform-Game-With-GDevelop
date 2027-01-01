#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_H
#define ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_H
/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.game.layout

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct AndroidUtil AndroidUtil;
typedef struct J2MEUtil J2MEUtil;
typedef struct Features Features;
typedef struct SWTUtil SWTUtil;
typedef struct OpenGLFeatureFactory OpenGLFeatureFactory;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDConfig GDConfig;
struct GDConfig {
    bool fingerControls;
    bool exactText;
};
extern const JavaRefs GDConfig_refs;


GDConfig* GDConfig_new(void);
void GDConfig_init(GDConfig* this);
#define GDConfig_new0 GDConfig_new
#define GDConfig_init0 GDConfig_init

GDConfig* GDConfig_getInstance(void);

float GDConfig_getScale(GDConfig* this);

float GDConfig_getScale2(GDConfig* this);

float GDConfig_getInverseScale(GDConfig* this);

int32_t GDConfig_getScaleHack(GDConfig* this);

float GDConfig_getFontScale(GDConfig* this, float fontSize);

float GDConfig_getGameScale(GDConfig* this, float androidScale, float htmlScale, float j2seScale);

void GDConfig_setFingerControls(GDConfig* this, bool fingerControls);

bool GDConfig_isFingerControls(GDConfig* this);

void GDConfig_setExactText(GDConfig* this, bool exactText);

float GDConfig_getTextScale(GDConfig* this, float layoutScale);

float GDConfig_getScaleThreed(GDConfig* this, float layoutScale);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDConfig_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDConfig_register(void);


#endif // ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_LAYOUT_GDCONFIG_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
