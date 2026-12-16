#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_H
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
typedef struct StringUtil StringUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDParameterMetadata GDParameterMetadata;
struct GDParameterMetadata {
    const char* type;
    const char* supplementaryInformation;
    bool optional;
    const char* description;
    bool codeOnly;
    const char* longDescription;
    const char* defaultValue;
    const char* name;
};


GDParameterMetadata* GDParameterMetadata_new(const char* type, const char* supplementaryInformation, bool optional, const char* description, bool codeOnly);

void GDParameterMetadata_init(GDParameterMetadata* this, const char* type, const char* supplementaryInformation, bool optional, const char* description, bool codeOnly);

GDParameterMetadata* GDParameterMetadata_setLongDescription(GDParameterMetadata* this, const char* longDescription);

GDParameterMetadata* GDParameterMetadata_setDefaultValue(GDParameterMetadata* this, const char* defaultValue);
#define GDParameterMetadata_new5 GDParameterMetadata_new
#define GDParameterMetadata_init5 GDParameterMetadata_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDParameterMetadata_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDParameterMetadata_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERMETADATA_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
