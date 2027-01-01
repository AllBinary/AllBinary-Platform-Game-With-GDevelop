#ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_H
#define ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_H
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
typedef struct GDInstruction GDInstruction;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/io/IOException.h"
#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/util/HashSet.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Boolean.h"
#include "java/lang/StringBuilder.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Scene-local player for GDevelop's exported Yarn node arrays. Commands are data only. 
typedef struct GDDialogueTree GDDialogueTree;
struct GDDialogueTree {
    HashMap* branches;
    HashSet* visited;
    HashMap* flags;
    ArrayList* lines;
    ArrayList* choices;
    ArrayList* destinations;
    ArrayList* enabled;
    ArrayList* offsets;
    ArrayList* directives;
    HashMap* commands;
    int32_t nextDirective;
    const char* kind;
    const char* line;
    const char* command;
    const char* parameters;
    int32_t cursor;
    int32_t visible;
    int32_t selected;
    int64_t changed;
    int64_t called;
    int64_t waitUntil;
};
extern const JavaRefs GDDialogueTree_refs;


GDDialogueTree* GDDialogueTree_new(void);
void GDDialogueTree_init(GDDialogueTree* this);
#define GDDialogueTree_new0 GDDialogueTree_new
#define GDDialogueTree_init0 GDDialogueTree_init

void GDDialogueTree_registerMethod(const char* name, const char** chunks);

void GDDialogueTree_load(GDDialogueTree* this, const char* file);

void GDDialogueTree_read(GDDialogueTree* this, const char* data);



void GDDialogueTree_start(GDDialogueTree* this, const char* title, int64_t frame);


void GDDialogueTree_next(GDDialogueTree* this, int64_t frame);

int32_t GDDialogueTree_optionCount(GDDialogueTree* this);

const char* GDDialogueTree_option(GDDialogueTree* this, int32_t index);

const char* GDDialogueTree_expression(GDDialogueTree* this, const char* function, const char* argument);





bool GDDialogueTree_execute(GDDialogueTree* this, GDInstruction* instruction, const char* type, int64_t frame);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDDialogueTree_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDDialogueTree_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_H_AFTER_STRUCT

#include "java/io/IOException.h"
#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/util/HashSet.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Boolean.h"
#include "java/lang/StringBuilder.h"



#endif // ORG_ALLBINARY_GAME_CANVAS_GDDIALOGUETREE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
