#ifndef ORG_ALLBINARY_GAME_CANVAS_GDQUESTUI_H
#define ORG_ALLBINARY_GAME_CANVAS_GDQUESTUI_H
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
typedef struct GDInstructionState GDInstructionState;
typedef struct GDInstruction GDInstruction;
typedef struct GDSettingsDialog GDSettingsDialog;
typedef struct Font Font;
typedef struct Graphics Graphics;
typedef struct GDGameLayer GDGameLayer;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/LinkedHashMap.h"
#include "java/lang/System.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Shared state of the objective, inventory and pause panels in a scene. 
typedef struct GDQuestUI_Task GDQuestUI_Task;
typedef struct GDQuestUI_Item GDQuestUI_Item;
typedef struct GDQuestUI_Panel GDQuestUI_Panel;
typedef struct GDQuestUI GDQuestUI;
struct GDQuestUI {
    LinkedHashMap* items;
    bool enabled;
};
extern const JavaRefs GDQuestUI_refs;


GDQuestUI* GDQuestUI_new(void);
void GDQuestUI_init(GDQuestUI* this);
#define GDQuestUI_new0 GDQuestUI_new
#define GDQuestUI_init0 GDQuestUI_init

GDQuestUI_Panel* GDQuestUI_panel(GDQuestUI* this, const char* type, const char* title, const char* inventory, int32_t w, int32_t h);

void GDQuestUI_reset(GDQuestUI* this);


bool GDQuestUI_process(GDQuestUI* this, GDInstruction* data, const char* instruction);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDQuestUI_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDQuestUI_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDQuestUI_Panel GDQuestUI_Panel;
struct GDQuestUI_Panel {
    GDQuestUI* ui;
    const char* type;
    const char* title;
    const char* inventory;
    int32_t width;
    int32_t height;
    LinkedHashMap* tasks;
    bool opened;
    bool interactive;
    int64_t closed;
    int64_t used;
    int64_t claimed;
    int64_t sampled;
    const char* banner;
    int64_t until;
    double previousScale;
    int32_t markerX;
    int32_t markerY;
    bool pointing;
};
extern const JavaRefs GDQuestUI_Panel_refs;

extern GDQuestUI_Panel* GDQuestUI_Panel_EMPTY;

GDQuestUI_Panel* GDQuestUI_Panel_new(GDQuestUI* ui, const char* type, const char* title, const char* inventory, int32_t width, int32_t height);
    
void GDQuestUI_Panel_init(GDQuestUI_Panel* this, GDQuestUI* ui, const char* type, const char* title, const char* inventory, int32_t width, int32_t height);
    
    
    
    
void GDQuestUI_Panel_paint(GDQuestUI_Panel* this, Graphics* graphics, int32_t x, int32_t y);
#define GDQuestUI_Panel_new6 GDQuestUI_Panel_new
#define GDQuestUI_Panel_init6 GDQuestUI_Panel_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDQuestUI_Panel_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDQuestUI_Panel_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDQUESTUI_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDQUESTUI_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDQUESTUI_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/LinkedHashMap.h"
#include "java/lang/System.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDQUESTUI_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
