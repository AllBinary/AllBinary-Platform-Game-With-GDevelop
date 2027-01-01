#ifndef ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_H
#define ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_H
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
typedef struct Graphics Graphics;
typedef struct Image Image;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/System.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Unscaled single-frame scene images, projected around the sprite center. 
typedef struct GDWorldImage_Source GDWorldImage_Source;
typedef struct GDWorldImage GDWorldImage;
struct GDWorldImage {
    Image* source;
    int32_t width;
    int32_t height;
    int32_t* original;
    bool suppliedFrame;
    int32_t* rotated;
    int32_t lastWidth;
    int32_t lastHeight;
    int32_t lastAngle;
    int32_t* panelPixels;
    int32_t panelWidth;
    int32_t panelHeight;
    int32_t* panelBorders;
    bool tiledPanel;
    int32_t lastAlpha;
    Image** translucent;
    Image** repeated;
    int32_t lastTint;
};
extern const JavaRefs GDWorldImage_refs;


GDWorldImage* GDWorldImage_new(const char* resource);

void GDWorldImage_setFrame(GDWorldImage* this, int32_t* pixels);

void GDWorldImage_install(GDWorldImage_Source* loader);

Image* GDWorldImage_load(const char* resource);

void GDWorldImage_init(GDWorldImage* this, const char* resource);

Image* GDWorldImage_getSource(GDWorldImage* this);

GDWorldImage* GDWorldImage_new1(Image* image);
void GDWorldImage_init1(GDWorldImage* this, Image* image);

GDWorldImage* GDWorldImage_filter(GDWorldImage* this, const char* type, int32_t amount, int32_t color);


void GDWorldImage_panel(GDWorldImage* this, Graphics* graphics, int32_t x, int32_t y, int32_t w, int32_t h, int32_t* borders, bool tiled);



void GDWorldImage_tile(GDWorldImage* this, Graphics* graphics, int32_t x, int32_t y, int32_t w, int32_t h, int32_t offsetX, int32_t offsetY, int32_t opacity);

void GDWorldImage_region(GDWorldImage* this, Graphics* graphics, int32_t x, int32_t y, int32_t maskX, int32_t maskY, int32_t maskWidth, int32_t maskHeight);


void GDWorldImage_draw7(GDWorldImage* this, Graphics* graphics, int32_t x, int32_t y, int32_t angle, int32_t w, int32_t h);

void GDWorldImage_draw8(GDWorldImage* this, Graphics* graphics, int32_t x, int32_t y, int32_t angle, int32_t w, int32_t h, int32_t tint);
#define GDWorldImage_draw(...) JAVA_OVERLOADED(GDWorldImage_draw, __VA_ARGS__)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDWorldImage_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDWorldImage_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDWorldImage_Source GDWorldImage_Source;
struct GDWorldImage_Source {
    char unused;
};
extern const JavaRefs GDWorldImage_Source_refs;


GDWorldImage_Source* GDWorldImage_Source_new(void);
void GDWorldImage_Source_init(GDWorldImage_Source* this);
#define GDWorldImage_Source_new0 GDWorldImage_Source_new
#define GDWorldImage_Source_init0 GDWorldImage_Source_init
    
Image* GDWorldImage_Source_load(GDWorldImage_Source* this, const char* resource);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDWorldImage_Source_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDWorldImage_Source_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_H_AFTER_STRUCT

#include "java/lang/System.h"

#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif

#if __has_include("javax/microedition/lcdui/Image.h")
#include "javax/microedition/lcdui/Image.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYER_GDWORLDIMAGE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
