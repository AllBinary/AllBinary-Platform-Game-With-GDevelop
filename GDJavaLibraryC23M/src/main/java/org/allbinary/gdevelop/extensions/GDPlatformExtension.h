#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDBehaviorMetadata GDBehaviorMetadata;
typedef struct GDProjectBehavior GDProjectBehavior;
typedef struct GDProjectBehaviorsSharedData GDProjectBehaviorsSharedData;
typedef struct StringUtil StringUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDPlatformExtension GDPlatformExtension;
struct GDPlatformExtension {
    GDBehaviorMetadata base;
    const char* NAMESPACE_SEP;
};


GDPlatformExtension* GDPlatformExtension_new(void);

GDPlatformExtension* GDPlatformExtension_getInstance(void);

void GDPlatformExtension_init(GDPlatformExtension* this);
#define GDPlatformExtension_new0 GDPlatformExtension_new
#define GDPlatformExtension_init0 GDPlatformExtension_init
#ifndef GDPlatformExtension_addCondition
#define GDPlatformExtension_addCondition GDBehaviorMetadata_addCondition
#endif
#ifndef GDPlatformExtension_addAction
#define GDPlatformExtension_addAction GDBehaviorMetadata_addAction
#endif
#ifndef GDPlatformExtension_addScopedCondition
#define GDPlatformExtension_addScopedCondition GDBehaviorMetadata_addScopedCondition
#endif
#ifndef GDPlatformExtension_addScopedAction
#define GDPlatformExtension_addScopedAction GDBehaviorMetadata_addScopedAction
#endif
#ifndef GDPlatformExtension_addExpression
#define GDPlatformExtension_addExpression GDBehaviorMetadata_addExpression
#endif
#ifndef GDPlatformExtension_addStrExpression
#define GDPlatformExtension_addStrExpression GDBehaviorMetadata_addStrExpression
#endif
#ifndef GDPlatformExtension_addExpressionAndConditionAndAction
#define GDPlatformExtension_addExpressionAndConditionAndAction GDBehaviorMetadata_addExpressionAndConditionAndAction
#endif
#ifndef GDPlatformExtension_getName
#define GDPlatformExtension_getName GDBehaviorMetadata_getName
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPlatformExtension_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPlatformExtension_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_H_AFTER_STRUCT

#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDBehaviorMetadata.h"



#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_GDPLATFORMEXTENSION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
