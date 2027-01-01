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
typedef struct GDBitmapText GDBitmapText;
typedef struct GDRectanglePath GDRectanglePath;
typedef struct GDStrokeSurface GDStrokeSurface;
typedef struct GDPrimitiveDrawing GDPrimitiveDrawing;
typedef struct GDAbilityBar GDAbilityBar;
typedef struct GDViewControl GDViewControl;
typedef struct GDMarchingField GDMarchingField;
typedef struct GDScrollView GDScrollView;
typedef struct GDButtonEffect GDButtonEffect;
typedef struct GDRichText GDRichText;
typedef struct GDWorldImage GDWorldImage;
typedef struct GDParticleEmitter GDParticleEmitter;
typedef struct GDSkeletalSprite GDSkeletalSprite;
typedef struct GDTiledScene GDTiledScene;
typedef struct GDMutableGrid GDMutableGrid;
typedef struct GDCameraProjection GDCameraProjection;
typedef struct GDRenderView GDRenderView;
typedef struct GDLightMap GDLightMap;
typedef struct GDLevelSelector GDLevelSelector;
typedef struct GDMinimap GDMinimap;
typedef struct GDChatBubble GDChatBubble;
typedef struct GDQuestUI_Panel GDQuestUI_Panel;
typedef struct ScalableBaseProcessor ScalableBaseProcessor;
typedef struct ResetRotationAnimationBehavior ResetRotationAnimationBehavior;
typedef struct GDThreedBehavior GDThreedBehavior;
typedef struct GDAnimationBehaviorBase GDAnimationBehaviorBase;
typedef struct GDIndividualAnimationBehavior GDIndividualAnimationBehavior;
typedef struct ScalableProcessor ScalableProcessor;
typedef struct GL GL;
typedef struct Graphics Graphics;
typedef struct AndroidUtil AndroidUtil;
typedef struct GDPathMotion GDPathMotion;
typedef struct GDTitleMenu GDTitleMenu;
typedef struct GDUpgradePicker GDUpgradePicker;
typedef struct GDGamepadTester GDGamepadTester;
typedef struct GDWeaponHud GDWeaponHud;
typedef struct GDCharacterSelector GDCharacterSelector;
typedef struct GDQuestUI GDQuestUI;
typedef struct GDGameOverDialog GDGameOverDialog;
typedef struct GDDialogueBox GDDialogueBox;
typedef struct GDFlashTransition GDFlashTransition;
typedef struct GDRecolorizer GDRecolorizer;
typedef struct GDSettingsDialog GDSettingsDialog;
typedef struct GDShopDialog GDShopDialog;
typedef struct NullGraphics NullGraphics;
typedef struct Animation Animation;
typedef struct AnimationInterfaceFactoryInterface AnimationInterfaceFactoryInterface;
typedef struct BasicAnimationInterfaceFactoryInterface BasicAnimationInterfaceFactoryInterface;
typedef struct IndexedAnimation IndexedAnimation;
typedef struct IndexedAnimationBehavior IndexedAnimationBehavior;
typedef struct NullIndexedAnimationFactory NullIndexedAnimationFactory;
typedef struct NullRotationAnimationFactory NullRotationAnimationFactory;
typedef struct RotationAnimation RotationAnimation;
typedef struct CustomTextBoxIndexedAnimationFactory CustomTextBoxIndexedAnimationFactory;
typedef struct TextChangeListener TextChangeListener;
typedef struct Processor Processor;
typedef struct CombatBaseBehavior CombatBaseBehavior;
typedef struct DamageableBaseBehavior DamageableBaseBehavior;
typedef struct GDDestroyableSimpleBehavior GDDestroyableSimpleBehavior;
typedef struct GDObject GDObject;
typedef struct GDVideoTimeline GDVideoTimeline;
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
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Double.h"
#pragma pop_macro("C23_STRUCT_ONLY")
typedef struct GDQuestUI_Panel GDQuestUI_Panel;

