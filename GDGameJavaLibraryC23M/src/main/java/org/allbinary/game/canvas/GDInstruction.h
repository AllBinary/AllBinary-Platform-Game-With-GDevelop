#ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_H
#define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_H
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
typedef struct GDInstructionOperands GDInstructionOperands;
typedef struct GDGameInputProcessor GDGameInputProcessor;
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct GDGlobals GDGlobals;
typedef struct GDTextInputFocus GDTextInputFocus;
typedef struct GDExtensionObjectList GDExtensionObjectList;
typedef struct GDInstructionState GDInstructionState;
typedef struct GDRecolorizer GDRecolorizer;
typedef struct GDSceneSave GDSceneSave;
typedef struct GDFlashTransition GDFlashTransition;
typedef struct GDDialogueBox GDDialogueBox;
typedef struct GDWeaponHud GDWeaponHud;
typedef struct GDUpgradePicker GDUpgradePicker;
typedef struct GDShopDialog GDShopDialog;
typedef struct GDSettingsDialog GDSettingsDialog;
typedef struct GDDirectories GDDirectories;
typedef struct GDAbsorbus GDAbsorbus;
typedef struct GDJointConnector GDJointConnector;
typedef struct GDDungeonGenerator GDDungeonGenerator;
typedef struct GDGameOverDialog GDGameOverDialog;
typedef struct GDCharacterSelector GDCharacterSelector;
typedef struct GDTitleMenu GDTitleMenu;
typedef struct ABToGBUtil ABToGBUtil;
typedef struct GDInstanceSelection GDInstanceSelection;
typedef struct GDLinkedGrid GDLinkedGrid;
typedef struct GDExtensionExpression GDExtensionExpression;
typedef struct GDFieldPath GDFieldPath;
typedef struct GDFlash GDFlash;
typedef struct GDGamepadTester GDGamepadTester;
typedef struct GDObjectSpawner GDObjectSpawner;
typedef struct GDPhysicsWorld GDPhysicsWorld;
typedef struct GDStructure GDStructure;
typedef struct AllBinaryGameLayerManager AllBinaryGameLayerManager;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDMarchingField GDMarchingField;
typedef struct GDRectanglePath GDRectanglePath;
typedef struct GDStrokeSurface GDStrokeSurface;
typedef struct GDWorldImage GDWorldImage;
typedef struct Image Image;
typedef struct GDRenderView GDRenderView;
typedef struct GDChatBubble GDChatBubble;
typedef struct GDRichText GDRichText;
typedef struct GDPrimitiveDrawing GDPrimitiveDrawing;
typedef struct SoftJoystickInterface SoftJoystickInterface;
typedef struct GDNode GDNode;
typedef struct GDScreenshot GDScreenshot;
typedef struct GDPointer GDPointer;
typedef struct GDConfig GDConfig;
typedef struct GDObject GDObject;
typedef struct TouchScreenFactory TouchScreenFactory;
typedef struct TouchScreenTypesFactory TouchScreenTypesFactory;
typedef struct BasicColorUtil BasicColorUtil;
typedef struct SmallBasicColorCacheFactory SmallBasicColorCacheFactory;
typedef struct AbeClientInformationInterface AbeClientInformationInterface;
typedef struct BasicArrayList BasicArrayList;
typedef struct JSONArray JSONArray;
typedef struct JSONObject JSONObject;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/lang/reflect/Array.h"
#include "java/lang/reflect/Field.h"
#include "java/lang/reflect/Modifier.h"
#include "java/util/HashMap.h"
#include "java/util/IdentityHashMap.h"
#include "java/util/Map.h"
#include "java/util/ArrayList.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Float.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#include "java/lang/Runnable.h"
#include "java/lang/Number.h"
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#pragma pop_macro("C23_STRUCT_ONLY")
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDRecolorizer_Rule GDRecolorizer_Rule;
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDSceneSave_Definition GDSceneSave_Definition;
typedef struct GDSceneSave_Definition GDSceneSave_Definition;
typedef struct GDSceneSave_Definition GDSceneSave_Definition;
typedef struct GDSceneSave_Definition GDSceneSave_Definition;
typedef struct GDSceneSave_Definition GDSceneSave_Definition;
typedef struct GDGlobals_Channel GDGlobals_Channel;
typedef struct GDGlobals_Channel GDGlobals_Channel;
typedef struct GDShopDialog_Item GDShopDialog_Item;
typedef struct GDGlobals_Channel GDGlobals_Channel;
typedef struct GDGlobals_Channel GDGlobals_Channel;
typedef struct GDGlobals_Channel GDGlobals_Channel;
typedef struct GDInstructionState_Swipe GDInstructionState_Swipe;
typedef struct GDInstructionState_Swipe GDInstructionState_Swipe;

