#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_H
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
typedef struct GDParameterMetadata GDParameterMetadata;
typedef struct StringUtil StringUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDExpressionMetadata GDExpressionMetadata;
struct GDExpressionMetadata {
    StringUtil* stringUtil;
    GDParameterFactory* parameterFactory;
    const char* returnType;
    const char* fullname;
    const char* description;
    const char* group;
    const char* smallIconFilename;
    const char* extensionNamespace;
    bool isPrivate;
    BasicArrayList* parameterMetadataList;
    bool shown;
    const char* helpPath;
};


GDExpressionMetadata* GDExpressionMetadata_new(const char* returnType, const char* extensionNamespace, const char* name, const char* fullname, const char* description, const char* group, const char* smallicon);

void GDExpressionMetadata_init(GDExpressionMetadata* this, const char* returnType, const char* extensionNamespace, const char* name, const char* fullname, const char* description, const char* group, const char* smallicon);

GDExpressionMetadata* GDExpressionMetadata_addParameter(GDExpressionMetadata* this, const char* type, const char* description, const char* optionalObjectType, bool parameterIsOptional);

GDExpressionMetadata* GDExpressionMetadata_addCodeOnlyParameter(GDExpressionMetadata* this, const char* type, const char* supplementaryInformation);

GDExpressionMetadata* GDExpressionMetadata_setHidden(GDExpressionMetadata* this);
#define GDExpressionMetadata_new7 GDExpressionMetadata_new
#define GDExpressionMetadata_init7 GDExpressionMetadata_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDExpressionMetadata_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDExpressionMetadata_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_H_AFTER_STRUCT


#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDParameterFactory.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDEXPRESSIONMETADATA_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