typedef struct GDGameLayer_MoveProcessor GDGameLayer_MoveProcessor;
typedef struct GDGameLayer_MoveAndUpdateProcessor GDGameLayer_MoveAndUpdateProcessor;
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
    int32_t* tileSurfaces;
    GDGameLayer* spriteMask;
    bool maskSource;
    int32_t assignment;
    int32_t maskAssignment;
    GDBitmapText* bitmapText;
    GDRectanglePath* rectanglePath;
    GDStrokeSurface* strokeSurface;
    GDAbilityBar* abilities;
    double score;
    GDViewControl* viewControl;
    GDMarchingField* field;
    GDMarchingField* fieldMask;
    int32_t barMaximum;
    double barValue;
    GDScrollView* scrollView;
    GDButtonEffect* buttonEffect;
    GDRichText* styledText;
    GDPathMotion* pathOverlay;
    GDParticleEmitter** emitters;
    bool tiledImage;
    bool mirrored;
    int32_t unitWidth;
    int32_t fullWidth;
    int32_t* panelMargins;
    bool panelTiled;
    double textureOffsetX;
    double textureOffsetY;
    GDWorldImage** worldImage;
    GDRecolorizer* recolorizer;
    GDSkeletalSprite* skeleton;
    GDTiledScene* tiledScene;
    GDMutableGrid* grid;
    bool pathFrame;
    double pathOriginX;
    double pathOriginY;
    bool hasPathBox;
    double pathLeft;
    double pathTop;
    double pathRight;
    double pathBottom;
    int32_t sliderAngle;
    int32_t viewOriginX;
    GDRenderView* renderView;
    GDLightMap* lightMap;
    GDLevelSelector* selector;
    GDMinimap* minimap;
    GDChatBubble* chatBubble;
    int32_t viewOriginY;
    double viewZoom;
    int32_t spriteRasterWidth;
    int32_t spriteRasterHeight;
    bool projectWidth;
    GDTitleMenu* titleMenu;
    GDUpgradePicker* upgradePicker;
    GDGamepadTester** gamepadTester;
    GDWeaponHud* weaponHud;
    GDCharacterSelector* characterSelector;
    GDQuestUI_Panel* questPanel;
    GDGameOverDialog* gameOverDialog;
    GDDialogueBox* dialogueBox;
    GDFlashTransition** transition;
    GDSettingsDialog* dialog;
    GDShopDialog* shop;
    const char* floatingLabel;
    bool sceneLayerVisible;
    GDObject* gdObject;
    Animation* primitiveDrawing;
    ScalableBaseProcessor* scalableProcessor;
    Processor* moveProcessor;
    Processor* processor;
    VelocityBehaviorBase* velocityBehavior;
    bool centeredTextBox;
    TextChangeListener* textChangeListener;
    int32_t placementX;
    int32_t placementY;
    bool hasPlacement;
    int32_t timedAnimation;
    bool animationPaused;
    int32_t pausedFrame;
    int64_t singleFrameElapsed;
    int32_t singleFrameDuration;
    bool textEntryActive;
    const char* textEntryValue;
};
extern const JavaRefs GDGameLayer_refs;

extern int32_t* GDGameLayer_NO_TILE_SURFACES;

GDGameLayer* GDGameLayer_new(Animation* primitiveDrawing, BasicArrayList* gameLayerList, BasicArrayList* gameLayerDestroyedList, BasicArrayList* behaviorList, VelocityProperties* velocityInterface, RemoteInfo* remoteInfo, Group** groupInterface, const char* gdName, AnimationInterfaceFactoryInterface** animationInterfaceFactoryInterfaceArray, BasicAnimationInterfaceFactoryInterface** proceduralAnimationInterfaceFactoryInterfaceArray, Rectangle* layerInfo, Rectangle*** rectangleArrayOfArrays, ViewPosition* viewPosition, GDObject* gdObject, GDAnimationBehaviorBase* animationBehavior, bool rotationAdjustment);