// One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
typedef struct GDInstruction_RayMask GDInstruction_RayMask;
typedef struct GDInstruction GDInstruction;
struct GDInstruction {
    GDInstructionOperands base;
    const char* type;
    const char** parameters;
    bool inverted;
    BasicArrayList** channels;
    int32_t seenSubmissions;
    ArrayList* creationBindings;
    GDInstructionState_Orbit* orbitDefaults;
    HashMap* namedObjects;
    HashMap* dungeonImages;
    HashMap* sliceImages;
    GDWorldImage*** recolorImages;
    const char*** recolorNames;
    int32_t targetCollision;
    double maskAnchorX;
    double maskAnchorY;
    GDGameLayer** collisionContext;
    GDGameLayer** createSource;
    int32_t collisionActionOffset;
    int32_t* choiceBounds;
    const char* choiceName;
    GDExtensionObjectList** selectionBoxes;
    int32_t boxColor;
    bool drawingStyle;
    bool roomView;
    double initialMotionSetting;
    GDExtensionObjectList** floodTiles;
    GDChatBubble* bubble;
    GDExtensionObjectList** bubbleText;
    const char** bubbleInitial;
    int32_t resultNode;
    GDSceneSave_Definition* saveBindings;
    int32_t sceneConditionArguments;
    double noticeDistance;
    double noticeSeconds;
    const char* directoryResult;
    const char*** testerControls;
    int32_t testerWidth;
    int32_t testerHeight;
    int32_t testerSceneWidth;
    int32_t testerSceneHeight;
    int32_t absorptionSource;
    int32_t absorptionTarget;
    ArrayList* numberFilters;
    ArrayList* stringFilters;
    ArrayList* captionFilters;
    HashMap* behaviorExpressions;
    bool behaviorAction;
    const char** behaviorDefaults;
    bool accumulatedForce;
    const char*** healthDefaults;
    double swipeSeconds;
    double swipeDistance;
    bool pointerFilter;
    const char* buttonFilter;
    bool buttonInverted;
    double originX;
    double originY;
    int32_t objectSlot;
    bool createdOrbitTarget;
    int32_t fieldCellWidth;
    int32_t fieldCellHeight;
    bool newestStackMember;
    bool platformCollisionSelection;
    int32_t collisionSlot;
    bool iteratedCollisionTarget;
    bool pairSelection;
    bool movingPair;
    int64_t pairFrame;
    int32_t previousPairX;
    int32_t previousPairY;
    bool unlinkOnDelete;
    int32_t cameraPointer;
    int32_t previousPointerX;
    int32_t previousPointerY;
    bool distanceTargets;
    GDExtensionObjectList** spawnTarget;
    GDInstruction_RayMask** rayMasks;
};
extern const JavaRefs GDInstruction_refs;


GDInstruction* GDInstruction_new(GDSceneGlobals* scene, GDGlobals* game, BasicArrayList** channels, const char* type, bool inverted, const char** parameters);

void GDInstruction_init(GDInstruction* this, GDSceneGlobals* scene, GDGlobals* game, BasicArrayList** channels, const char* type, bool inverted, const char** parameters);


GDInstruction* GDInstruction_withDungeonObject(GDInstruction* this, const char* name, const char* image, GDExtensionObjectList* binding);

GDInstruction* GDInstruction_withRecolorFrames(GDInstruction* this, const char*** names);


GDInstruction* GDInstruction_withSliceSource(GDInstruction* this, const char* name, const char* resource);


GDInstruction* GDInstruction_withNamedObject(GDInstruction* this, const char* name, GDExtensionObjectList* binding);

GDInstruction* GDInstruction_withMaskAnchor(GDInstruction* this, double x, double y);

GDInstruction* GDInstruction_withCreateSource(GDInstruction* this, GDGameLayer** context);

GDInstruction* GDInstruction_withCollisionActionContext(GDInstruction* this, GDGameLayer** context, int32_t secondOffset);

GDInstruction* GDInstruction_withCollisionTargets(GDInstruction* this, int32_t node, GDGameLayer** context);

GDInstruction* GDInstruction_withChoices(GDInstruction* this, const char* name, int32_t* bounds);

GDInstruction* GDInstruction_withDrawingStyle(GDInstruction* this);

GDInstruction* GDInstruction_withSelectionBox(GDInstruction* this, GDExtensionObjectList* binding, int32_t color);


GDInstruction* GDInstruction_withMotionSetting(GDInstruction* this, double initial);

