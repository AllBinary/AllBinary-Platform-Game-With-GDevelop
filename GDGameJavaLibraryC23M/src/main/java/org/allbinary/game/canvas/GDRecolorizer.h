#ifndef ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_H
#define ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_H
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDInstructionOperands GDInstructionOperands;
typedef struct Image Image;
typedef struct GDWorldImage GDWorldImage;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/HashMap.h"
#include "java/lang/System.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Recolor each source texture independently. Later matches take precedence, without changing the shared asset. 
typedef struct GDRecolorizer_Hsl GDRecolorizer_Hsl;
typedef struct GDRecolorizer_Rule GDRecolorizer_Rule;
typedef struct GDRecolorizer GDRecolorizer;
struct GDRecolorizer {
    GDRecolorizer_Rule** rules;
    GDWorldImage*** sources;
    HashMap* rendered;
};
extern const JavaRefs GDRecolorizer_refs;

extern GDRecolorizer* GDRecolorizer_EMPTY;

GDRecolorizer* GDRecolorizer_new(void);

void GDRecolorizer_init(GDRecolorizer* this);

GDRecolorizer* GDRecolorizer_new3(GDRecolorizer* previous, GDWorldImage*** sources, GDRecolorizer_Rule* rule);
void GDRecolorizer_init3(GDRecolorizer* this, GDRecolorizer* previous, GDWorldImage*** sources, GDRecolorizer_Rule* rule);

void GDRecolorizer_apply(int32_t* pixels, GDRecolorizer_Rule** rules);

GDWorldImage* GDRecolorizer_frame(GDRecolorizer* this, int32_t animation, int32_t frame);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRecolorizer_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRecolorizer_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDRecolorizer_Hsl GDRecolorizer_Hsl;
struct GDRecolorizer_Hsl {
    double hue;
    double saturation;
    double lightness;
};
extern const JavaRefs GDRecolorizer_Hsl_refs;


GDRecolorizer_Hsl* GDRecolorizer_Hsl_new(int32_t color);
    
void GDRecolorizer_Hsl_init(GDRecolorizer_Hsl* this, int32_t color);
    
void GDRecolorizer_Hsl_set(GDRecolorizer_Hsl* this, int32_t color);
#define GDRecolorizer_Hsl_new1 GDRecolorizer_Hsl_new
#define GDRecolorizer_Hsl_init1 GDRecolorizer_Hsl_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRecolorizer_Hsl_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRecolorizer_Hsl_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDRecolorizer_Rule GDRecolorizer_Rule;
struct GDRecolorizer_Rule {
    GDRecolorizer_Hsl* from;
    GDRecolorizer_Hsl* to;
    double hueScope;
    double saturationScope;
    double lightnessScope;
};
extern const JavaRefs GDRecolorizer_Rule_refs;


GDRecolorizer_Rule* GDRecolorizer_Rule_new(int32_t from, int32_t to, double hue, double saturation, double lightness);
    
void GDRecolorizer_Rule_init(GDRecolorizer_Rule* this, int32_t from, int32_t to, double hue, double saturation, double lightness);
    
    
    
bool GDRecolorizer_Rule_matches(GDRecolorizer_Rule* this, GDRecolorizer_Hsl* pixel);
    
int32_t GDRecolorizer_Rule_rgb(GDRecolorizer_Rule* this, GDRecolorizer_Hsl* pixel);
#define GDRecolorizer_Rule_new5 GDRecolorizer_Rule_new
#define GDRecolorizer_Rule_init5 GDRecolorizer_Rule_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRecolorizer_Rule_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRecolorizer_Rule_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_H_AFTER_STRUCT

#include "java/util/HashMap.h"
#include "java/lang/System.h"

#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif

#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDRECOLORIZER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
