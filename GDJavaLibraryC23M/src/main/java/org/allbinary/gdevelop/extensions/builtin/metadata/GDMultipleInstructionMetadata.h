#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_H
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
typedef struct GDExpressionMetadata GDExpressionMetadata;
typedef struct GDInstructionMetadata GDInstructionMetadata;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDMultipleInstructionMetadata GDMultipleInstructionMetadata;
struct GDMultipleInstructionMetadata {
    GDExpressionMetadata* expression;
    GDInstructionMetadata* conditionInstructionMetadata;
    GDInstructionMetadata* actionInstructionMetadata;
};


GDMultipleInstructionMetadata* GDMultipleInstructionMetadata_new(GDExpressionMetadata* expression, GDInstructionMetadata* conditionInstructionMetadata, GDInstructionMetadata* actionInstructionMetadata);

void GDMultipleInstructionMetadata_init(GDMultipleInstructionMetadata* this, GDExpressionMetadata* expression, GDInstructionMetadata* conditionInstructionMetadata, GDInstructionMetadata* actionInstructionMetadata);

GDMultipleInstructionMetadata* GDMultipleInstructionMetadata_addParameter(GDMultipleInstructionMetadata* this, const char* type, const char* label, const char* optionalObjectType, bool parameterIsOptional);

GDMultipleInstructionMetadata* GDMultipleInstructionMetadata_useStandardParameters(GDMultipleInstructionMetadata* this, const char* type);
#define GDMultipleInstructionMetadata_new3 GDMultipleInstructionMetadata_new
#define GDMultipleInstructionMetadata_init3 GDMultipleInstructionMetadata_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDMultipleInstructionMetadata_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDMultipleInstructionMetadata_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_H_AFTER_STRUCT


#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDExpressionMetadata.h"
#endif
#if __has_include("org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h")
#include "org/allbinary/gdevelop/extensions/builtin/metadata/GDInstructionMetadata.h"
#endif


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDMULTIPLEINSTRUCTIONMETADATA_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