GDInstruction* GDInstruction_withRoomView(GDInstruction* this);

GDInstruction* GDInstruction_withFloodTiles(GDInstruction* this, GDExtensionObjectList* tiles);

GDInstruction* GDInstruction_withBubbleText(GDInstruction* this, GDExtensionObjectList* binding, const char* initial);

GDInstruction* GDInstruction_withBubbleColor(GDInstruction* this, const char* background, const char* tag);


GDInstruction* GDInstruction_withSatellite(GDInstruction* this, GDExtensionObjectList* binding);

GDInstruction* GDInstruction_withOrbit(GDInstruction* this, double quantity, double speed, double radiusX, double radiusY, double spin, double offset, double depth, bool fillGap);


GDInstruction* GDInstruction_withJoystick(GDInstruction* this, GDExtensionObjectList* binding);

GDInstruction* GDInstruction_withPoint(GDInstruction* this, int32_t x, int32_t y);

GDInstruction* GDInstruction_withInstanceFilters(GDInstruction* this, int32_t outputNode, int32_t* inputs);

GDInstruction* GDInstruction_withPositionFilter(GDInstruction* this, const char* target, bool horizontal, const char* op, const char* threshold, bool inverted);

int32_t GDInstruction_parameterCount(GDInstruction* this);

const char* GDInstruction_p(GDInstruction* this, int32_t index);

double GDInstruction_n(GDInstruction* this, int32_t index);


bool GDInstruction_executeAwaited(GDInstruction* this, GDNode** continuation);

bool GDInstruction_execute1(GDInstruction* this);

bool GDInstruction_executeIndex(GDInstruction* this, int32_t index);

bool GDInstruction_executePicked(GDInstruction* this, GDGameLayer** picked);

bool GDInstruction_executeLinkSource(GDInstruction* this, GDGameLayer** picked, int32_t slot);

bool GDInstruction_linkCreated(GDInstruction* this, GDGameLayer* created, GDGameLayer* source);

bool GDInstruction_scaleCreatedText(GDInstruction* this, GDGameLayer** created);

bool GDInstruction_executeExtension(GDInstruction* this, const char** names, void** objects, int32_t* ints, int64_t* longs, float* floats);

bool GDInstruction_storagePicked(GDInstruction* this, void* client, GDGameLayer** layers);

bool GDInstruction_storageExists(GDInstruction* this, void* client);

GDInstruction* GDInstruction_withSavedVariable(GDInstruction* this, const char* name, bool global);

GDInstruction* GDInstruction_withSavedSprite(GDInstruction* this, const char* name, GDExtensionObjectList* factory, bool standard, const char* profiles);

bool GDInstruction_storage(GDInstruction* this, AbeClientInformationInterface* client);


bool GDInstruction_readNumber(GDInstruction* this, JSONObject* record, const char* path);
















GDInstruction* GDInstruction_withSceneCondition(GDInstruction* this, GDNode* node, int32_t count);


GDInstruction* GDInstruction_withSettingsClient(GDInstruction* this, AbeClientInformationInterface* client);

GDInstruction* GDInstruction_withFloatingLabel(GDInstruction* this, double distance, double seconds);

GDInstruction* GDInstruction_afterDirectoryCreation(GDInstruction* this, const char* result);



GDInstruction* GDInstruction_withGamepadTester(GDInstruction* this, const char*** controls, int32_t width, int32_t height, int32_t sceneWidth, int32_t sceneHeight);





GDInstruction* GDInstruction_withAbsorptionSlots(GDInstruction* this, int32_t source, int32_t target);


GDInstruction* GDInstruction_withNumberFilter(GDInstruction* this, const char* name, const char* operator, const char* value, bool inverted);


GDInstruction* GDInstruction_withStringFilter(GDInstruction* this, const char* name, const char* operator, const char* text, bool inverted);

GDInstruction* GDInstruction_withCaptionFilter(GDInstruction* this, const char* operator, const char* text, bool inverted);



GDInstruction* GDInstruction_withAccumulatedForce(GDInstruction* this);

GDInstruction* GDInstruction_withBehaviorAction(GDInstruction* this, GDNode* node, const char** defaults);

GDInstruction* GDInstruction_withHealthDefaults(GDInstruction* this, const char* initial, const char* maximum);

GDInstruction* GDInstruction_withSwipe(GDInstruction* this, double seconds, double distance);

GDInstruction* GDInstruction_withBehaviorExpression(GDInstruction* this, const char* function, GDNode* node);

double GDInstruction_behaviorValue(GDInstruction* this, GDGameLayer* layer, const char* function, const char* argument);

