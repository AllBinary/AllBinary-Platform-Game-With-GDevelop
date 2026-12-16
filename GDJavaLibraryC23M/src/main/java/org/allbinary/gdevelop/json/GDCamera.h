#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDCAMERA_H
#define ORG_ALLBINARY_GDEVELOP_JSON_GDCAMERA_H
/*
 * 
 * GDevelop to AllBinary Core 
 * Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights 
 * reserved. This project is released under the MIT License.  
 */
// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDProjectStrings GDProjectStrings;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDCamera GDCamera;
struct GDCamera {
    bool defaultSize;
    bool defaultViewport;
    double x1;
    double y1;
    double x2;
    double y2;
    double width;
    double height;
};


GDCamera* GDCamera_new(JSONObject* jsonObject);

void GDCamera_init(GDCamera* this, JSONObject* jsonObject);
#define GDCamera_new1 GDCamera_new
#define GDCamera_init1 GDCamera_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDCamera_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDCamera_register(void);


#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDCAMERA_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GDEVELOP_JSON_GDCAMERA_H_AFTER_STRUCT
#define ORG_ALLBINARY_GDEVELOP_JSON_GDCAMERA_H_AFTER_STRUCT




#endif // ORG_ALLBINARY_GDEVELOP_JSON_GDCAMERA_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
