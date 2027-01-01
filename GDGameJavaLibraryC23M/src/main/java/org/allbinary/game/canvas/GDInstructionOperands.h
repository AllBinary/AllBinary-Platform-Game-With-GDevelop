#ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_H
#define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_H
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
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct GDGlobals GDGlobals;
typedef struct GDInstructionState GDInstructionState;
typedef struct GDInstructionVariables GDInstructionVariables;
typedef struct GDDialogueBox GDDialogueBox;
typedef struct GDCharacterSelector GDCharacterSelector;
typedef struct GDShopDialog GDShopDialog;
typedef struct GDDirectories GDDirectories;
typedef struct GDFieldPath GDFieldPath;
typedef struct GDRecolorizer GDRecolorizer;
typedef struct GDInstruction GDInstruction;
typedef struct GDLinkedGrid GDLinkedGrid;
typedef struct GDWeaponHud GDWeaponHud;
typedef struct GDUpgradePicker GDUpgradePicker;
typedef struct FileSystem FileSystem;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDRichText GDRichText;
typedef struct SoftJoystickInterface SoftJoystickInterface;
typedef struct GDObject GDObject;
typedef struct GDUtil GDUtil;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/reflect/Array.h"
#include "java/text/NumberFormat.h"
#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Character.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#include "java/lang/StringBuilder.h"
#include "java/lang/Number.h"
#pragma pop_macro("C23_STRUCT_ONLY")
typedef struct GDRecolorizer_Hsl GDRecolorizer_Hsl;
typedef struct GDRecolorizer_Hsl GDRecolorizer_Hsl;
typedef struct GDRecolorizer_Hsl GDRecolorizer_Hsl;
typedef struct GDGlobals_Channel GDGlobals_Channel;
typedef struct GDGlobals_Channel GDGlobals_Channel;

// Resolve operands against the selected instance and the generated scene and game globals. 
typedef struct GDInstructionOperands_PositionFilter GDInstructionOperands_PositionFilter;
typedef struct GDInstructionOperands GDInstructionOperands;
struct GDInstructionOperands {
    GDSceneGlobals* scene;
    GDGlobals* game;
    GDInstructionState* state;
    GDInstructionVariables* variables;
    GDUtil* util;
    HashMap* arguments;
    ArrayList* selection;
    ArrayList* other;
    GDGameLayer** context;
    int32_t selected;
    int32_t nearestNode;
    int32_t* instanceFilters;
    bool pointerSource;
    const char* pointerSelection;
    ArrayList* countLayers;
    ArrayList* positionFilters;
    int32_t pointOffsetX;
    int32_t pointOffsetY;
};
extern const JavaRefs GDInstructionOperands_refs;

extern const char* GDInstructionOperands_GRID_NEIGHBORS;

GDInstructionOperands* GDInstructionOperands_new(GDSceneGlobals* scene, GDGlobals* game);

const char* GDInstructionOperands_cardColor(double id);

double GDInstructionOperands_cardId(GDInstructionOperands* this, GDGameLayer* layer, const char* behavior);

void GDInstructionOperands_setCardId(GDInstructionOperands* this, GDGameLayer* layer, const char* behavior, double id);

double GDInstructionOperands_cardNumber(double id, const char* member);

bool GDInstructionOperands_checkCard(GDInstructionOperands* this, GDGameLayer* layer, const char* type, const char* behavior, const char* expression);

GDGameLayer* GDInstructionOperands_sourceLayer(GDInstructionOperands* this, ArrayList* candidates);

void GDInstructionOperands_addPositionFilter(GDInstructionOperands* this, const char* target, bool horizontal, const char* op, const char* threshold, bool inverted);

int32_t GDInstructionOperands_pickedCount(GDInstructionOperands* this, const char* target, ArrayList* candidates);

int32_t GDInstructionOperands_countInstances(GDInstructionOperands* this, const char* target, bool picked);

void GDInstructionOperands_init(GDInstructionOperands* this, GDSceneGlobals* scene, GDGlobals* game);

void GDInstructionOperands_collect(GDInstructionOperands* this, const char* name, ArrayList* list);

bool GDInstructionOperands_copyGridFields(GDInstructionOperands* this, GDGameLayer* source, GDGameLayer* target, const char*** fields);

void GDInstructionOperands_collectScene(GDInstructionOperands* this, const char* name, ArrayList* list);

void* GDInstructionOperands_owner(GDInstructionOperands* this, const char* path);

const char* GDInstructionOperands_unquote(const char* value);

bool GDInstructionOperands_compare(double left, const char* op, double right);

double GDInstructionOperands_expressionProperty(GDInstructionOperands* this, GDObject* anyType, const char* name);


double GDInstructionOperands_edgeCoordinate(GDGameLayer* layer, const char* side);

double GDInstructionOperands_movingCenter(GDGameLayer* layer, bool horizontal);

double GDInstructionOperands_distanceToClosestEdge(GDGameLayer* center, GDGameLayer* moving);


double GDInstructionOperands_property(GDObject* anyType, const char* name);

int32_t GDInstructionOperands_operator(const char* expression, const char* operators);




const char* GDInstructionOperands_stringValue(void* value);


int32_t GDInstructionOperands_channel(double hue, double saturation, double lightness, int32_t offset);




const char* GDInstructionOperands_structurePath(GDInstructionOperands* this, const char* raw);





const char* GDInstructionOperands_text(GDInstructionOperands* this, const char* value);

double GDInstructionOperands_numericVariable(GDInstructionOperands* this, void* scope, const char* path);

double GDInstructionOperands_behaviorValue(GDInstructionOperands* this, GDGameLayer* layer, const char* function, const char* argument);



double GDInstructionOperands_number(GDInstructionOperands* this, const char* value);
#define GDInstructionOperands_new2 GDInstructionOperands_new
#define GDInstructionOperands_init2 GDInstructionOperands_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionOperands_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionOperands_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_H_AFTER_STRUCT

#include "java/lang/reflect/Array.h"
#include "java/text/NumberFormat.h"
#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Character.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#include "java/lang/StringBuilder.h"
#include "java/lang/Number.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layout/GDUtil.h")
#include "org/allbinary/game/layout/GDUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#endif

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONOPERANDS_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
