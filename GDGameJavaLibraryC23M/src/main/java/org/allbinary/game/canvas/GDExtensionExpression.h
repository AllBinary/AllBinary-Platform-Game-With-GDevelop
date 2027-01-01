#ifndef ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONEXPRESSION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONEXPRESSION_H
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
typedef struct GDGlobals GDGlobals;
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct GDInstruction GDInstruction;
typedef struct GDExtensionObjectList GDExtensionObjectList;
typedef struct GDInstructionVariables GDInstructionVariables;
typedef struct GDInstructionOperands GDInstructionOperands;
typedef struct GDShadowClones GDShadowClones;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDRichText GDRichText;
typedef struct GDPrimitiveDrawing GDPrimitiveDrawing;
typedef struct BasicColorFactory BasicColorFactory;
typedef struct GDNode GDNode;
typedef struct BasicArrayList BasicArrayList;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/reflect/Array.h"
#include "java/util/ArrayList.h"
#include "java/util/Arrays.h"
#include "java/util/HashMap.h"
#include "java/util/Map.h"
#include "org/allbinary/game/layout/GDNode.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#include "java/lang/StringBuilder.h"
#include "java/lang/Number.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// Event-based extension wrapper with a fresh parameter and object scope on every invocation. 
typedef struct GDExtensionExpression_Frame GDExtensionExpression_Frame;
typedef struct GDExtensionExpression GDExtensionExpression;
struct GDExtensionExpression {
    GDNode base;
    GDGlobals* game;
    void* registry;
    const char** names;
    void* result;
};
extern const JavaRefs GDExtensionExpression_refs;


GDExtensionExpression* GDExtensionExpression_new(int32_t id, GDGlobals* game, void* registry, const char** names);

void GDExtensionExpression_init(GDExtensionExpression* this, int32_t id, GDGlobals* game, void* registry, const char** names);

bool (GDExtensionExpression_processExtensionParams)(GDExtensionExpression* this, void** objects, int32_t* ints, int64_t* longs, float* floats);

void GDExtensionExpression_applyTo(GDExtensionExpression* this, GDInstruction* caller, GDGameLayer* layer, const char*** defaults);

bool GDExtensionExpression_processBehavior(GDExtensionExpression* this, GDSceneGlobals* scene, const char** params, const char** types, int32_t index, GDGameLayer** picks, GDExtensionObjectList** factories);



void GDExtensionExpression_initializeBehavior(GDExtensionExpression* this, BasicArrayList* layers, const char* behavior, const char*** defaults);

void GDExtensionExpression_stepBehavior(GDExtensionExpression* this, BasicArrayList* layers, const char* behavior, const char*** defaults);

const char* GDExtensionExpression_operatorGetter(GDExtensionExpression* this);

bool GDExtensionExpression_numericParameter(GDExtensionExpression* this, int32_t position);

void GDExtensionExpression_evaluate(GDExtensionExpression* this, GDExtensionExpression_Frame* frame);

