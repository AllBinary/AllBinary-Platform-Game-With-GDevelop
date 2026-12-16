#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDEXPRESSION_H
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDEXPRESSION_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event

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

typedef struct GDExpression GDExpression;
struct GDExpression {
    const char* plainString;
};


GDExpression* GDExpression_new(const char* plainString);

void GDExpression_init(GDExpression* this, const char* plainString);

const char* GDExpression_toString(GDExpression* this);
#define GDExpression_new1 GDExpression_new
#define GDExpression_init1 GDExpression_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDExpression_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDExpression_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDEXPRESSION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDEXPRESSION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDEXPRESSION_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GDEVELOP_JSON_EVENT_GDEXPRESSION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