void GDGameLayer_clipToSprite(GDGameLayer* this, GDGameLayer* source, double anchorX, double anchorY);

void GDGameLayer_initPathDrawing5(GDGameLayer* this, bool absolute, int32_t fill, int32_t outline, int32_t thickness);

void GDGameLayer_initPathDrawing6(GDGameLayer* this, bool absolute, int32_t fill, int32_t outline, int32_t thickness, bool clearBetweenFrames);

void GDGameLayer_initRectanglePath(GDGameLayer* this, double width, double height, double horizontal, double vertical, bool clockwise, const char* corner, const char* easing);

int32_t GDGameLayer_rectangleCoordinate(BasicArrayList* owners, const char* property);

void GDGameLayer_initAbilityBar(GDGameLayer* this, const char* atlas, const char* names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys);

GDViewControl* GDGameLayer_control(GDGameLayer* this);

void GDGameLayer_initField(GDGameLayer* this, int32_t width, int32_t height, int32_t cellWidth, int32_t cellHeight);

void GDGameLayer_initResourceBar(GDGameLayer* this, int32_t maximum, double value);

double GDGameLayer_barValue(GDGameLayer* this);

void GDGameLayer_setBarValue(GDGameLayer* this, double value);

double GDGameLayer_score(GDGameLayer* this);

void GDGameLayer_setScore(GDGameLayer* this, double value);

void GDGameLayer_initScore(GDGameLayer* this, const char* asset, const char* metrics, int32_t width, int32_t height, int32_t rgb, double value);

void GDGameLayer_initScrollView(GDGameLayer* this, const char* asset, int32_t width, int32_t height, int32_t track, int32_t thumb);

GDRichText* GDGameLayer_textStyle(GDGameLayer* this);

void GDGameLayer_setTextGeometry(GDGameLayer* this, int32_t width, int32_t height);

void GDGameLayer_initBitmapText(GDGameLayer* this, const char* image, const char* metrics, double scale, int32_t wrap, int32_t tint, const char* initial);

void GDGameLayer_reflect(GDGameLayer* this, GDGameLayer* source, int32_t x, int32_t y, int32_t opacity);

void GDGameLayer_configureUnits(GDGameLayer* this, int32_t unitWidth, int32_t width, int32_t height);

void GDGameLayer_setUnits(GDGameLayer* this, double value);

void GDGameLayer_configurePanel(GDGameLayer* this, int32_t left, int32_t top, int32_t right, int32_t bottom, bool tiled);

void GDGameLayer_initGrid(GDGameLayer* this, const char* image, const char* atlas, int32_t columns, int32_t rows, int32_t size, const char* cells, const char* solid);

void GDGameLayer_initTiledScene(GDGameLayer* this, const char* image, const char* map, const char* mode, int32_t index, double fps, double speed);

void GDGameLayer_pathBox(GDGameLayer* this, int32_t x1, int32_t y1, int32_t x2, int32_t y2);

bool GDGameLayer_hasPathBox(GDGameLayer* this);

bool GDGameLayer_pathContact(GDGameLayer* this, GDGameLayer* other);

bool GDGameLayer_hasPathOrigin(GDGameLayer* this);

int32_t GDGameLayer_spriteOriginX(GDGameLayer* this);

int32_t GDGameLayer_spriteOriginY(GDGameLayer* this);

bool GDGameLayer_pathContains(GDGameLayer* this, int32_t x, int32_t y);

void GDGameLayer_pathFrame(GDGameLayer* this, GDWorldImage** frame, double originX, double originY);

void GDGameLayer_setSliderAngle(GDGameLayer* this, int32_t angle);

int32_t GDGameLayer_sliderCoordinate(GDGameLayer* this, int32_t x, int32_t y, bool horizontal);

void GDGameLayer_initSelector(GDGameLayer* this, const char* resource, int32_t total, int32_t unlocked, bool showStars, int32_t* positions);