void* GDExtensionExpression_getReturnValue(GDExtensionExpression* this);
#define GDExtensionExpression_processExtensionParams(java_this, a1, a2, a3, a4) _Generic((a1), void**: (GDExtensionExpression_processExtensionParams)((java_this), _Generic((a1), void**: (a1), default: (void**) 0), a2, a3, a4), default: GDNode_processExtensionParams((void*) (java_this), _Generic((a1), void**: 0, default: (a1)), a2, a3, a4))
#define GDExtensionExpression_new4 GDExtensionExpression_new
#define GDExtensionExpression_init4 GDExtensionExpression_init
#ifndef GDExtensionExpression_reset
#define GDExtensionExpression_reset GDNode_reset
#endif
#ifndef GDExtensionExpression_process
#define GDExtensionExpression_process GDNode_process
#endif
#ifndef GDExtensionExpression_processStats
#define GDExtensionExpression_processStats GDNode_processStats
#endif
#ifndef GDExtensionExpression_processStatsE
#define GDExtensionExpression_processStatsE GDNode_processStatsE
#endif
#ifndef GDExtensionExpression_processReleased
#define GDExtensionExpression_processReleased GDNode_processReleased
#endif
#ifndef GDExtensionExpression_processReleasedStats
#define GDExtensionExpression_processReleasedStats GDNode_processReleasedStats
#endif
#ifndef GDExtensionExpression_processGameKey
#define GDExtensionExpression_processGameKey GDNode_processGameKey
#endif
#ifndef GDExtensionExpression_processReleased
#define GDExtensionExpression_processReleased GDNode_processReleased
#endif
#ifndef GDExtensionExpression_processKeyAsInteger
#define GDExtensionExpression_processKeyAsInteger GDNode_processKeyAsInteger
#endif
#ifndef GDExtensionExpression_processReleased
#define GDExtensionExpression_processReleased GDNode_processReleased
#endif
#ifndef GDExtensionExpression_processMotion
#define GDExtensionExpression_processMotion GDNode_processMotion
#endif
#ifndef GDExtensionExpression_processScrolling
#define GDExtensionExpression_processScrolling GDNode_processScrolling
#endif
#ifndef GDExtensionExpression_processMotionStats
#define GDExtensionExpression_processMotionStats GDNode_processMotionStats
#endif
#ifndef GDExtensionExpression_processIndex
#define GDExtensionExpression_processIndex GDNode_processIndex
#endif
#ifndef GDExtensionExpression_processIndexStats
#define GDExtensionExpression_processIndexStats GDNode_processIndexStats
#endif
#ifndef GDExtensionExpression_processEnd
#define GDExtensionExpression_processEnd GDNode_processEnd
#endif
#ifndef GDExtensionExpression_processIndexEnd
#define GDExtensionExpression_processIndexEnd GDNode_processIndexEnd
#endif
#ifndef GDExtensionExpression_processEndStats
#define GDExtensionExpression_processEndStats GDNode_processEndStats
#endif
#ifndef GDExtensionExpression_processCreate
#define GDExtensionExpression_processCreate GDNode_processCreate
#endif
#ifndef GDExtensionExpression_processCreateWithGDObject
#define GDExtensionExpression_processCreateWithGDObject GDNode_processCreateWithGDObject
#endif
#ifndef GDExtensionExpression_processCreateByName
#define GDExtensionExpression_processCreateByName GDNode_processCreateByName
#endif
#ifndef GDExtensionExpression_processCreateGD
#define GDExtensionExpression_processCreateGD GDNode_processCreateGD
#endif
#ifndef GDExtensionExpression_processCreateStats
#define GDExtensionExpression_processCreateStats GDNode_processCreateStats
#endif
#ifndef GDExtensionExpression_processReleasedStats
#define GDExtensionExpression_processReleasedStats GDNode_processReleasedStats
#endif
#ifndef GDExtensionExpression_processGD
#define GDExtensionExpression_processGD GDNode_processGD
#endif
#ifndef GDExtensionExpression_processGDStats
#define GDExtensionExpression_processGDStats GDNode_processGDStats
#endif
#ifndef GDExtensionExpression_processGDGameLayer
#define GDExtensionExpression_processGDGameLayer GDNode_processGDGameLayer
#endif
#ifndef GDExtensionExpression_processGDObject
#define GDExtensionExpression_processGDObject GDNode_processGDObject
#endif
#ifndef GDExtensionExpression_processSub
#define GDExtensionExpression_processSub GDNode_processSub
#endif
#ifndef GDExtensionExpression_processMotionSub
#define GDExtensionExpression_processMotionSub GDNode_processMotionSub
#endif
#ifndef GDExtensionExpression_processArraySub
#define GDExtensionExpression_processArraySub GDNode_processArraySub
#endif
#ifndef GDExtensionExpression_processC
#define GDExtensionExpression_processC GDNode_processC
#endif
#ifndef GDExtensionExpression_getName
#define GDExtensionExpression_getName GDNode_getName
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDExtensionExpression_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDExtensionExpression_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#endif
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDExtensionExpression_Frame GDExtensionExpression_Frame;
struct GDExtensionExpression_Frame {
    GDInstructionOperands base;
    HashMap* groups;
    HashMap* factories;
    int32_t iterationCount;
    double result;
    void* returned;
    bool hasReturn;
    bool receiverDeleted;
    void* registry;
    const char* extension;
    const char* behaviorType;
    int32_t opacity;
    int32_t outlineOpacity;
    int32_t outlineWidth;
    const char* fillColor;
    const char* outlineColor;
};
extern const JavaRefs GDExtensionExpression_Frame_refs;


GDExtensionExpression_Frame* GDExtensionExpression_Frame_new(GDSceneGlobals* scene, GDGlobals* game, void* registry);
    
bool GDExtensionExpression_Frame_canContinue(GDExtensionExpression_Frame* this);
    
int32_t GDExtensionExpression_Frame_repetitions(GDExtensionExpression_Frame* this, const char* expression);
    
    
void GDExtensionExpression_Frame_init(GDExtensionExpression_Frame* this, GDSceneGlobals* scene, GDGlobals* game, void* registry);
    
void GDExtensionExpression_Frame_bind(GDExtensionExpression_Frame* this, const char* name, void* value);
    
ArrayList* GDExtensionExpression_Frame_layers(GDExtensionExpression_Frame* this, const char* name);
    
