#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_GDIDEBASEOBJECTEXTENSION_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_GDIDEBASEOBJECTEXTENSION_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDPlatformExtension GDPlatformExtension;
typedef struct GDBehaviorMetadata GDBehaviorMetadata;
typedef struct GDParameterFactory GDParameterFactory;
typedef struct GDProjectBehavior GDProjectBehavior;
typedef struct GDProjectBehaviorsSharedData GDProjectBehaviorsSharedData;
typedef struct StringUtil StringUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDIdeBaseObjectExtension GDIdeBaseObjectExtension;
struct GDIdeBaseObjectExtension {
    GDParameterFactory* parameterFactory;
    StringUtil* stringUtil;
    GDPlatformExtension* platformExtension;
    GDBehaviorMetadata* behaviorMetadata;
};


GDIdeBaseObjectExtension* GDIdeBaseObjectExtension_new(void);

void GDIdeBaseObjectExtension_init(GDIdeBaseObjectExtension* this);
#define GDIdeBaseObjectExtension_new0 GDIdeBaseObjectExtension_new
#define GDIdeBaseObjectExtension_init0 GDIdeBaseObjectExtension_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDIdeBaseObjectExtension_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDIdeBaseObjectExtension_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_GDIDEBASEOBJECTEXTENSION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_GDIDEBASEOBJECTEXTENSION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_GDIDEBASEOBJECTEXTENSION_H_AFTER_STRUCT


#if __has_include("org/allbinary/gdevelop/extensions/GDPlatformExtension.h")
#include "org/allbinary/gdevelop/extensions/GDPlatformExtension.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_GDIDEBASEOBJECTEXTENSION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