GDInstruction* GDInstruction_withButtonFilter(GDInstruction* this, const char* type, bool inverted);


GDInstruction* GDInstruction_withPointerSelection(GDInstruction* this, const char* name);

GDInstruction* GDInstruction_withCollisionOrigin(GDInstruction* this, double x, double y);

GDInstruction* GDInstruction_withPointerSource(GDInstruction* this);

GDInstruction* GDInstruction_withPointerFilter(GDInstruction* this);

GDInstruction* GDInstruction_withCreatedMarchingField(GDInstruction* this, int32_t width, int32_t height);

GDInstruction* GDInstruction_withNewestStackMember(GDInstruction* this);

GDInstruction* GDInstruction_withCreatedOrbitTarget(GDInstruction* this);

GDInstruction* GDInstruction_withNewestInstance(GDInstruction* this);

GDInstruction* GDInstruction_withPlatformCollisionSelection(GDInstruction* this);

GDInstruction* GDInstruction_withIteratedCollisionTarget(GDInstruction* this);

GDInstruction* GDInstruction_withCollisionSlot(GDInstruction* this, int32_t slot);





bool GDInstruction_intersects(GDGameLayer* first, GDGameLayer* second);



GDInstruction* GDInstruction_withUnlinkOnDelete(GDInstruction* this);


void GDInstruction_link(GDGameLayer* first, GDGameLayer* second);









GDInstruction* GDInstruction_withCollisionPair(GDInstruction* this, int32_t output, bool moving);








GDInstruction* GDInstruction_withDistanceTargets(GDInstruction* this, int32_t output);


GDInstruction* GDInstruction_withNearestNode(GDInstruction* this, int32_t node);

GDInstruction* GDInstruction_withObjectSlot(GDInstruction* this, int32_t slot);




bool GDInstruction_around(double angle, double target, double tolerance);


bool GDInstruction_reflect(GDInstruction* this, GDExtensionObjectList* factory);


double GDInstruction_speedValue(GDInstruction* this, double current, int32_t operator);

bool GDInstruction_spawn(GDInstruction* this, int32_t index, GDGameLayer** picked, GDExtensionObjectList* target);

void GDInstruction_moveStackRange(ArrayList* destination, int32_t height, ArrayList* source, int32_t lower, int32_t upper);


int32_t GDInstruction_tintColor(const char* color);


int32_t GDInstruction_clamp(int32_t offset, int32_t min, int32_t max, int32_t size);

double GDInstruction_expressionProperty(GDInstruction* this, GDObject* anyType, const char* name);



bool GDInstruction_moveCamera(GDInstruction* this, bool horizontal);


double GDInstruction_hit(double x, double y, double dx, double dy, double left, double top, double right, double bottom, bool far);

double GDInstruction_boxHit(GDInstructionState* state, double distance, double left, double top, double right, double bottom, double z, double depth);


GDInstruction* GDInstruction_withRayMask(GDInstruction* this, const char* name, int32_t animation, double** polygons);

double GDInstruction_hitPolygon(double* points, double x, double y, double dx, double dy, bool far);