void GDGameLayer_beginMap(GDGameLayer* this, bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int32_t shiftX, int32_t shiftY, int64_t elapsed);

void GDGameLayer_configureCharacterSelector(GDGameLayer* this, const char** labels, int32_t* bounds, const char*** animations);

void GDGameLayer_configureWeaponHud(GDGameLayer* this, int32_t width, int32_t height, bool hotkeys);

void GDGameLayer_configureUpgradePicker(GDGameLayer* this, const char* title, const char* subtitle, const char* rerollText, int32_t rerolls, int32_t spacing, bool pause, bool darken, bool escape);

void GDGameLayer_configureCenteredText(GDGameLayer* this, int32_t width, int32_t height);

int32_t GDGameLayer_hitTop(GDGameLayer* this);

int32_t GDGameLayer_hitBottom(GDGameLayer* this);

void GDGameLayer_configureTextBackdrop(GDGameLayer* this, const char* resource);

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

void GDGameLayer_AddForceUsingPolarCoordinates4_1(GDGameLayer* this, double angle, double length, double clearing);

void GDGameLayer_AddForceUsingPolarCoordinates4_2(GDGameLayer* this, float angle, float length, float clearing);

int32_t GDGameLayer_linearVelocityAngle(GDGameLayer* this);

void GDGameLayer_StopForce(GDGameLayer* this);

void GDGameLayer_AddForce3_1(GDGameLayer* this, double x, double y);

void GDGameLayer_AddForce3_2(GDGameLayer* this, int32_t x, int32_t y);

void GDGameLayer_rememberPlacement(GDGameLayer* this);

void GDGameLayer_restorePlacement(GDGameLayer* this);

void GDGameLayer_updatePosition(GDGameLayer* this);

void GDGameLayer_updateSize(GDGameLayer* this);

void GDGameLayer_process(GDGameLayer* this, int64_t timeDelta);

void GDGameLayer_updateGDObject(GDGameLayer* this, int64_t timeDelta);

bool GDGameLayer_hasAnimationEnded(GDGameLayer* this);


void GDGameLayer_pauseAnimation(GDGameLayer* this);

void GDGameLayer_changeFrame(GDGameLayer* this, int32_t frame);

void GDGameLayer_advanceSingleFrame(GDGameLayer* this, int64_t delta, int32_t duration);

bool GDGameLayer_singleFrameEnded(GDGameLayer* this);

void GDGameLayer_resetAnimation(GDGameLayer* this);

void GDGameLayer_animate(GDGameLayer* this, int64_t timeDelta);

void GDGameLayer_updateRotation(GDGameLayer* this, int64_t timeDelta);

void GDGameLayer_setScaleWidth(GDGameLayer* this, float value);

void GDGameLayer_setScalable(GDGameLayer* this);

bool GDGameLayer_isDestination(GDGameLayer* this, GDGameLayer* gdGameLayer);

int32_t GDGameLayer_AnimationFrameCount(GDGameLayer* this);

void GDGameLayer_paint(GDGameLayer* this, Graphics* graphics);

