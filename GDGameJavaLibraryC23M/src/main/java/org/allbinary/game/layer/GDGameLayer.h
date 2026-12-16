#ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H
#define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H
/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 *  
 */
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
typedef struct ResetAnimationBehavior ResetAnimationBehavior;
typedef struct GDTwodBehavior GDTwodBehavior;
typedef struct ScalableBaseProcessor ScalableBaseProcessor;
typedef struct ResetRotationAnimationBehavior ResetRotationAnimationBehavior;
typedef struct GDThreedBehavior GDThreedBehavior;
typedef struct GDAnimationBehaviorBase GDAnimationBehaviorBase;
typedef struct ScalableProcessor ScalableProcessor;
typedef struct GL GL;
typedef struct Graphics Graphics;
typedef struct NullGraphics NullGraphics;
typedef struct Animation Animation;
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct BasicAnimationInterfaceFactoryInterface BasicAnimationInterfaceFactoryInterface;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct NullIndexedAnimationFactory NullIndexedAnimationFactory;
typedef struct RotationAnimation RotationAnimation;
typedef struct TextChangeListener TextChangeListener;
typedef struct Processor Processor;
typedef struct CombatBaseBehavior CombatBaseBehavior;
typedef struct DamageableBaseBehavior DamageableBaseBehavior;
typedef struct GDDestroyableSimpleBehavior GDDestroyableSimpleBehavior;
typedef struct GDObject GDObject;
typedef struct Group Group;
typedef struct MultiPlayerGameLayer MultiPlayerGameLayer;
typedef struct RemoteInfo RemoteInfo;
typedef struct VelocityProperties VelocityProperties;
typedef struct DragVelocityBehavior DragVelocityBehavior;
typedef struct VelocityBehaviorBase VelocityBehaviorBase;
typedef struct Rectangle Rectangle;
typedef struct BasicColor BasicColor;
typedef struct OpenGLSurfaceChangedInterface OpenGLSurfaceChangedInterface;
typedef struct StringMaker StringMaker;
typedef struct ScaleFactorFactory ScaleFactorFactory;
typedef struct StringUtil StringUtil;
typedef struct FrameUtil FrameUtil;
typedef struct ScaleProperties ScaleProperties;
typedef struct BasicArrayList BasicArrayList;
typedef struct BasicArrayListD BasicArrayListD;
typedef struct ViewPosition ViewPosition;
typedef struct ViewPositionBase ViewPositionBase;
typedef struct TextInterface TextInterface;
typedef struct BasicColorFactory BasicColorFactory;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct MoveProcessor MoveProcessor;
typedef struct MoveAndUpdateProcessor MoveAndUpdateProcessor;
typedef struct GDTextChangeListener GDTextChangeListener;
typedef struct GDGameLayer GDGameLayer;
struct GDGameLayer {
    MultiPlayerGameLayer base;
    StringUtil* stringUtil;
    FrameUtil* frameUtil;
    ScaleFactorFactory* scaleFactorFactory;
    int32_t SCALE_FACTOR;
    int32_t SCALE_FACTOR2;
    int32_t quarterWidth;
    int32_t quarterHeight;
    CombatBaseBehavior* combatBaseBehaviorP;
    IndexedAnimation** initIndexedAnimationInterfaceArrayP;
    IndexedAnimation** indexedAnimationInterfaceArrayP;
    ResetAnimationBehavior* resetAnimationBehavior;
    VelocityProperties* velocityInterface;
    int64_t realX;
    int64_t realY;
    GDTwodBehavior* dimensionalBehavior;
    BasicArrayList* gameLayerList;
    BasicArrayList* gameLayerDestroyedList;
    BasicArrayList* behaviorList;
    Rectangle*** rectangleArrayOfArrays;
    BasicArrayList* linkedGDGameLayerList;
    GDObject* gdObject;
    Animation* primitiveDrawing;
    ScalableBaseProcessor* scalableProcessor;
    Processor* moveProcessor;
    Processor* processor;
    VelocityBehaviorBase* velocityBehavior;
    TextChangeListener* textChangeListener;
};