ArrayList* GDExtensionExpression_Frame_snapshot(GDExtensionExpression_Frame* this, const char* name);
    
void GDExtensionExpression_Frame_select(GDExtensionExpression_Frame* this, const char* name, GDGameLayer* layer);
    
void GDExtensionExpression_Frame_collect(GDExtensionExpression_Frame* this, const char* name, ArrayList* list);
    
int32_t GDExtensionExpression_Frame_countInstances(GDExtensionExpression_Frame* this, const char* name, bool picked);
    
ArrayList* GDExtensionExpression_Frame_childKeys(GDExtensionExpression_Frame* this, const char* source);
    
void GDExtensionExpression_Frame_bindChild(GDExtensionExpression_Frame* this, const char* source, const char* key, const char* keyName, const char* valueName);
    
void GDExtensionExpression_Frame_animateClones(GDExtensionExpression_Frame* this);
    
void GDExtensionExpression_Frame_snapPointyGrid(GDExtensionExpression_Frame* this);
    
void GDExtensionExpression_Frame_setNoiseFrequency(GDExtensionExpression_Frame* this);
    
void GDExtensionExpression_Frame_readNoiseFrequency(GDExtensionExpression_Frame* this);
    
void GDExtensionExpression_Frame_assign4(GDExtensionExpression_Frame* this, const char* path, const char* op, const char* source);
    
    
bool GDExtensionExpression_Frame_firstStep(GDExtensionExpression_Frame* this, const char* event);
    
    
    
bool GDExtensionExpression_Frame_condition(GDExtensionExpression_Frame* this, const char* type, bool inverted, const char** parameters);
    
    
    
    
    
    
    
void GDExtensionExpression_Frame_defaultValue(GDExtensionExpression_Frame* this, const char* key, const char* type, const char* value);
    
    
    
    
const char* GDExtensionExpression_Frame_text(GDExtensionExpression_Frame* this, const char* value);
    
    
double GDExtensionExpression_Frame_number(GDExtensionExpression_Frame* this, const char* source);
    
    
    
    
void GDExtensionExpression_Frame_action(GDExtensionExpression_Frame* this, const char* type, bool inverted, const char** parameters);
    
