#ifndef ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_H
#define ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_H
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
typedef struct GDWorldImage GDWorldImage;
typedef struct GDGameLayer GDGameLayer;
typedef struct Image Image;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/HashMap.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// A single optional animation binding per live layer. 
typedef struct GDSkeletalSprite_Factory GDSkeletalSprite_Factory;
typedef struct GDSkeletalSprite_Texture GDSkeletalSprite_Texture;
typedef struct GDSkeletalSprite GDSkeletalSprite;
struct GDSkeletalSprite {
    double fractionalMillis;
    float horizontalAnchor;
    float verticalAnchor;
};
extern const JavaRefs GDSkeletalSprite_refs;

extern GDSkeletalSprite* GDSkeletalSprite_EMPTY;

GDSkeletalSprite* GDSkeletalSprite_new(void);
void GDSkeletalSprite_init(GDSkeletalSprite* this);
#define GDSkeletalSprite_new0 GDSkeletalSprite_new
#define GDSkeletalSprite_init0 GDSkeletalSprite_init

int32_t GDSkeletalSprite_offsetX(GDSkeletalSprite* this, int32_t width);

int32_t GDSkeletalSprite_offsetY(GDSkeletalSprite* this, int32_t height);

int64_t GDSkeletalSprite_scaledMillis(GDSkeletalSprite* this, int64_t elapsed, float speed);

void GDSkeletalSprite_registerMethod(const char* key, GDSkeletalSprite_Factory* factory);

void GDSkeletalSprite_update(GDGameLayer* layer, const char* key, int64_t millis);

void GDSkeletalSprite_setMixDuration(GDSkeletalSprite* this, float seconds);

int32_t* GDSkeletalSprite_advance(GDSkeletalSprite* this, const char* clip, int64_t millis);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSkeletalSprite_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSkeletalSprite_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSkeletalSprite_Factory GDSkeletalSprite_Factory;
struct GDSkeletalSprite_Factory {
    char unused;
};
extern const JavaRefs GDSkeletalSprite_Factory_refs;


GDSkeletalSprite_Factory* GDSkeletalSprite_Factory_new(void);
void GDSkeletalSprite_Factory_init(GDSkeletalSprite_Factory* this);
#define GDSkeletalSprite_Factory_new0 GDSkeletalSprite_Factory_new
#define GDSkeletalSprite_Factory_init0 GDSkeletalSprite_Factory_init
    
GDSkeletalSprite* GDSkeletalSprite_Factory_create(GDSkeletalSprite_Factory* this, int32_t width, int32_t height);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSkeletalSprite_Factory_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSkeletalSprite_Factory_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDSkeletalSprite_Texture GDSkeletalSprite_Texture;
struct GDSkeletalSprite_Texture {
    int32_t width;
    int32_t height;
    int32_t* pixels;
};
extern const JavaRefs GDSkeletalSprite_Texture_refs;


GDSkeletalSprite_Texture* GDSkeletalSprite_Texture_new(const char* asset);
    
void GDSkeletalSprite_Texture_init(GDSkeletalSprite_Texture* this, const char* asset);
#define GDSkeletalSprite_Texture_new1 GDSkeletalSprite_Texture_new
#define GDSkeletalSprite_Texture_init1 GDSkeletalSprite_Texture_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSkeletalSprite_Texture_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSkeletalSprite_Texture_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_H_AFTER_STRUCT

#include "java/util/HashMap.h"



#endif // ORG_ALLBINARY_GAME_LAYER_GDSKELETALSPRITE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