#define GDInstruction_execute(...) JAVA_OVERLOADED(GDInstruction_execute, __VA_ARGS__)
#define GDInstruction_adjusted(...) JAVA_OVERLOADED(GDInstruction_adjusted, __VA_ARGS__)
#define GDInstruction_new6 GDInstruction_new
#define GDInstruction_init6 GDInstruction_init
#ifndef GDInstruction_cardColor
#define GDInstruction_cardColor GDInstructionOperands_cardColor
#endif
#ifndef GDInstruction_cardId
#define GDInstruction_cardId GDInstructionOperands_cardId
#endif
#ifndef GDInstruction_setCardId
#define GDInstruction_setCardId GDInstructionOperands_setCardId
#endif
#ifndef GDInstruction_cardNumber
#define GDInstruction_cardNumber GDInstructionOperands_cardNumber
#endif
#ifndef GDInstruction_checkCard
#define GDInstruction_checkCard GDInstructionOperands_checkCard
#endif
#ifndef GDInstruction_sourceLayer
#define GDInstruction_sourceLayer GDInstructionOperands_sourceLayer
#endif
#ifndef GDInstruction_addPositionFilter
#define GDInstruction_addPositionFilter GDInstructionOperands_addPositionFilter
#endif
#ifndef GDInstruction_pickedCount
#define GDInstruction_pickedCount GDInstructionOperands_pickedCount
#endif
#ifndef GDInstruction_countInstances
#define GDInstruction_countInstances GDInstructionOperands_countInstances
#endif
#ifndef GDInstruction_collect
#define GDInstruction_collect GDInstructionOperands_collect
#endif
#ifndef GDInstruction_copyGridFields
#define GDInstruction_copyGridFields GDInstructionOperands_copyGridFields
#endif
#ifndef GDInstruction_collectScene
#define GDInstruction_collectScene GDInstructionOperands_collectScene
#endif
#ifndef GDInstruction_owner
#define GDInstruction_owner GDInstructionOperands_owner
#endif
#ifndef GDInstruction_unquote
#define GDInstruction_unquote GDInstructionOperands_unquote
#endif
#ifndef GDInstruction_compare
#define GDInstruction_compare GDInstructionOperands_compare
#endif
#ifndef GDInstruction_halfExtent
#define GDInstruction_halfExtent GDInstructionOperands_halfExtent
#endif
#ifndef GDInstruction_edgeCoordinate
#define GDInstruction_edgeCoordinate GDInstructionOperands_edgeCoordinate
#endif
#ifndef GDInstruction_movingCenter
#define GDInstruction_movingCenter GDInstructionOperands_movingCenter
#endif
#ifndef GDInstruction_distanceToClosestEdge
#define GDInstruction_distanceToClosestEdge GDInstructionOperands_distanceToClosestEdge
#endif
#ifndef GDInstruction_rectangleObjects
#define GDInstruction_rectangleObjects GDInstructionOperands_rectangleObjects
#endif
#ifndef GDInstruction_property
#define GDInstruction_property GDInstructionOperands_property
#endif
#ifndef GDInstruction_operator
#define GDInstruction_operator GDInstructionOperands_operator
#endif
#ifndef GDInstruction_term
#define GDInstruction_term GDInstructionOperands_term
#endif
#ifndef GDInstruction_path
#define GDInstruction_path GDInstructionOperands_path
#endif
#ifndef GDInstruction_scope
#define GDInstruction_scope GDInstructionOperands_scope
#endif
#ifndef GDInstruction_stringValue
#define GDInstruction_stringValue GDInstructionOperands_stringValue
#endif
#ifndef GDInstruction_variableText
#define GDInstruction_variableText GDInstructionOperands_variableText
#endif
#ifndef GDInstruction_channel
#define GDInstruction_channel GDInstructionOperands_channel
#endif
#ifndef GDInstruction_rgbMean
#define GDInstruction_rgbMean GDInstructionOperands_rgbMean
#endif
#ifndef GDInstruction_hslToRgb
#define GDInstruction_hslToRgb GDInstructionOperands_hslToRgb
#endif
#ifndef GDInstruction_cameraLayer
#define GDInstruction_cameraLayer GDInstructionOperands_cameraLayer
#endif
#ifndef GDInstruction_structurePath
#define GDInstruction_structurePath GDInstructionOperands_structurePath
#endif
#ifndef GDInstruction_objectText
#define GDInstruction_objectText GDInstructionOperands_objectText
#endif
#ifndef GDInstruction_choose
#define GDInstruction_choose GDInstructionOperands_choose
#endif
#ifndef GDInstruction_parseChoice
#define GDInstruction_parseChoice GDInstructionOperands_parseChoice
#endif
#ifndef GDInstruction_digits
#define GDInstruction_digits GDInstructionOperands_digits
#endif
#ifndef GDInstruction_text
#define GDInstruction_text GDInstructionOperands_text
#endif
#ifndef GDInstruction_numericVariable
#define GDInstruction_numericVariable GDInstructionOperands_numericVariable
#endif
#ifndef GDInstruction_groupCenter
#define GDInstruction_groupCenter GDInstructionOperands_groupCenter
#endif
#ifndef GDInstruction_betweenPositions
#define GDInstruction_betweenPositions GDInstructionOperands_betweenPositions
#endif
#ifndef GDInstruction_number
#define GDInstruction_number GDInstructionOperands_number
#endif
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstruction_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstruction_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_H_AFTER_STRUCT

#include "java/lang/reflect/Array.h"
#include "java/lang/reflect/Field.h"
#include "java/lang/reflect/Modifier.h"
#include "java/util/HashMap.h"
#include "java/util/IdentityHashMap.h"
#include "java/util/Map.h"
#include "java/util/ArrayList.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Float.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#include "java/lang/Runnable.h"
#include "java/lang/Number.h"
#include "org/allbinary/game/canvas/GDInstructionOperands.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDChatBubble.h")
#include "org/allbinary/game/layer/GDChatBubble.h"
#endif
#if __has_include("org/allbinary/game/layout/GDNode.h")
#include "org/allbinary/game/layout/GDNode.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneSave.h")
#include "org/allbinary/game/canvas/GDSceneSave.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