void GDExtensionExpression_Frame_setResult(GDExtensionExpression_Frame* this, const char* expression);
#define GDExtensionExpression_Frame_assign(...) JAVA_OVERLOADED(GDExtensionExpression_Frame_assign, __VA_ARGS__)
#define GDExtensionExpression_Frame_new3 GDExtensionExpression_Frame_new
#define GDExtensionExpression_Frame_init3 GDExtensionExpression_Frame_init
#ifndef GDExtensionExpression_Frame_cardColor
#define GDExtensionExpression_Frame_cardColor GDInstructionOperands_cardColor
#endif
#ifndef GDExtensionExpression_Frame_cardId
#define GDExtensionExpression_Frame_cardId GDInstructionOperands_cardId
#endif
#ifndef GDExtensionExpression_Frame_setCardId
#define GDExtensionExpression_Frame_setCardId GDInstructionOperands_setCardId
#endif
#ifndef GDExtensionExpression_Frame_cardNumber
#define GDExtensionExpression_Frame_cardNumber GDInstructionOperands_cardNumber
#endif
#ifndef GDExtensionExpression_Frame_checkCard
#define GDExtensionExpression_Frame_checkCard GDInstructionOperands_checkCard
#endif
#ifndef GDExtensionExpression_Frame_sourceLayer
#define GDExtensionExpression_Frame_sourceLayer GDInstructionOperands_sourceLayer
#endif
#ifndef GDExtensionExpression_Frame_addPositionFilter
#define GDExtensionExpression_Frame_addPositionFilter GDInstructionOperands_addPositionFilter
#endif
#ifndef GDExtensionExpression_Frame_pickedCount
#define GDExtensionExpression_Frame_pickedCount GDInstructionOperands_pickedCount
#endif
#ifndef GDExtensionExpression_Frame_copyGridFields
#define GDExtensionExpression_Frame_copyGridFields GDInstructionOperands_copyGridFields
#endif
#ifndef GDExtensionExpression_Frame_collectScene
#define GDExtensionExpression_Frame_collectScene GDInstructionOperands_collectScene
#endif
#ifndef GDExtensionExpression_Frame_owner
#define GDExtensionExpression_Frame_owner GDInstructionOperands_owner
#endif
#ifndef GDExtensionExpression_Frame_unquote
#define GDExtensionExpression_Frame_unquote GDInstructionOperands_unquote
#endif
#ifndef GDExtensionExpression_Frame_compare
#define GDExtensionExpression_Frame_compare GDInstructionOperands_compare
#endif
#ifndef GDExtensionExpression_Frame_expressionProperty
#define GDExtensionExpression_Frame_expressionProperty GDInstructionOperands_expressionProperty
#endif
#ifndef GDExtensionExpression_Frame_halfExtent
#define GDExtensionExpression_Frame_halfExtent GDInstructionOperands_halfExtent
#endif
#ifndef GDExtensionExpression_Frame_edgeCoordinate
#define GDExtensionExpression_Frame_edgeCoordinate GDInstructionOperands_edgeCoordinate
#endif
#ifndef GDExtensionExpression_Frame_movingCenter
#define GDExtensionExpression_Frame_movingCenter GDInstructionOperands_movingCenter
#endif
#ifndef GDExtensionExpression_Frame_distanceToClosestEdge
#define GDExtensionExpression_Frame_distanceToClosestEdge GDInstructionOperands_distanceToClosestEdge
#endif
#ifndef GDExtensionExpression_Frame_rectangleObjects
#define GDExtensionExpression_Frame_rectangleObjects GDInstructionOperands_rectangleObjects
#endif
#ifndef GDExtensionExpression_Frame_operator
#define GDExtensionExpression_Frame_operator GDInstructionOperands_operator
#endif
#ifndef GDExtensionExpression_Frame_term
#define GDExtensionExpression_Frame_term GDInstructionOperands_term
#endif
#ifndef GDExtensionExpression_Frame_path
#define GDExtensionExpression_Frame_path GDInstructionOperands_path
#endif
#ifndef GDExtensionExpression_Frame_scope
#define GDExtensionExpression_Frame_scope GDInstructionOperands_scope
#endif
#ifndef GDExtensionExpression_Frame_stringValue
#define GDExtensionExpression_Frame_stringValue GDInstructionOperands_stringValue
#endif
#ifndef GDExtensionExpression_Frame_variableText
#define GDExtensionExpression_Frame_variableText GDInstructionOperands_variableText
#endif
#ifndef GDExtensionExpression_Frame_channel
#define GDExtensionExpression_Frame_channel GDInstructionOperands_channel
#endif
#ifndef GDExtensionExpression_Frame_rgbMean
#define GDExtensionExpression_Frame_rgbMean GDInstructionOperands_rgbMean
#endif
#ifndef GDExtensionExpression_Frame_hslToRgb
#define GDExtensionExpression_Frame_hslToRgb GDInstructionOperands_hslToRgb
#endif
#ifndef GDExtensionExpression_Frame_cameraLayer
#define GDExtensionExpression_Frame_cameraLayer GDInstructionOperands_cameraLayer
#endif
#ifndef GDExtensionExpression_Frame_structurePath
#define GDExtensionExpression_Frame_structurePath GDInstructionOperands_structurePath
#endif
#ifndef GDExtensionExpression_Frame_objectText
#define GDExtensionExpression_Frame_objectText GDInstructionOperands_objectText
#endif
#ifndef GDExtensionExpression_Frame_choose
#define GDExtensionExpression_Frame_choose GDInstructionOperands_choose
#endif
#ifndef GDExtensionExpression_Frame_parseChoice
#define GDExtensionExpression_Frame_parseChoice GDInstructionOperands_parseChoice
#endif
#ifndef GDExtensionExpression_Frame_digits
#define GDExtensionExpression_Frame_digits GDInstructionOperands_digits
#endif
#ifndef GDExtensionExpression_Frame_numericVariable
#define GDExtensionExpression_Frame_numericVariable GDInstructionOperands_numericVariable
#endif
#ifndef GDExtensionExpression_Frame_behaviorValue
#define GDExtensionExpression_Frame_behaviorValue GDInstructionOperands_behaviorValue
#endif
#ifndef GDExtensionExpression_Frame_groupCenter
#define GDExtensionExpression_Frame_groupCenter GDInstructionOperands_groupCenter
#endif
#ifndef GDExtensionExpression_Frame_betweenPositions
#define GDExtensionExpression_Frame_betweenPositions GDInstructionOperands_betweenPositions
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDExtensionExpression_Frame_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDExtensionExpression_Frame_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONEXPRESSION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONEXPRESSION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONEXPRESSION_H_AFTER_STRUCT

#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#endif
#include "java/lang/reflect/Array.h"
#include "java/util/ArrayList.h"
#include "java/util/Arrays.h"
#include "java/util/HashMap.h"
#include "java/util/Map.h"
#include "org/allbinary/game/layout/GDNode.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#include "java/lang/StringBuilder.h"
#include "java/lang/Number.h"

#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDEXTENSIONEXPRESSION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