void GDGameLayer_paintView(GDGameLayer* this, Graphics* graphics, int32_t originX, int32_t originY, bool captured);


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
#define GDGameLayer_initPathDrawing(...) JAVA_OVERLOADED(GDGameLayer_initPathDrawing, __VA_ARGS__)
#define GDGameLayer_AddForceUsingPolarCoordinates(...) JAVA_OVERLOADED(GDGameLayer_AddForceUsingPolarCoordinates, __VA_ARGS__)
#define GDGameLayer_AddForceUsingPolarCoordinates4(a1, a2, a3, a4) _Generic((a2), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: _Generic((a3), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int8_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), uint16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int32_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2)), int8_t: _Generic((a3), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int8_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), uint16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int32_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2)), int16_t: _Generic((a3), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int8_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), uint16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int32_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2)), uint16_t: _Generic((a3), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int8_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), uint16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int32_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2)), int32_t: _Generic((a3), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int8_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), uint16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int32_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2)), long: _Generic((a3), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int8_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), uint16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int32_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2)), long long: _Generic((a3), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int8_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), uint16_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), int32_t: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2), long long: _Generic((a4), double: GDGameLayer_AddForceUsingPolarCoordinates4_1, default: GDGameLayer_AddForceUsingPolarCoordinates4_1, float: GDGameLayer_AddForceUsingPolarCoordinates4_2, int8_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, uint16_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, int32_t: GDGameLayer_AddForceUsingPolarCoordinates4_2, long: GDGameLayer_AddForceUsingPolarCoordinates4_2, long long: GDGameLayer_AddForceUsingPolarCoordinates4_2)))(a1, a2, a3, a4)
#define GDGameLayer_AddForce(...) JAVA_OVERLOADED(GDGameLayer_AddForce, __VA_ARGS__)
#define GDGameLayer_AddForce3(a1, a2, a3) _Generic((a2), double: GDGameLayer_AddForce3_1, default: GDGameLayer_AddForce3_1, int32_t: _Generic((a3), double: GDGameLayer_AddForce3_1, default: GDGameLayer_AddForce3_1, int32_t: GDGameLayer_AddForce3_2, int8_t: GDGameLayer_AddForce3_2, int16_t: GDGameLayer_AddForce3_2, uint16_t: GDGameLayer_AddForce3_2), int8_t: _Generic((a3), double: GDGameLayer_AddForce3_1, default: GDGameLayer_AddForce3_1, int32_t: GDGameLayer_AddForce3_2, int8_t: GDGameLayer_AddForce3_2, int16_t: GDGameLayer_AddForce3_2, uint16_t: GDGameLayer_AddForce3_2), int16_t: _Generic((a3), double: GDGameLayer_AddForce3_1, default: GDGameLayer_AddForce3_1, int32_t: GDGameLayer_AddForce3_2, int8_t: GDGameLayer_AddForce3_2, int16_t: GDGameLayer_AddForce3_2, uint16_t: GDGameLayer_AddForce3_2), uint16_t: _Generic((a3), double: GDGameLayer_AddForce3_1, default: GDGameLayer_AddForce3_1, int32_t: GDGameLayer_AddForce3_2, int8_t: GDGameLayer_AddForce3_2, int16_t: GDGameLayer_AddForce3_2, uint16_t: GDGameLayer_AddForce3_2))(a1, a2, a3)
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
#ifndef GDGameLayer_initialize
#define GDGameLayer_initialize MultiPlayerGameLayer_initialize
#endif
#ifndef GDGameLayer_getSpeedX
#define GDGameLayer_getSpeedX MultiPlayerGameLayer_getSpeedX
#endif
#ifndef GDGameLayer_getSpeedY
#define GDGameLayer_getSpeedY MultiPlayerGameLayer_getSpeedY
#endif
#ifndef GDGameLayer_moveX
#define GDGameLayer_moveX MultiPlayerGameLayer_moveX
#endif
#ifndef GDGameLayer_moveY
#define GDGameLayer_moveY MultiPlayerGameLayer_moveY
#endif
#ifndef GDGameLayer_setSpeed
#define GDGameLayer_setSpeed MultiPlayerGameLayer_setSpeed
#endif
#ifndef GDGameLayer_addedNotify
#define GDGameLayer_addedNotify MultiPlayerGameLayer_addedNotify
#endif
#ifndef GDGameLayer_removedNotify
#define GDGameLayer_removedNotify MultiPlayerGameLayer_removedNotify
#endif
#ifndef GDGameLayer_isInGame
#define GDGameLayer_isInGame MultiPlayerGameLayer_isInGame
#endif
#ifndef GDGameLayer_remove
#define GDGameLayer_remove MultiPlayerGameLayer_remove
#endif
#ifndef GDGameLayer_getMultiPlayerType
#define GDGameLayer_getMultiPlayerType MultiPlayerGameLayer_getMultiPlayerType
#endif
#ifndef GDGameLayer_getRemoteInfo
#define GDGameLayer_getRemoteInfo MultiPlayerGameLayer_getRemoteInfo
#endif
#ifndef GDGameLayer_collide
#define GDGameLayer_collide MultiPlayerGameLayer_collide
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
#ifndef GDGameLayer_release
#define GDGameLayer_release AllBinaryLayer_release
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

