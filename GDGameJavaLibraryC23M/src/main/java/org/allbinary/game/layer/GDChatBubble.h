#ifndef ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_H
#define ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_H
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
typedef struct GDRichText GDRichText;
typedef struct GDGameLayer GDGameLayer;
typedef struct Font Font;
typedef struct Graphics Graphics;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// Screen-space speech bubble with a multiline label and optional name tag. 
typedef struct GDChatBubble GDChatBubble;
struct GDChatBubble {
    int32_t background;
    int32_t tag;
    const char* message;
    const char* title;
    const char** lines;
    int32_t x;
    int32_t y;
    int32_t width;
    int32_t height;
    GDRichText* style;
    GDRichText* nameStyle;
    GDGameLayer** nameLayers;
    int32_t* pixels;
    int32_t* heading;
};
extern const JavaRefs GDChatBubble_refs;

extern GDChatBubble* GDChatBubble_NONE;

GDChatBubble* GDChatBubble_new(const char* background, const char* tag);

void GDChatBubble_init(GDChatBubble* this, const char* background, const char* tag);

void GDChatBubble_update(GDChatBubble* this, int32_t x, int32_t y, const char* message, const char* title);

void GDChatBubble_nameLayer(GDChatBubble* this, GDGameLayer* layer);

void GDChatBubble_paint(GDChatBubble* this, Graphics* graphics, GDGameLayer* layer);

#define GDChatBubble_new2 GDChatBubble_new
#define GDChatBubble_init2 GDChatBubble_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDChatBubble_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDChatBubble_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_H_AFTER_STRUCT


#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


#endif // ORG_ALLBINARY_GAME_LAYER_GDCHATBUBBLE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
