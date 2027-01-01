#ifndef ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_H
#define ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_H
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
typedef struct GDWorldImage GDWorldImage;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/lang/System.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// CharacterSelector carousel. The selected item is distinct from the currently focused card. 
typedef struct GDCharacterSelector_Card GDCharacterSelector_Card;
typedef struct GDCharacterSelector GDCharacterSelector;
struct GDCharacterSelector {
    ArrayList* cards;
    const char** labels;
    int32_t* bounds;
    const char*** animations;
    int32_t focused;
    const char* selected;
    const char* lockedChoice;
    int64_t selectedFrame;
    int64_t lockedFrame;
    int64_t inputFrame;
};
extern const JavaRefs GDCharacterSelector_refs;

extern GDCharacterSelector* GDCharacterSelector_EMPTY;

GDCharacterSelector* GDCharacterSelector_new(const char** labels, int32_t* bounds, const char*** animations);

void GDCharacterSelector_init(GDCharacterSelector* this, const char** labels, int32_t* bounds, const char*** animations);

void GDCharacterSelector_reset(GDCharacterSelector* this);





bool GDCharacterSelector_process(GDCharacterSelector* this, GDInstruction* data, GDGameLayer* layer, const char* operation);

const char* GDCharacterSelector_selected(GDCharacterSelector* this);

const char* GDCharacterSelector_lockedChoice(GDCharacterSelector* this);

const char* GDCharacterSelector_focused(GDCharacterSelector* this);


void GDCharacterSelector_paint(GDCharacterSelector* this, Graphics* g, int32_t x, int32_t y);
#define GDCharacterSelector_new3 GDCharacterSelector_new
#define GDCharacterSelector_init3 GDCharacterSelector_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDCharacterSelector_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDCharacterSelector_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/lang/System.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDCHARACTERSELECTOR_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