typedef struct GDGameLayer_MoveProcessor GDGameLayer_MoveProcessor;
struct GDGameLayer_MoveProcessor {
    Processor base;
    GDGameLayer* gameLayer;
    void* outer_this;
};
extern const JavaRefs GDGameLayer_MoveProcessor_refs;


GDGameLayer_MoveProcessor* GDGameLayer_MoveProcessor_new(GDGameLayer* gameLayer);
    
void GDGameLayer_MoveProcessor_init(GDGameLayer_MoveProcessor* this, GDGameLayer* gameLayer);
    
void GDGameLayer_MoveProcessor_processt(GDGameLayer_MoveProcessor* this, int64_t timeDelta);
#define GDGameLayer_MoveProcessor_new1 GDGameLayer_MoveProcessor_new
#define GDGameLayer_MoveProcessor_init1 GDGameLayer_MoveProcessor_init
#ifndef GDGameLayer_MoveProcessor_getInstance
#define GDGameLayer_MoveProcessor_getInstance Processor_getInstance
#endif
#ifndef GDGameLayer_MoveProcessor_process
#define GDGameLayer_MoveProcessor_process Processor_process
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameLayer_MoveProcessor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameLayer_MoveProcessor_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#if __has_include("org/allbinary/canvas/Processor.h")
#include "org/allbinary/canvas/Processor.h"
#endif
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDGameLayer_MoveAndUpdateProcessor GDGameLayer_MoveAndUpdateProcessor;
struct GDGameLayer_MoveAndUpdateProcessor {
    Processor base;
    GDGameLayer* gameLayer;
    void* outer_this;
};
extern const JavaRefs GDGameLayer_MoveAndUpdateProcessor_refs;


GDGameLayer_MoveAndUpdateProcessor* GDGameLayer_MoveAndUpdateProcessor_new(GDGameLayer* gameLayer);
    
void GDGameLayer_MoveAndUpdateProcessor_init(GDGameLayer_MoveAndUpdateProcessor* this, GDGameLayer* gameLayer);
    
void GDGameLayer_MoveAndUpdateProcessor_processt(GDGameLayer_MoveAndUpdateProcessor* this, int64_t timeDelta);
#define GDGameLayer_MoveAndUpdateProcessor_new1 GDGameLayer_MoveAndUpdateProcessor_new
#define GDGameLayer_MoveAndUpdateProcessor_init1 GDGameLayer_MoveAndUpdateProcessor_init
#ifndef GDGameLayer_MoveAndUpdateProcessor_getInstance
#define GDGameLayer_MoveAndUpdateProcessor_getInstance Processor_getInstance
#endif
#ifndef GDGameLayer_MoveAndUpdateProcessor_process
#define GDGameLayer_MoveAndUpdateProcessor_process Processor_process
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameLayer_MoveAndUpdateProcessor_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameLayer_MoveAndUpdateProcessor_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#if __has_include("org/allbinary/animation/text/TextChangeListener.h")
#include "org/allbinary/animation/text/TextChangeListener.h"
#endif
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDTextChangeListener GDTextChangeListener;
struct GDTextChangeListener {
    TextChangeListener base;
    GDGameLayer* gameLayer;
    void* outer_this;
};
extern const JavaRefs GDTextChangeListener_refs;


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
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Double.h"

