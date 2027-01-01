#ifndef ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_H
#define ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_H
// Generated Code Do Not Modify
// package org.allbinary.game.layer

#include <ctype.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include "allbinary_java.h"
typedef struct GDGameLayer GDGameLayer;
typedef struct Graphics Graphics;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Text properties used by BBText and label-effect events. 
typedef struct GDRichText_Renderer GDRichText_Renderer;
typedef struct GDRichText GDRichText;
struct GDRichText {
    bool markup;
    const char* family;
    const char* align;
    int32_t size;
    double fontScale;
    double fontPixels;
    double naturalWrap;
    int32_t wrap;
    int32_t color;
    int32_t outline;
    int32_t outlineWidth;
    bool shadow;
    int32_t shadowColor;
    int32_t distance;
    double direction;
    int32_t drawnLines;
    int32_t drawnStyles;
};
extern const JavaRefs GDRichText_refs;

extern GDRichText* GDRichText_NONE;

GDRichText* GDRichText_new(void);
void GDRichText_init(GDRichText* this);
#define GDRichText_new0 GDRichText_new
#define GDRichText_init0 GDRichText_init

void GDRichText_install(GDRichText_Renderer* renderer);

void GDRichText_refreshDimensions(GDRichText* this);

void GDRichText_configure(GDRichText* this, const char* font, const char* alignment, int32_t fontSize, int32_t color, int32_t width);

void GDRichText_configureOutlined(GDRichText* this, const char* alignment, int32_t fontSize, int32_t color, int32_t width, const char* strokeColor, int32_t strokeWidth);

int32_t GDRichText_rgb(const char* value);

bool GDRichText_paint(GDRichText* this, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRichText_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRichText_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDRichText_Renderer GDRichText_Renderer;
struct GDRichText_Renderer {
    char unused;
};
extern const JavaRefs GDRichText_Renderer_refs;


GDRichText_Renderer* GDRichText_Renderer_new(void);
void GDRichText_Renderer_init(GDRichText_Renderer* this);
#define GDRichText_Renderer_new0 GDRichText_Renderer_new
#define GDRichText_Renderer_init0 GDRichText_Renderer_init
    
bool GDRichText_Renderer_paint(GDRichText_Renderer* this, GDRichText* style, Graphics* graphics, GDGameLayer* layer, int32_t x, int32_t y);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDRichText_Renderer_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDRichText_Renderer_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_H_AFTER_STRUCT

#include "java/lang/Integer.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDRICHTEXT_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