GDGameLayer* GDGameLayer_new(Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, Group** groupInterface, const char* gdName, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment);

void GDGameLayer_init(GDGameLayer* this, Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, Group** groupInterface, const char* gdName, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment);

bool GDGameLayer_hasCollisionMask(GDGameLayer* this);

void GDGameLayer_setGDObject(GDGameLayer* this, GDObject* gdObject);

void GDGameLayer_set(GDGameLayer* this, GL* gl);

VelocityProperties* GDGameLayer_getVelocityProperties(GDGameLayer* this);

void GDGameLayer_setRotation(GDGameLayer* this, int16_t angleAdjustment);

IndexedAnimation** GDGameLayer_getInitIndexedAnimationInterfaceArray(GDGameLayer* this);

void GDGameLayer_setIndexedAnimationInterfaceArray(GDGameLayer* this, IndexedAnimation** animationInterface);

IndexedAnimation** GDGameLayer_getIndexedAnimationInterfaceArray(GDGameLayer* this);

IndexedAnimation* GDGameLayer_getIndexedAnimationInterface(GDGameLayer* this);

CombatBaseBehavior* GDGameLayer_getCombatBaseBehavior(GDGameLayer* this);

void GDGameLayer_damage(GDGameLayer* this, int32_t damage, int32_t damageType);

int32_t GDGameLayer_getDamage(GDGameLayer* this, int32_t damageType);

bool GDGameLayer_isDestroyed(GDGameLayer* this);

void GDGameLayer_setDestroyed(GDGameLayer* this, bool destroyed);

void GDGameLayer_move(GDGameLayer* this);

int32_t GDGameLayer_isMovingX(GDGameLayer* this);

int32_t GDGameLayer_isMovingY(GDGameLayer* this);

void GDGameLayer_setPosition(GDGameLayer* this, int32_t x, int32_t y, int32_t z);

void GDGameLayer_AddForceUsingPolarCoordinates(GDGameLayer* this, float angle, float length, float clearing);

void GDGameLayer_StopForce(GDGameLayer* this);

void GDGameLayer_AddForce(GDGameLayer* this, int32_t x, int32_t y);

void GDGameLayer_updatePosition(GDGameLayer* this);

void GDGameLayer_updateSize(GDGameLayer* this);

void GDGameLayer_process(GDGameLayer* this, int64_t timeDelta);

void GDGameLayer_updateGDObject(GDGameLayer* this, int64_t timeDelta);

void GDGameLayer_resetAnimation(GDGameLayer* this);

void GDGameLayer_animate(GDGameLayer* this, int64_t timeDelta);

void GDGameLayer_updateRotation(GDGameLayer* this, int64_t timeDelta);

void GDGameLayer_setScalable(GDGameLayer* this);

bool GDGameLayer_isDestination(GDGameLayer* this, GDGameLayer* gdGameLayer);

int32_t GDGameLayer_AnimationFrameCount(GDGameLayer* this);

void GDGameLayer_paint(GDGameLayer* this, Graphics* graphics);

void GDGameLayer_paintThreed(GDGameLayer* this, Graphics* graphics);

void GDGameLayer_paintPoints(GDGameLayer* this, Graphics* graphics);

void GDGameLayer_paintAngle(GDGameLayer* this, int16_t angle, Graphics* graphics);

void GDGameLayer_paintDebug(GDGameLayer* this, Graphics* graphics);

void GDGameLayer_setBasicColor(GDGameLayer* this, BasicColor* basicColor);

void GDGameLayer_setBackgroundBasicColor(GDGameLayer* this, BasicColor* basicColor);

void GDGameLayer_setText2_1(GDGameLayer* this, int32_t value);

void GDGameLayer_setText2_2(GDGameLayer* this, const char* text);

void GDGameLayer_onMeasure(GDGameLayer* this);

const char* GDGameLayer_Text(GDGameLayer* this);

GDTwodBehavior* GDGameLayer_getDimensionalBehavior(GDGameLayer* this);

void GDGameLayer_setValue(GDGameLayer* this, int32_t value);

int32_t GDGameLayer_Value(GDGameLayer* this);

