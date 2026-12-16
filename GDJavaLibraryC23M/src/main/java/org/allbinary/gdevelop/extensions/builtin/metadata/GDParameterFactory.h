#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_H
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_H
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
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDParameterFactory GDParameterFactory;
struct GDParameterFactory {
    const char* OBJECT;
    const char* OBJECT_PTR;
    const char* OBJECT_LIST;
    const char* OBJECT_LIST_WITHOUT_PICKING;
    const char* BEHAVIOR;
    const char* NUMBER;
    const char* EXPRESSION;
    const char* CAMERA;
    const char* FORCE_MULTIPLIER;
    const char* STRING;
    const char* LAYER;
    const char* COLOR;
    const char* FILE;
    const char* JOY_AXIS;
    const char* STRING_WITH_SELECTOR;
    const char* SCENE_NAME;
    const char* OBJECT_POINT_NAME;
    const char* OBJECT_ANIMATION_NAME;
    const char* VARIABLE;
    const char* OBJECT_VAR;
    const char* GLOBAL_VAR;
    const char* SCENE_VAR;
    const char* RELATIONAL_OPERATOR;
    const char* OPERATOR;
    const char* TRUE_OR_FALSE;
    const char* YES_OR_NO;
};


GDParameterFactory* GDParameterFactory_new(void);
void GDParameterFactory_init(GDParameterFactory* this);

GDParameterFactory* GDParameterFactory_getInstance(void);

const char* GDParameterFactory_get(GDParameterFactory* this, const char* parameterType);

bool GDParameterFactory_isObject(GDParameterFactory* this, const char* parameterType);

bool GDParameterFactory_isBehavior(GDParameterFactory* this, const char* parameterType);

bool GDParameterFactory_isExpression(GDParameterFactory* this, const char* type, const char* parameterType);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDParameterFactory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDParameterFactory_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GDEVELOP_EXTENSIONS_BUILTIN_METADATA_GDPARAMETERFACTORY_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
