#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_H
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
typedef struct GDExtraInformation GDExtraInformation;
typedef struct GDParameterMetadata GDParameterMetadata;
typedef struct CommonSeps CommonSeps;
typedef struct StringUtil StringUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/StringBuilder.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDInstructionMetadata GDInstructionMetadata;
struct GDInstructionMetadata {
    GDParameterFactory* parameterFactory;
    CommonSeps* commonSeps;
    StringUtil* stringUtil;
    const char* name;
    const char* fullname;
    const char* description;
    const char* sentence;
    const char* group;
    const char* icon;
    const char* smallIcon;
    const char* extensionNamespace;
    const char* helpPath;
    bool canHaveSubInstructions;
    bool isPrivate;
    bool objectInstruction;
    bool behaviorInstruction;
    GDExtraInformation* codeExtraInformation;
    BasicArrayList* parameterList;
    bool hidden;
    int32_t usageComplexity;
};


GDInstructionMetadata* GDInstructionMetadata_new(const char* extensionNamespace, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallIcon);

void GDInstructionMetadata_init(GDInstructionMetadata* this, const char* extensionNamespace, const char* name, const char* fullname, const char* description, const char* sentence, const char* group, const char* icon, const char* smallIcon);

GDInstructionMetadata* GDInstructionMetadata_addParameter(GDInstructionMetadata* this, const char* type, const char* description, const char* optionalObjectType, bool parameterIsOptional);

GDInstructionMetadata* GDInstructionMetadata_addCodeOnlyParameter(GDInstructionMetadata* this, const char* type, const char* supplementaryInformation);

GDInstructionMetadata* GDInstructionMetadata_useStandardRelationalOperatorParameters(GDInstructionMetadata* this, const char* type);

GDInstructionMetadata* GDInstructionMetadata_setParameterLongDescription(GDInstructionMetadata* this, const char* longDescription);

GDInstructionMetadata* GDInstructionMetadata_setDefaultValue(GDInstructionMetadata* this, const char* defaultValue);

GDInstructionMetadata* GDInstructionMetadata_setHidden(GDInstructionMetadata* this);

GDInstructionMetadata* GDInstructionMetadata_useStandardOperatorParameters(GDInstructionMetadata* this, const char* type);

GDInstructionMetadata* GDInstructionMetadata_markAsSimple(GDInstructionMetadata* this);

GDInstructionMetadata* GDInstructionMetadata_markAsAdvanced(GDInstructionMetadata* this);

GDInstructionMetadata* GDInstructionMetadata_markAsComplex(GDInstructionMetadata* this);
#define GDInstructionMetadata_new8 GDInstructionMetadata_new
#define GDInstructionMetadata_init8 GDInstructionMetadata_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionMetadata_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionMetadata_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_H_AFTER_STRUCT

#include "java/lang/StringBuilder.h"

#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExtraInformation.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDINSTRUCTIONMETADATA_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