void GDGameLayer_toStringAppend(GDGameLayer* this, StringMaker* stringBuffer);

const char* GDGameLayer_toString(GDGameLayer* this);
#define GDGameLayer_setText(...) JAVA_OVERLOADED(GDGameLayer_setText, __VA_ARGS__)
#define GDGameLayer_setText2(a1, a2) _Generic((a2), int32_t: GDGameLayer_setText2_1, default: GDGameLayer_setText2_1, const char*: GDGameLayer_setText2_2, char*: GDGameLayer_setText2_2, nullptr_t: GDGameLayer_setText2_2)(a1, a2)
#define GDGameLayer_new16 GDGameLayer_new
#define GDGameLayer_init16 GDGameLayer_init
#ifndef GDGameLayer_getMultiplayerBehavior
#define GDGameLayer_getMultiplayerBehavior MultiPlayerGameLayer_getMultiplayerBehavior
#endif
#ifndef GDGameLayer_setPingInfo
#define GDGameLayer_setPingInfo MultiPlayerGameLayer_setPingInfo
#endif
#ifndef GDGameLayer_setFiring
#define GDGameLayer_setFiring MultiPlayerGameLayer_setFiring
#endif
#ifndef GDGameLayer_getFiring
#define GDGameLayer_getFiring MultiPlayerGameLayer_getFiring
#endif
#ifndef GDGameLayer_getNullInstance
#define GDGameLayer_getNullInstance CollidableDestroyableDamageableLayer_getNullInstance
#endif
#ifndef GDGameLayer_initPosition
#define GDGameLayer_initPosition CollidableDestroyableDamageableLayer_initPosition
#endif
#ifndef GDGameLayer_initPositionXYZ
#define GDGameLayer_initPositionXYZ CollidableDestroyableDamageableLayer_initPositionXYZ
#endif
#ifndef GDGameLayer_getGroupInterface
#define GDGameLayer_getGroupInterface CollidableDestroyableDamageableLayer_getGroupInterface
#endif
#ifndef GDGameLayer_setGroupInterface
#define GDGameLayer_setGroupInterface CollidableDestroyableDamageableLayer_setGroupInterface
#endif
#ifndef GDGameLayer_setAllBinaryGameLayerManager
#define GDGameLayer_setAllBinaryGameLayerManager CollidableDestroyableDamageableLayer_setAllBinaryGameLayerManager
#endif
#ifndef GDGameLayer_isReadyForExplosion
#define GDGameLayer_isReadyForExplosion CollidableDestroyableDamageableLayer_isReadyForExplosion
#endif
#ifndef GDGameLayer_setReadyForExplosion
#define GDGameLayer_setReadyForExplosion CollidableDestroyableDamageableLayer_setReadyForExplosion
#endif
#ifndef GDGameLayer_getInitWidth
#define GDGameLayer_getInitWidth CollidableDestroyableDamageableLayer_getInitWidth
#endif
#ifndef GDGameLayer_getInitHeight
#define GDGameLayer_getInitHeight CollidableDestroyableDamageableLayer_getInitHeight
#endif
#ifndef GDGameLayer_getInitX
#define GDGameLayer_getInitX CollidableDestroyableDamageableLayer_getInitX
#endif
#ifndef GDGameLayer_getInitY
#define GDGameLayer_getInitY CollidableDestroyableDamageableLayer_getInitY
#endif
#ifndef GDGameLayer_up
#define GDGameLayer_up CollidableDestroyableDamageableLayer_up
#endif
#ifndef GDGameLayer_down
#define GDGameLayer_down CollidableDestroyableDamageableLayer_down
#endif
#ifndef GDGameLayer_right
#define GDGameLayer_right CollidableDestroyableDamageableLayer_right
#endif
#ifndef GDGameLayer_left
#define GDGameLayer_left CollidableDestroyableDamageableLayer_left
#endif
#ifndef GDGameLayer_strafeLeft
#define GDGameLayer_strafeLeft CollidableDestroyableDamageableLayer_strafeLeft
#endif
#ifndef GDGameLayer_strafeRight
#define GDGameLayer_strafeRight CollidableDestroyableDamageableLayer_strafeRight
#endif
#ifndef GDGameLayer_fire
#define GDGameLayer_fire CollidableDestroyableDamageableLayer_fire
#endif
#ifndef GDGameLayer_special1
#define GDGameLayer_special1 CollidableDestroyableDamageableLayer_special1
#endif
#ifndef GDGameLayer_special2
#define GDGameLayer_special2 CollidableDestroyableDamageableLayer_special2
#endif
#ifndef GDGameLayer_special3
#define GDGameLayer_special3 CollidableDestroyableDamageableLayer_special3
#endif
#ifndef GDGameLayer_special4
#define GDGameLayer_special4 CollidableDestroyableDamageableLayer_special4
#endif
#ifndef GDGameLayer_special5
#define GDGameLayer_special5 CollidableDestroyableDamageableLayer_special5
#endif
#ifndef GDGameLayer_upAnalog
#define GDGameLayer_upAnalog CollidableDestroyableDamageableLayer_upAnalog
#endif
#ifndef GDGameLayer_downAnalog
#define GDGameLayer_downAnalog CollidableDestroyableDamageableLayer_downAnalog
#endif
#ifndef GDGameLayer_rightAnalog
#define GDGameLayer_rightAnalog CollidableDestroyableDamageableLayer_rightAnalog
#endif
#ifndef GDGameLayer_leftAnalog
#define GDGameLayer_leftAnalog CollidableDestroyableDamageableLayer_leftAnalog
#endif
#ifndef GDGameLayer_rightTrigger
#define GDGameLayer_rightTrigger CollidableDestroyableDamageableLayer_rightTrigger
#endif
#ifndef GDGameLayer_leftTrigger
#define GDGameLayer_leftTrigger CollidableDestroyableDamageableLayer_leftTrigger
#endif
#ifndef GDGameLayer_onDestroyed
#define GDGameLayer_onDestroyed CollidableDestroyableDamageableLayer_onDestroyed
#endif
#ifndef GDGameLayer_getPickupBehavior
#define GDGameLayer_getPickupBehavior CollidableDestroyableDamageableLayer_getPickupBehavior
#endif
#ifndef GDGameLayer_setPickupBehavior
#define GDGameLayer_setPickupBehavior CollidableDestroyableDamageableLayer_setPickupBehavior
#endif
#ifndef GDGameLayer_addPart
#define GDGameLayer_addPart CollidableDestroyableDamageableLayer_addPart
#endif
#ifndef GDGameLayer_setPartInterfaceArray
#define GDGameLayer_setPartInterfaceArray CollidableDestroyableDamageableLayer_setPartInterfaceArray
#endif
#ifndef GDGameLayer_getPartInterfaceArray
#define GDGameLayer_getPartInterfaceArray CollidableDestroyableDamageableLayer_getPartInterfaceArray
#endif
#ifndef GDGameLayer_getNullInstance
#define GDGameLayer_getNullInstance CollidableCompositeLayer_getNullInstance
#endif
#ifndef GDGameLayer_getArtificialIntelligenceInterface
#define GDGameLayer_getArtificialIntelligenceInterface CollidableCompositeLayer_getArtificialIntelligenceInterface
#endif
#ifndef GDGameLayer_getCollidableInferface
#define GDGameLayer_getCollidableInferface CollidableCompositeLayer_getCollidableInferface
#endif
#ifndef GDGameLayer_setCollidableInferface
#define GDGameLayer_setCollidableInferface CollidableCompositeLayer_setCollidableInferface
#endif
#ifndef GDGameLayer_implmentsCollidableInterface
#define GDGameLayer_implmentsCollidableInterface CollidableCompositeLayer_implmentsCollidableInterface
#endif
#ifndef GDGameLayer_createPaintable
#define GDGameLayer_createPaintable AllBinaryGameLayer_createPaintable
#endif
#ifndef GDGameLayer_getGameKeyEventList
#define GDGameLayer_getGameKeyEventList AllBinaryGameLayer_getGameKeyEventList
#endif
#ifndef GDGameLayer_processInput
#define GDGameLayer_processInput AllBinaryGameLayer_processInput
#endif
#ifndef GDGameLayer_processTick
#define GDGameLayer_processTick AllBinaryGameLayer_processTick
#endif
#ifndef GDGameLayer_onEvent
#define GDGameLayer_onEvent AllBinaryGameLayer_onEvent
#endif
#ifndef GDGameLayer_onViewPositionChangeEvent
#define GDGameLayer_onViewPositionChangeEvent AllBinaryGameLayer_onViewPositionChangeEvent
#endif
#ifndef GDGameLayer_onChangeEvent
#define GDGameLayer_onChangeEvent AllBinaryGameLayer_onChangeEvent
#endif
#ifndef GDGameLayer_paintFirst
#define GDGameLayer_paintFirst AllBinaryGameLayer_paintFirst
#endif
#ifndef GDGameLayer_setWidth
#define GDGameLayer_setWidth AllBinaryGameLayer_setWidth
#endif
#ifndef GDGameLayer_setHeight
#define GDGameLayer_setHeight AllBinaryGameLayer_setHeight
#endif
#ifndef GDGameLayer_moveDXYZ
#define GDGameLayer_moveDXYZ AllBinaryLayer_moveDXYZ
#endif
#ifndef GDGameLayer_getXP
#define GDGameLayer_getXP AllBinaryLayer_getXP
#endif
#ifndef GDGameLayer_getYP
#define GDGameLayer_getYP AllBinaryLayer_getYP
#endif
#ifndef GDGameLayer_getZP
#define GDGameLayer_getZP AllBinaryLayer_getZP
#endif
#ifndef GDGameLayer_getWidth
#define GDGameLayer_getWidth AllBinaryLayer_getWidth
#endif
#ifndef GDGameLayer_getHeight
#define GDGameLayer_getHeight AllBinaryLayer_getHeight
#endif
#ifndef GDGameLayer_setVisible
#define GDGameLayer_setVisible AllBinaryLayer_setVisible
#endif
#ifndef GDGameLayer_isVisible
#define GDGameLayer_isVisible AllBinaryLayer_isVisible
#endif
#ifndef GDGameLayer_onChangeEvent
#define GDGameLayer_onChangeEvent AllBinaryLayer_onChangeEvent
#endif
#ifndef GDGameLayer_getX2
#define GDGameLayer_getX2 AllBinaryLayer_getX2
#endif
#ifndef GDGameLayer_getY2
#define GDGameLayer_getY2 AllBinaryLayer_getY2
#endif
#ifndef GDGameLayer_getZ2
#define GDGameLayer_getZ2 AllBinaryLayer_getZ2
#endif
#ifndef GDGameLayer_getName
#define GDGameLayer_getName AllBinaryLayer_getName
#endif
#ifndef GDGameLayer_setHalfWidth
#define GDGameLayer_setHalfWidth AllBinaryLayer_setHalfWidth
#endif
#ifndef GDGameLayer_getHalfWidth
#define GDGameLayer_getHalfWidth AllBinaryLayer_getHalfWidth
#endif
#ifndef GDGameLayer_setHalfHeight
#define GDGameLayer_setHalfHeight AllBinaryLayer_setHalfHeight
#endif
#ifndef GDGameLayer_getHalfHeight
#define GDGameLayer_getHalfHeight AllBinaryLayer_getHalfHeight
#endif
#ifndef GDGameLayer_getHalfDepth
#define GDGameLayer_getHalfDepth AllBinaryLayer_getHalfDepth
#endif
#ifndef GDGameLayer_getViewPosition
#define GDGameLayer_getViewPosition AllBinaryLayer_getViewPosition
#endif
#ifndef GDGameLayer_setViewPosition
#define GDGameLayer_setViewPosition AllBinaryLayer_setViewPosition
#endif
#ifndef GDGameLayer_getGroupInterface
#define GDGameLayer_getGroupInterface AllBinaryLayer_getGroupInterface
#endif
#ifndef GDGameLayer_implmentsTickableInterface
#define GDGameLayer_implmentsTickableInterface AllBinaryLayer_implmentsTickableInterface
#endif
#ifndef GDGameLayer_implmentsGameInputInterface
#define GDGameLayer_implmentsGameInputInterface AllBinaryLayer_implmentsGameInputInterface
#endif
#ifndef GDGameLayer_implmentsArtificialIntelligenceCompositeInterface
#define GDGameLayer_implmentsArtificialIntelligenceCompositeInterface AllBinaryLayer_implmentsArtificialIntelligenceCompositeInterface
#endif
#ifndef GDGameLayer_implmentsCollidableInterface
#define GDGameLayer_implmentsCollidableInterface AllBinaryLayer_implmentsCollidableInterface
#endif
#ifndef GDGameLayer_implementsThreedInterface
#define GDGameLayer_implementsThreedInterface AllBinaryLayer_implementsThreedInterface
#endif
#ifndef GDGameLayer_getType
#define GDGameLayer_getType AllBinaryLayer_getType
#endif
#ifndef GDGameLayer_getMultiPlayerType
#define GDGameLayer_getMultiPlayerType AllBinaryLayer_getMultiPlayerType
#endif
#ifndef GDGameLayer_moveDXY
#define GDGameLayer_moveDXY Layer_moveDXY
#endif
#ifndef GDGameLayer_moveDXYZ
#define GDGameLayer_moveDXYZ Layer_moveDXYZ
#endif
#ifndef GDGameLayer_getXP
#define GDGameLayer_getXP Layer_getXP
#endif
#ifndef GDGameLayer_getYP
#define GDGameLayer_getYP Layer_getYP
#endif
#ifndef GDGameLayer_getZP
#define GDGameLayer_getZP Layer_getZP
#endif
#ifndef GDGameLayer_getWidth
#define GDGameLayer_getWidth Layer_getWidth
#endif
#ifndef GDGameLayer_getHeight
#define GDGameLayer_getHeight Layer_getHeight
#endif
#ifndef GDGameLayer_getDepth
#define GDGameLayer_getDepth Layer_getDepth
#endif
#ifndef GDGameLayer_setVisible
#define GDGameLayer_setVisible Layer_setVisible
#endif
#ifndef GDGameLayer_isVisible
#define GDGameLayer_isVisible Layer_isVisible
#endif
#ifndef GDGameLayer_setLayerWidth
#define GDGameLayer_setLayerWidth Layer_setLayerWidth
#endif
#ifndef GDGameLayer_setLayerHeight
#define GDGameLayer_setLayerHeight Layer_setLayerHeight
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameLayer_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameLayer_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#if __has_include("org/allbinary/canvas/Processor.h")
#include "org/allbinary/canvas/Processor.h"
#endif
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct MoveProcessor MoveProcessor;
struct MoveProcessor {
    Processor base;
    GDGameLayer* gameLayer;
    void* outer_this;
};