#if __has_include("org/allbinary/game/canvas/GDPathMotion.h")
#include "org/allbinary/game/canvas/GDPathMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTitleMenu.h")
#include "org/allbinary/game/canvas/GDTitleMenu.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDUpgradePicker.h")
#include "org/allbinary/game/canvas/GDUpgradePicker.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGamepadTester.h")
#include "org/allbinary/game/canvas/GDGamepadTester.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDWeaponHud.h")
#include "org/allbinary/game/canvas/GDWeaponHud.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDCharacterSelector.h")
#include "org/allbinary/game/canvas/GDCharacterSelector.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDQuestUI.h")
#include "org/allbinary/game/canvas/GDQuestUI.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameOverDialog.h")
#include "org/allbinary/game/canvas/GDGameOverDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDialogueBox.h")
#include "org/allbinary/game/canvas/GDDialogueBox.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlashTransition.h")
#include "org/allbinary/game/canvas/GDFlashTransition.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRecolorizer.h")
#include "org/allbinary/game/canvas/GDRecolorizer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDShopDialog.h")
#include "org/allbinary/game/canvas/GDShopDialog.h"
#endif
#if __has_include("org/allbinary/animation/Animation.h")
#include "org/allbinary/animation/Animation.h"
#endif
#if __has_include("org/allbinary/animation/AnimationInterfaceFactoryInterface.h")
#include "org/allbinary/animation/AnimationInterfaceFactoryInterface.h"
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
#if __has_include("org/allbinary/game/layer/GDBitmapText.h")
#include "org/allbinary/game/layer/GDBitmapText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRectanglePath.h")
#include "org/allbinary/game/layer/GDRectanglePath.h"
#endif
#if __has_include("org/allbinary/game/layer/GDStrokeSurface.h")
#include "org/allbinary/game/layer/GDStrokeSurface.h"
#endif
#if __has_include("org/allbinary/game/layer/GDAbilityBar.h")
#include "org/allbinary/game/layer/GDAbilityBar.h"
#endif
#if __has_include("org/allbinary/game/layer/GDViewControl.h")
#include "org/allbinary/game/layer/GDViewControl.h"
#endif
#if __has_include("org/allbinary/game/layer/GDMarchingField.h")
#include "org/allbinary/game/layer/GDMarchingField.h"
#endif
#if __has_include("org/allbinary/game/layer/GDScrollView.h")
#include "org/allbinary/game/layer/GDScrollView.h"
#endif
#if __has_include("org/allbinary/game/layer/GDButtonEffect.h")
#include "org/allbinary/game/layer/GDButtonEffect.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDParticleEmitter.h")
#include "org/allbinary/game/layer/GDParticleEmitter.h"
#endif
#if __has_include("org/allbinary/game/layer/GDSkeletalSprite.h")
#include "org/allbinary/game/layer/GDSkeletalSprite.h"
#endif
#if __has_include("org/allbinary/game/layer/GDTiledScene.h")
#include "org/allbinary/game/layer/GDTiledScene.h"
#endif
#if __has_include("org/allbinary/game/layer/GDMutableGrid.h")
#include "org/allbinary/game/layer/GDMutableGrid.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRenderView.h")
#include "org/allbinary/game/layer/GDRenderView.h"
#endif
#if __has_include("org/allbinary/game/layer/GDLightMap.h")
#include "org/allbinary/game/layer/GDLightMap.h"
#endif
#if __has_include("org/allbinary/game/layer/GDLevelSelector.h")
#include "org/allbinary/game/layer/GDLevelSelector.h"
#endif
#if __has_include("org/allbinary/game/layer/GDMinimap.h")
#include "org/allbinary/game/layer/GDMinimap.h"
#endif
#if __has_include("org/allbinary/game/layer/GDChatBubble.h")
#include "org/allbinary/game/layer/GDChatBubble.h"
#endif
#if __has_include("org/allbinary/game/layer/GDQuestUI_Panel.h")
#include "org/allbinary/game/layer/GDQuestUI_Panel.h"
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
