#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDParameterFactory GDParameterFactory;
typedef struct GDInstructionMetadata GDInstructionMetadata;
typedef struct GDExpressionMetadata GDExpressionMetadata;
typedef struct GDMultipleInstructionMetadata GDMultipleInstructionMetadata;
typedef struct GDPlatformExtension GDPlatformExtension;
typedef struct GDProjectBehavior GDProjectBehavior;
typedef struct GDProjectBehaviorsSharedData GDProjectBehaviorsSharedData;
typedef struct CommonSeps CommonSeps;
typedef struct ABHashMap ABHashMap;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/StringBuilder.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDBehaviorMetadata GDBehaviorMetadata;
struct GDBehaviorMetadata {
    CommonSeps* commonSeps;
    GDParameterFactory* parameterFactory;
    const char* extensionNamespace;
    const char* aname;
    const char* fullname;
    const char* defaultName;
    const char* description;
    const char* group;
    const char* icon24x24;
    const char* className;
    GDProjectBehavior* behavior;
    GDProjectBehaviorsSharedData* behaviorsSharedData;
    BasicArrayList* conditionInstructionMetadataList;
    BasicArrayList* actionInstructionMetadataList;
    ABHashMap* nameToConditionInstructionMetadataMap;
    ABHashMap* nameToActionInstructionMetadataMap;
    ABHashMap* nameToExpressionMetadataMap;
    ABHashMap* nameToStrExpressionMetadataMap;
};


GDBehaviorMetadata* GDBehaviorMetadata_new(const char* extensionNamespace, const char* name, const char* fullname, const char* defaultName, const char* description, const char* group, const char* icon24x24, const char* className, GDProjectBehavior* behavior, GDProjectBehaviorsSharedData* behaviorsSharedData);

void GDBehaviorMetadata_init(GDBehaviorMetadata* this, const char* extensionNamespace, const char* name, const char* fullname, const char* defaultName, const char* description, const char* group, const char* icon24x24, const char* className, GDProjectBehavior* behavior, GDProjectBehaviorsSharedData* behaviorsSharedData);

GDInstructionMetadata* GDBehaviorMetadata_addCondition(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallicon);

GDInstructionMetadata* GDBehaviorMetadata_addAction(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallicon);

GDInstructionMetadata* GDBehaviorMetadata_addScopedCondition(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallicon);

GDInstructionMetadata* GDBehaviorMetadata_addScopedAction(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallicon);

GDExpressionMetadata* GDBehaviorMetadata_addExpression(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* group, const char* smallicon);

GDExpressionMetadata* GDBehaviorMetadata_addStrExpression(GDBehaviorMetadata* this, const char* name, const char* fullname, const char* description, const char* group, const char* smallicon);

GDMultipleInstructionMetadata* GDBehaviorMetadata_addExpressionAndConditionAndAction(GDBehaviorMetadata* this, const char* type, const char* name, const char* fullname, const char* descriptionSubject, const char* sentenceName, const char* group, const char* icon);

#define GDBehaviorMetadata_new10 GDBehaviorMetadata_new
#define GDBehaviorMetadata_init10 GDBehaviorMetadata_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDBehaviorMetadata_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDBehaviorMetadata_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_H_AFTER_STRUCT

#include "java/lang/StringBuilder.h"

#if __has_include("org/allbinary/gdevelop/project/GDProjectBehavior.h")
#include "org/allbinary/gdevelop/project/GDProjectBehavior.h"
#endif
#if __has_include("org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h")
#include "org/allbinary/gdevelop/project/GDProjectBehaviorsSharedData.h"
#endif
#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif
#if __has_include("org/allbinary/util/ABHashMap.h")
#include "org/allbinary/util/ABHashMap.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDBEHAVIORMETADATA_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