MoveProcessor* MoveProcessor_new(GDGameLayer* gameLayer);
    
void MoveProcessor_init(MoveProcessor* this, GDGameLayer* gameLayer);
    
void MoveProcessor_processt(MoveProcessor* this, int64_t timeDelta);
#define MoveProcessor_new1 MoveProcessor_new
#define MoveProcessor_init1 MoveProcessor_init
#ifndef MoveProcessor_getInstance
#define MoveProcessor_getInstance Processor_getInstance
#endif
#ifndef MoveProcessor_process
#define MoveProcessor_process Processor_process
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void MoveProcessor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void MoveProcessor_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#if __has_include("org/allbinary/canvas/Processor.h")
#include "org/allbinary/canvas/Processor.h"
#endif
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct MoveAndUpdateProcessor MoveAndUpdateProcessor;
struct MoveAndUpdateProcessor {
    Processor base;
    GDGameLayer* gameLayer;
    void* outer_this;
};


MoveAndUpdateProcessor* MoveAndUpdateProcessor_new(GDGameLayer* gameLayer);
    
void MoveAndUpdateProcessor_init(MoveAndUpdateProcessor* this, GDGameLayer* gameLayer);
    
void MoveAndUpdateProcessor_processt(MoveAndUpdateProcessor* this, int64_t timeDelta);
#define MoveAndUpdateProcessor_new1 MoveAndUpdateProcessor_new
#define MoveAndUpdateProcessor_init1 MoveAndUpdateProcessor_init
#ifndef MoveAndUpdateProcessor_getInstance
#define MoveAndUpdateProcessor_getInstance Processor_getInstance
#endif
#ifndef MoveAndUpdateProcessor_process
#define MoveAndUpdateProcessor_process Processor_process
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void MoveAndUpdateProcessor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void MoveAndUpdateProcessor_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#if __has_include("org/allbinary/animation/text/TextChangeListener.h")
#include "org/allbinary/animation/text/TextChangeListener.h"
#endif
#pragma pop_macro("C23_STRUCT_ONLY")

