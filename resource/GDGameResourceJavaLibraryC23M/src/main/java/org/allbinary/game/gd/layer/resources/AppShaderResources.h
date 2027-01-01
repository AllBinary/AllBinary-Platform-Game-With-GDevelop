#ifndef ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_H
#define ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_H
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
// package org.allbinary.game.gd.layer.resources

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
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct AppShaderResources AppShaderResources;
struct AppShaderResources {
    const char* LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER;
    const char* LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER;
    const char** VERTEX_ARRAY;
    const char** FRAGMENT_ARRAY;
};
extern const JavaRefs AppShaderResources_refs;


AppShaderResources* AppShaderResources_new(void);
void AppShaderResources_init(AppShaderResources* this);
#define AppShaderResources_new0 AppShaderResources_new
#define AppShaderResources_init0 AppShaderResources_init

AppShaderResources* AppShaderResources_getInstance(void);

const char* AppShaderResources_getVertexShader(AppShaderResources* this, int32_t shaderIndex);

const char* AppShaderResources_getFragmentShader(AppShaderResources* this, int32_t shaderIndex);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void AppShaderResources_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void AppShaderResources_register(void);


#endif // ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GAME_GD_LAYER_RESOURCES_APPSHADERRESOURCES_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