//    private float lastScaleY = 1;
typedef struct GDTextChangeListener GDTextChangeListener;
struct GDTextChangeListener {
    TextChangeListener base;
    GDGameLayer* gameLayer;
    void* outer_this;
};


GDTextChangeListener* GDTextChangeListener_new(GDGameLayer* gameLayer);
    
void GDTextChangeListener_init(GDTextChangeListener* this, GDGameLayer* gameLayer);
    
void GDTextChangeListener_onMeasure(GDTextChangeListener* this);
#define GDTextChangeListener_new1 GDTextChangeListener_new
#define GDTextChangeListener_init1 GDTextChangeListener_init
#ifndef GDTextChangeListener_getInstance
#define GDTextChangeListener_getInstance TextChangeListener_getInstance
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTextChangeListener_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTextChangeListener_register(void);


#endif // ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H_AFTER_STRUCT

#if __has_include("org/allbinary/canvas/Processor.h")
#include "org/allbinary/canvas/Processor.h"
#endif
#if __has_include("org/allbinary/canvas/Processor.h")
#include "org/allbinary/canvas/Processor.h"
#endif
#if __has_include("org/allbinary/animation/text/TextChangeListener.h")
#include "org/allbinary/animation/text/TextChangeListener.h"
#endif
#include "org/allbinary/game/multiplayer/layer/MultiPlayerGameLayer.h"
#include "java/lang/Integer.h"

#if __has_include("org/allbinary/animation/Animation.h")
#include "org/allbinary/animation/Animation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/text/TextChangeListener.h")
#include "org/allbinary/animation/text/TextChangeListener.h"
#endif
#if __has_include("org/allbinary/canvas/Processor.h")
#include "org/allbinary/canvas/Processor.h"
#endif
#if __has_include("org/allbinary/game/combat/CombatBaseBehavior.h")
#include "org/allbinary/game/combat/CombatBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/VelocityProperties.h")
#include "org/allbinary/game/physics/velocity/VelocityProperties.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/VelocityBehaviorBase.h")
#include "org/allbinary/game/physics/velocity/VelocityBehaviorBase.h"
#endif
#if __has_include("org/allbinary/graphics/Rectangle.h")
#include "org/allbinary/graphics/Rectangle.h"
#endif
#if __has_include("org/allbinary/logic/math/ScaleFactorFactory.h")
#include "org/allbinary/logic/math/ScaleFactorFactory.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/math/FrameUtil.h")
#include "org/allbinary/math/FrameUtil.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/layer/ResetAnimationBehavior.h")
#include "org/allbinary/game/layer/ResetAnimationBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTwodBehavior.h")
#include "org/allbinary/game/layer/GDTwodBehavior.h"
#endif
#if __has_include("org/allbinary/game/layer/ScalableBaseProcessor.h")
#include "org/allbinary/game/layer/ScalableBaseProcessor.h"
#endif

#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/combat/CombatBaseBehavior.h")
#include "org/allbinary/game/combat/CombatBaseBehavior.h"
#endif
#if __has_include("org/allbinary/game/physics/velocity/VelocityProperties.h")
#include "org/allbinary/game/physics/velocity/VelocityProperties.h"
#endif

#endif // ORG_ALLBINARY_GAME_LAYER_GDGAMELAYER_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
