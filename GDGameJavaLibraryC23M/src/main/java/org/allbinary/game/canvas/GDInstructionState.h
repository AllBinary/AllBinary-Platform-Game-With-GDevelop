#ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_H
#define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_H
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
typedef struct GDDialogueTree GDDialogueTree;
typedef struct GDInstructionVariables GDInstructionVariables;
typedef struct GDQuestUI GDQuestUI;
typedef struct GDVoiceRecognition GDVoiceRecognition;
typedef struct GDCurvePath GDCurvePath;
typedef struct GDShadowClones GDShadowClones;
typedef struct GDPanelControls GDPanelControls;
typedef struct GDEventForces GDEventForces;
typedef struct GDExtensionObjectList GDExtensionObjectList;
typedef struct GDTextInputFocus GDTextInputFocus;
typedef struct GDSettingsDialog GDSettingsDialog;
typedef struct GDSceneGlobals GDSceneGlobals;
typedef struct GDGlobals GDGlobals;
typedef struct GDObjectSpawner GDObjectSpawner;
typedef struct GDLinkedGrid GDLinkedGrid;
typedef struct GDNoise2D GDNoise2D;
typedef struct GDFieldPath GDFieldPath;
typedef struct GDRelativePointer GDRelativePointer;
typedef struct GDSceneSave GDSceneSave;
typedef struct GDFlock GDFlock;
typedef struct GDDeviceVibration GDDeviceVibration;
typedef struct GDPositionTweens GDPositionTweens;
typedef struct GDTopDownMotion GDTopDownMotion;
typedef struct GDRoomCamera GDRoomCamera;
typedef struct GDRtsSelection GDRtsSelection;
typedef struct GDPathMotion GDPathMotion;
typedef struct GDFlash GDFlash;
typedef struct GDPlatformMotion GDPlatformMotion;
typedef struct GDHedgehogMotion GDHedgehogMotion;
typedef struct GDPhysicsWorld GDPhysicsWorld;
typedef struct GDJointConnector GDJointConnector;
typedef struct GDInstruction GDInstruction;
typedef struct ABToGBUtil ABToGBUtil;
typedef struct GDInstanceSelection GDInstanceSelection;
typedef struct GDInstructionOperands GDInstructionOperands;
typedef struct Canvas Canvas;
typedef struct JSONPersistance JSONPersistance;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDStrokeSurface GDStrokeSurface;
typedef struct GDLightMap GDLightMap;
typedef struct GDRichText GDRichText;
typedef struct AllBinaryLayer AllBinaryLayer;
typedef struct GDViewControl GDViewControl;
typedef struct GDUtil GDUtil;
typedef struct GDObject GDObject;
typedef struct GDWorldImage GDWorldImage;
typedef struct GDButtonEffect GDButtonEffect;
typedef struct GDBitmapText GDBitmapText;
typedef struct GDNode GDNode;
typedef struct GDPointer GDPointer;
typedef struct GPoint GPoint;
typedef struct RectangleCollisionUtil RectangleCollisionUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct AllBinaryGameLayerManager AllBinaryGameLayerManager;
typedef struct BasicColor BasicColor;
typedef struct AbeClientInformationInterface AbeClientInformationInterface;
typedef struct JSONObject JSONObject;
typedef struct JSONTokener JSONTokener;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/io/ByteArrayOutputStream.h"
#include "java/io/InputStream.h"
#include "java/io/OutputStream.h"
#include "java/net/HttpURLConnection.h"
#include "java/net/URL.h"
#include "java/util/ArrayList.h"
#include "java/util/ArrayDeque.h"
#include "java/util/HashMap.h"
#include "java/util/Iterator.h"
#include "java/util/HashSet.h"
#include "java/util/Random.h"
#include "java/util/WeakHashMap.h"
#include "java/util/concurrent/ConcurrentLinkedQueue.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Character.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#include "java/lang/Thread.h"
#include "java/lang/Runnable.h"
#include "java/lang/Number.h"
#pragma pop_macro("C23_STRUCT_ONLY")
typedef struct GDSettingsDialog_Values GDSettingsDialog_Values;
typedef struct GDSettingsDialog_Values GDSettingsDialog_Values;
typedef struct GDLinkedGrid_Motion GDLinkedGrid_Motion;
typedef struct GDGlobals_Channel GDGlobals_Channel;
typedef struct GDGlobals_Channel GDGlobals_Channel;
typedef struct GDGlobals_Channel GDGlobals_Channel;
typedef struct GDGlobals_Channel GDGlobals_Channel;
typedef struct GDGlobals_Channel GDGlobals_Channel;

// Mutable state shared by the instruction nodes of one scene. 
typedef struct GDInstructionState_Swipe GDInstructionState_Swipe;
typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
typedef struct GDInstructionState_Drag GDInstructionState_Drag;
typedef struct GDInstructionState_DragOrigin GDInstructionState_DragOrigin;
typedef struct GDInstructionState_OrientationSource GDInstructionState_OrientationSource;
typedef struct GDInstructionState_ObjectTimer GDInstructionState_ObjectTimer;
typedef struct GDInstructionState_DeferredCall GDInstructionState_DeferredCall;
typedef struct GDInstructionState_LinkedPress GDInstructionState_LinkedPress;
typedef struct GDInstructionState_Attachment GDInstructionState_Attachment;
typedef struct GDInstructionState_Fade GDInstructionState_Fade;
typedef struct GDInstructionState_Response GDInstructionState_Response;
typedef struct GDInstructionState GDInstructionState;
struct GDInstructionState {
    GDDialogueTree* dialogue;
    AllBinaryGameLayerManager* layerManager;
    GDInstructionVariables* variables;
    GDQuestUI* quests;
    HashMap* layerTimeScale;
    HashMap* cameraZooms;
    HashSet* dungeonLayers;
    HashMap* cameraAngles;
    HashMap* cameraX;
    HashMap* cameraY;
    WeakHashMap* originalColors;
    WeakHashMap* effects;
    HashMap* storage;
    HashSet* down;
    HashSet* pressed;
    HashSet* released;
    HashSet* releasedControllers;
    GDVoiceRecognition* voiceRecognition;
    HashMap* controllerPresses;
    HashMap* controllerReleases;
    HashMap* heldButtons;
    HashMap* controllerDown;
    bool sceneStarted;
    ArrayList* fades;
    ConcurrentLinkedQueue* responses;
    HashSet* heldEvents;
    bool opened;
    bool resumed;
    bool touchStarted;
    WeakHashMap* attracted;
    GDCurvePath* curves;
    GDInstructionState_Swipe* swipe;
    GDInstructionState_Swipe* objectSwipe;
    ArrayList* touchStarts;
    HashSet* touchEnds;
    HashMap* layerListMap;
    HashMap* touchPoints;
    HashMap* structureStrings;
    const char* clickedObject;
    HashMap* pressedPoints;
    ArrayList* clickStarts;
    ArrayList* clickEnds;
    HashMap* layersVisible;
    WeakHashMap* disabledBehaviors;
    ArrayList* bombCandidates;
    WeakHashMap* stacks;
    WeakHashMap* flipNames;
    HashMap* spritePoints;
    WeakHashMap* reflections;
    int32_t pressedButton;
    int64_t pressNumber;
    int32_t randomIndex;
    int64_t selectorStart;
    WeakHashMap* switches;
    WeakHashMap* previousSwitches;
    const char* selectedTool;
    HashMap* shadows;
    GDPanelControls* panelControls;
    GDEventForces* eventForces;
    HashMap* joystickPads;
    HashMap* stickAngles;
    HashMap* touchSticks;
    GPoint* idlePoint;
    GDSettingsDialog_Values* dialogs;
    HashMap* titleClicks;
    WeakHashMap* orbits;
    HashMap* sceneFractions;
    HashMap* eventNumbers;
    bool groupCamera;
    HashMap* drags;
    HashSet* dropped;
    WeakHashMap* dragOrigins;
    HashMap* dragReturns;
    HashSet* cancelledDrags;
    WeakHashMap* spawners;
    WeakHashMap* linkMotion;
    WeakHashMap* sliderValues;
    WeakHashMap* sliderMaximum;
    ArrayList* viewControls;
    HashMap* controlPointers;
    int32_t sampledX;
    int32_t sampledY;
    int32_t sampledColor;
    bool sampled;
    ArrayList* strokeLayers;
    int32_t strokeBackground;
    bool displayImageUnavailable;
    GDNoise2D* noise;
    WeakHashMap* fieldPaths;
    HashMap* noiseFrequencies;
    HashMap* noiseOctaves;
    HashMap* noisePersistence;
    HashMap* noiseLacunarity;
    double rayX;
    double rayY;
    double rayZ;
    double rayDX;
    double rayDY;
    double rayDZ;
    double intersectionX;
    double intersectionY;
    bool hasViewRay;
    double cameraPitch;
    double cameraYaw;
    GDRelativePointer* relativePointer;
    double timeScale;
    double dialogueDelta;
    bool orientationListening;
    bool orientationAvailable;
    bool orientationFromDevice;
    double alpha;
    double beta;
    double gamma;
    GDSceneSave* saves;
    GDFlock* flock;
    GDDeviceVibration* vibration;
    int64_t sceneMillis;
    WeakHashMap* objectTimers;
    GDPositionTweens* tweens;
    int64_t cursorSampleFrame;
    int64_t lastCursorMotion;
    int32_t cursorX;
    int32_t cursorY;
    bool movedCursor;
    ArrayList* deferred;
    HashMap* timerStarts;
    HashMap* pausedTimers;
    double sceneRemainder;
    HashMap* layerRemainders;
    HashMap* layerDeltas;
    ArrayDeque* frameTimes;
    double framesPerSecond;
    int64_t frameIndex;
    int32_t generation;
    GDLightMap* lights;
    GDTopDownMotion* topDown;
    GDRoomCamera* roomCamera;
    GDRtsSelection* unitSelection;
    HashMap* sliderNumbers;
    GDPathMotion* paths;
    GDPathMotion* navigation;
    WeakHashMap* flashes;
    GDPlatformMotion* platforms;
    GDHedgehogMotion* hedgehog;
    ArrayList* worlds;
    WeakHashMap* jointConnectors;
    int32_t externalX;
    int32_t externalY;
    HashMap* worldImages;
    HashMap* followedViews;
    HashMap* followLimits;
    int32_t lastPressedCode;
    bool keySeen;
    int32_t polledLetters;
    HashMap* controllerNames;
    HashMap* controllerButtons;
    HashMap* lastButtonIds;
    HashMap* stickPositions;
    bool pollsSpace;
    bool pollsControl;
    HashMap* releasedGroups;
    ArrayDeque* linkedPresses;
    HashMap* nearestByNode;
    Random* instanceRandom;
    HashMap* instancePicks;
    WeakHashMap* oscillations;
    WeakHashMap* attachments;
    HashMap* depthOffsets;
    HashMap* creationDepths;
    bool initialDepthPending;
    bool initialDepthChecked;
};
extern const JavaRefs GDInstructionState_refs;

extern GDInstructionState_OrientationSource* GDInstructionState_orientationSource;
static constexpr int32_t GDInstructionState_NO_PHYSICS_POINTER = ((int32_t) 0x80000000u);

GDInstructionState* GDInstructionState_new(void);
void GDInstructionState_init(GDInstructionState* this);
#define GDInstructionState_new0 GDInstructionState_new
#define GDInstructionState_init0 GDInstructionState_init

double GDInstructionState_cameraZoom(GDInstructionState* this, const char* layer);

void GDInstructionState_setCameraZoom(GDInstructionState* this, const char* layer, double zoom);

void GDInstructionState_copyCameraAngle(GDInstructionState* this, const char* source, const char* destination);

int32_t GDInstructionState_cameraLeft(GDInstructionState* this, const char* layer);

int32_t GDInstructionState_cameraTop(GDInstructionState* this, const char* layer);

void GDInstructionState_installVoiceRecognition(GDInstructionState* this, GDVoiceRecognition* service);

bool GDInstructionState_firstMatch(GDInstructionState* this, int32_t event, bool active);

bool GDInstructionState_booleanArgument(GDInstructionState* this, void** values, int32_t* numbers, int32_t index);

int32_t GDInstructionState_swipePoint(GDInstructionState* this, const char* expression);

bool GDInstructionState_layerVisible(GDInstructionState* this, const char* name);

void GDInstructionState_setLayerVisible(GDInstructionState* this, const char* name, bool visible);

void GDInstructionState_initiallyHidden(GDInstructionState* this, const char* name);



void GDInstructionState_enableBehavior(GDInstructionState* this, GDGameLayer* layer, const char* behavior, bool enabled);

void GDInstructionState_initializeBombPlayer(GDInstructionState* this, GDGameLayer* layer, const char* behavior, double id, double capacity, double range, const char* bombKey);

bool GDInstructionState_enabled(GDInstructionState* this, GDGameLayer* layer, const char* behavior);

ArrayList* GDInstructionState_stack(GDInstructionState* this, GDGameLayer* owner);

void GDInstructionState_configureFlip(GDInstructionState* this, GDGameLayer* layer, const char* front, const char* back);

bool GDInstructionState_flipped(GDInstructionState* this, GDGameLayer* layer);

void GDInstructionState_flip(GDInstructionState* this, GDGameLayer* layer, bool back);

bool GDInstructionState_needsSpritePoints(GDInstructionState* this);

void GDInstructionState_registerPoint6(GDInstructionState* this, const char* name, int32_t animation, const char* point, int32_t x, int32_t y);

void GDInstructionState_registerPoint8(GDInstructionState* this, const char* name, int32_t animation, const char* point, int32_t x, int32_t y, int32_t originX, int32_t originY);

bool GDInstructionState_hasOffsetOrigin(GDInstructionState* this, GDObject* anyType, const char* point);

int32_t GDInstructionState_spriteWorldPoint(GDInstructionState* this, GDObject* anyType, const char* point, bool horizontal);

int32_t GDInstructionState_pointOffset(GDInstructionState* this, GDGameLayer* layer, const char* point, int32_t axis, int32_t fallback);

bool GDInstructionState_pointerDown2(GDInstructionState* this, const char* name);

int64_t GDInstructionState_pressNumber(GDInstructionState* this);

bool GDInstructionState_touchBeganOnSide(GDInstructionState* this, bool left, int32_t width);

bool GDInstructionState_pointerDown1(GDInstructionState* this);

int32_t GDInstructionState_randomIndex(GDInstructionState* this);

bool GDInstructionState_chooseRandom(GDInstructionState* this, BasicArrayList* layers, int32_t visibility);

int32_t GDInstructionState_pressedCenter(GDInstructionState* this, BasicArrayList* objects, bool horizontal, int32_t fallback);

bool GDInstructionState_startingSelectors(GDInstructionState* this);

void GDInstructionState_updateSelector(GDInstructionState* this, GDGameLayer* layer);

bool GDInstructionState_pressingAny(GDInstructionState* this, BasicArrayList* objects);

bool GDInstructionState_hasPointerInput(GDInstructionState* this);

void GDInstructionState_updateSwitch(GDInstructionState* this, GDGameLayer* layer, bool initial);

void GDInstructionState_setSwitch(GDInstructionState* this, GDGameLayer* layer, bool checked);

bool GDInstructionState_checked(GDInstructionState* this, GDGameLayer* layer);

bool GDInstructionState_justSwitched(GDInstructionState* this, GDGameLayer* layer, bool value);

void GDInstructionState_registerTouchStick(GDInstructionState* this, int32_t player, const char* identifier, BasicArrayList* layers);

double GDInstructionState_touchStick(GDInstructionState* this, int32_t player, const char* identifier, bool angle);


double GDInstructionState_joystick(GDInstructionState* this, GDGameLayer* layer, bool angle);

void GDInstructionState_activateJoystick(GDInstructionState* this, GDGameLayer* layer, GDExtensionObjectList* pad);

int32_t GDInstructionState_pressingX(GDInstructionState* this, GDGameLayer* layer);

bool GDInstructionState_pressedOutside(GDInstructionState* this, GDGameLayer* layer);

bool GDInstructionState_pressing(GDInstructionState* this, GDGameLayer* layer);

bool GDInstructionState_overPointer(GDInstructionState* this, GDGameLayer* layer, int32_t x, int32_t y);

bool GDInstructionState_hovered(GDInstructionState* this, GDGameLayer* layer, int32_t x, int32_t y);

int32_t GDInstructionState_clickedIndex(GDInstructionState* this, BasicArrayList* layers);

void GDInstructionState_updateInputFocus(GDInstructionState* this, GDGameLayer* layer);


int32_t GDInstructionState_dialogCoordinate(GDInstructionState* this, GDGameLayer* layer, bool horizontal);

int32_t GDInstructionState_titleHit(GDInstructionState* this, GDGameLayer* layer, int32_t* bounds);

bool GDInstructionState_choiceClicked(GDInstructionState* this, GDGameLayer* layer, int32_t* bounds);

bool GDInstructionState_hasDialogueClick(GDInstructionState* this);

bool GDInstructionState_clicked(GDInstructionState* this, GDGameLayer* layer);


bool GDInstructionState_overNamedObjects(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* name, GPoint* point);

bool GDInstructionState_usesGroupCamera(GDInstructionState* this, const char* layer);

bool GDInstructionState_dragCancelled(GDInstructionState* this, GDGameLayer* layer);

void GDInstructionState_cancelDrag(GDInstructionState* this, GDGameLayer* layer, int64_t duration, const char* easing);


bool GDInstructionState_dragging(GDInstructionState* this, GDGameLayer* layer, const char* behavior);

bool GDInstructionState_dropped(GDInstructionState* this, GDGameLayer* layer);

void GDInstructionState_beginDrag(GDInstructionState* this, int32_t id, BasicArrayList* candidates, const char* behavior, double originX, double originY);

void GDInstructionState_startTouch(GDInstructionState* this, int32_t id, GPoint* point);

void GDInstructionState_moveTouch(GDInstructionState* this, int32_t id, GPoint* point, bool ended);

void GDInstructionState_updateButton(GDInstructionState* this, GDGameLayer* layer, const char* type, const char* asset, const char* idle, const char* focused, const char* pressed, const char* easeIn, const char* easeOut, int64_t fadeIn, int64_t fadeOut, int32_t thickness, const char* outline, int32_t x, int32_t y);

GDObjectSpawner* GDInstructionState_spawner(GDInstructionState* this, GDGameLayer* layer);

void GDInstructionState_stepLinkedPaths(GDInstructionState* this, BasicArrayList* layers, const char* behavior, int64_t elapsed, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset);

void GDInstructionState_stepTurrets(GDInstructionState* this, BasicArrayList* layers, const char* name, int64_t elapsed);

void GDInstructionState_updateAbilities(GDInstructionState* this, GDGameLayer* layer);

void GDInstructionState_updateScroll(GDInstructionState* this, GDGameLayer* layer);

bool GDInstructionState_pinching(GDInstructionState* this);

double GDInstructionState_pinchCenter(GDInstructionState* this, bool horizontal, const char* layer);

int32_t GDInstructionState_startedTouches(GDInstructionState* this);

bool GDInstructionState_hasPointer(GDInstructionState* this, int32_t id);

int32_t GDInstructionState_startedId(GDInstructionState* this, int32_t index);

bool GDInstructionState_hasTouchEnded(GDInstructionState* this);

bool GDInstructionState_ended(GDInstructionState* this, int32_t id);

int32_t GDInstructionState_touchCoordinate(GDInstructionState* this, int32_t id, bool horizontal);

bool GDInstructionState_draggingControl(GDInstructionState* this, GDGameLayer* layer);

bool GDInstructionState_hasViewControl(GDInstructionState* this, GDGameLayer* layer);

void GDInstructionState_addViewControl(GDInstructionState* this, GDGameLayer* layer);


void GDInstructionState_addStrokeSurface(GDInstructionState* this, GDGameLayer* layer, int32_t width, int32_t height, int32_t background, int32_t color);

bool GDInstructionState_renderStroke(GDInstructionState* this, GDGameLayer* source, GDGameLayer* target);

void GDInstructionState_forgetStroke(GDInstructionState* this, GDGameLayer* layer);


int32_t GDInstructionState_channel4(GDInstructionState* this, const char* function, int32_t x, int32_t y);

void GDInstructionState_addFieldPath(GDInstructionState* this, GDGameLayer* layer, double width, double height, double minimumLength);

double GDInstructionState_noise2d(GDInstructionState* this, const char* generator, double x, double y);

void GDInstructionState_setViewRay(GDInstructionState* this, double x, double y, double z, double dx, double dy, double dz);

void GDInstructionState_listenForOrientation(GDInstructionState* this, bool enabled);

bool GDInstructionState_orientationActive(GDInstructionState* this);

void GDInstructionState_orientationSample(GDInstructionState* this, double heading, double pitch, double roll);


double GDInstructionState_orientationAlpha(GDInstructionState* this);

double GDInstructionState_orientationBeta(GDInstructionState* this);

double GDInstructionState_orientationGamma(GDInstructionState* this);


void GDInstructionState_resetObjectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name);

void GDInstructionState_pauseObjectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name, bool paused);


bool GDInstructionState_objectTimerPaused(GDInstructionState* this, GDGameLayer* layer, const char* name);

bool GDInstructionState_objectTimerReached(GDInstructionState* this, GDGameLayer* layer, const char* name, double seconds);

double GDInstructionState_readObjectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name);

void GDInstructionState_removeObjectTimer(GDInstructionState* this, GDGameLayer* layer, const char* name);

double GDInstructionState_objectSeconds(GDInstructionState* this, GDGameLayer* layer, const char* name);

int64_t GDInstructionState_sceneTime(GDInstructionState* this);

bool GDInstructionState_cursorMoving(GDInstructionState* this, int32_t x, int32_t y);

bool GDInstructionState_cursorStill(GDInstructionState* this, int32_t x, int32_t y, double seconds);

void GDInstructionState_afterSeconds3_1(GDInstructionState* this, double seconds, Runnable* action);

void GDInstructionState_afterSeconds3_2(GDInstructionState* this, double seconds, GDNode* action);


void GDInstructionState_removeTimer(GDInstructionState* this, const char* timer);

bool GDInstructionState_timerPaused(GDInstructionState* this, const char* timer);

void GDInstructionState_pauseTimer(GDInstructionState* this, const char* timer, bool paused);

void GDInstructionState_resetTimer(GDInstructionState* this, const char* timer);

bool GDInstructionState_repeatEvery(GDInstructionState* this, const char* timer, double interval);

double GDInstructionState_timerSeconds(GDInstructionState* this, const char* timer);

void GDInstructionState_recordFrame(GDInstructionState* this, int64_t now);

double GDInstructionState_frameRate(GDInstructionState* this);

void GDInstructionState_showFrameRate(GDInstructionState* this, BasicArrayList* labels, const char* prefix, int32_t decimals);

int64_t GDInstructionState_frameIndex(GDInstructionState* this);

int64_t GDInstructionState_beginFrame2(GDInstructionState* this, int64_t elapsed);

int64_t GDInstructionState_beginFrame3(GDInstructionState* this, int64_t elapsed, int32_t minimumFPS);

int64_t GDInstructionState_layerDelta(GDInstructionState* this, const char* layer, int64_t elapsed);

void GDInstructionState_open(GDInstructionState* this);

GDFlash* GDInstructionState_flash(GDInstructionState* this, GDGameLayer* layer, const char* behavior, const char* kind, double period);

void GDInstructionState_updateFlash(GDInstructionState* this, GDGameLayer* layer, const char* behavior, const char* kind, double period, int64_t delta);

const char** GDInstructionState_childKeys(GDInstructionState* this, GDSceneGlobals* scene, const char* path);

bool GDInstructionState_bindNestedChild(GDInstructionState* this, GDSceneGlobals* scene, const char* path, const char* key, const char* keyVariable, const char* valueVariable);

const char** GDInstructionState_structureKeys(GDInstructionState* this, void* structure, const char** declared);

int32_t GDInstructionState_childCount(GDInstructionState* this, GDSceneGlobals* scene, const char* name);

bool GDInstructionState_bindArrayChild(GDInstructionState* this, GDSceneGlobals* scene, const char* name, int32_t index, const char* keyVariable, const char* valueVariable);

bool GDInstructionState_bindChild(GDInstructionState* this, GDSceneGlobals* scene, void* structure, const char* key, const char* keyVariable, const char* valueVariable);

bool GDInstructionState_hasPhysics(GDInstructionState* this);

GDJointConnector* GDInstructionState_jointConnector(GDInstructionState* this, GDGameLayer* marker);

void GDInstructionState_placeExternalLayout(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, GDNode* layout, const char* x, const char* y);

void GDInstructionState_offsetExternalObject(GDInstructionState* this, GDObject* anyType);

GDPhysicsWorld* GDInstructionState_physics(GDInstructionState* this);


int32_t GDInstructionState_physicsPress(GDInstructionState* this, GDGameLayer* layer);

bool GDInstructionState_physicsHeld(GDInstructionState* this, int32_t id);

double GDInstructionState_physicsPointer(GDInstructionState* this, GDGameLayer* layer, int32_t id, bool start, bool horizontal);

bool GDInstructionState_pointerReleased(GDInstructionState* this, const char* button);


GDWorldImage** GDInstructionState_worldImage(GDInstructionState* this, const char* resource);

void GDInstructionState_spriteEffect(GDInstructionState* this, GDGameLayer* layer, const char* resource, const char* name, const char* type, double size, const char* color);

void GDInstructionState_limitFollow(GDInstructionState* this, const char* layer, int32_t left, int32_t top, int32_t right, int32_t bottom, int32_t width, int32_t height);

int32_t GDInstructionState_projectedOrigin(GDInstructionState* this, const char* layer, bool horizontal);

void GDInstructionState_follow(GDInstructionState* this, BasicArrayList* layers, int32_t halfWidth, int32_t halfHeight, int64_t elapsed, bool horizontal, bool vertical, double offsetX, double offsetY, double left, double right, double up, double down);

void GDInstructionState_easeView(GDInstructionState* this, const char* name, double left, double top, double targetZoom, double ratio);

void GDInstructionState_centerWorldView(GDInstructionState* this, const char* name, int32_t x, int32_t y);


void GDInstructionState_reset(GDInstructionState* this);

int32_t GDInstructionState_polledLetterMask(GDInstructionState* this);

const char* GDInstructionState_lastPressedKey(GDInstructionState* this);

void GDInstructionState_gamepadButtonState(GDInstructionState* this, int32_t player, const char* controller, const char* layout, const char* button, int32_t id, bool held);

int32_t GDInstructionState_gamepadCount(GDInstructionState* this);

bool GDInstructionState_buttonHeld(GDInstructionState* this, int32_t player, const char* button);

bool GDInstructionState_buttonReleased(GDInstructionState* this, int32_t player, const char* button);

double GDInstructionState_stick4(GDInstructionState* this, int32_t player, const char* name, bool angle);

bool GDInstructionState_anyGamepadButtonReleased(GDInstructionState* this, int32_t player);

bool GDInstructionState_gamepadJustPressed(GDInstructionState* this, int32_t player, const char* button);

void GDInstructionState_gamepadButton6(GDInstructionState* this, int32_t player, const char* controller, const char* layout, const char* button, int32_t id);

int32_t GDInstructionState_lastButtonId(GDInstructionState* this, int32_t player);

void GDInstructionState_gamepadStick(GDInstructionState* this, int32_t player, const char* controller, bool right, float x, float y);

float GDInstructionState_axisValue(GDInstructionState* this, int32_t player, const char* stick, const char* direction);

void GDInstructionState_gamepadButton5(GDInstructionState* this, int32_t player, const char* controller, const char* layout, const char* button);

void GDInstructionState_disconnectGamepad(GDInstructionState* this, int32_t player);

const char* GDInstructionState_gamepadType(GDInstructionState* this, int32_t player);

const char* GDInstructionState_lastGamepadButton(GDInstructionState* this, int32_t player, const char* layout);

void GDInstructionState_updateTextEntries(GDInstructionState* this, BasicArrayList* entries);

void GDInstructionState_key(GDInstructionState* this, int32_t code, bool held);

bool GDInstructionState_justPressed(GDInstructionState* this, const char* name);

bool GDInstructionState_held(GDInstructionState* this, const char* name);

bool GDInstructionState_anyKeyPressed(GDInstructionState* this);

bool GDInstructionState_anyKeyReleased(GDInstructionState* this);

bool GDInstructionState_justReleased(GDInstructionState* this, const char* name);

bool GDInstructionState_pollsPhysicalKey(GDInstructionState* this, int32_t code);


bool GDInstructionState_beginLinkedPress(GDInstructionState* this, GDSceneGlobals* scene, const char* sourceName, const char* targetName, int32_t pointerId, GDGameLayer** slots, int32_t sourceSlot, int32_t targetSlot);

void GDInstructionState_endLinkedPress(GDInstructionState* this);

bool GDInstructionState_pickPressedGroup(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* group, const char* button);

bool GDInstructionState_pickGroupAt(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* group, int32_t x, int32_t y);

GDGameLayer* GDInstructionState_groupPick(GDInstructionState* this, const char* group);

void GDInstructionState_endGroupPick(GDInstructionState* this, const char* group);

bool GDInstructionState_deleteGroupPick(GDInstructionState* this, const char* group);

int32_t GDInstructionState_pickAt(GDInstructionState* this, BasicArrayList* layers, int32_t x, int32_t y);

GDGameLayer** GDInstructionState_selectedLayers(GDInstructionState* this, GDSceneGlobals* scene, const char* name, int32_t node);

GDInstanceSelection* GDInstructionState_picks(GDInstructionState* this, int32_t node);

bool GDInstructionState_isPicked(GDInstructionState* this, int32_t node, GDGameLayer* layer);

GDGameLayer* GDInstructionState_pickedLayer(GDInstructionState* this, GDSceneGlobals* scene, const char* name, int32_t node);

void GDInstructionState_finishFrame(GDInstructionState* this);

void GDInstructionState_setLoopIndex(GDInstructionState* this, const char* key, int32_t index);

int32_t GDInstructionState_eventNumber(GDInstructionState* this, const char* key);

int32_t GDInstructionState_structureNumber(GDInstructionState* this, const char* array, const char* index, const char* key);

const char* GDInstructionState_readText(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* expression);

int32_t GDInstructionState_readColor(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* expression);

int32_t GDInstructionState_readNumber(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* expression);

double GDInstructionState_readDecimal(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* expression);

int32_t GDInstructionState_repeatExtensionCount(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, GDNode* expression, const char* argument);

int32_t GDInstructionState_repeatCount(GDInstructionState* this, GDSceneGlobals* scene, GDGlobals* game, const char* expression);

void GDInstructionState_sineMotion(GDInstructionState* this, BasicArrayList* layers, const char* behavior, double x, double y, double horizontal, double vertical, double speedX, double speedY, double phaseX, double phaseY, int64_t elapsed);

bool GDInstructionState_attached(GDInstructionState* this, GDGameLayer* child, GDGameLayer* base);

void GDInstructionState_stick3(GDInstructionState* this, GDGameLayer* child, GDGameLayer* base);

void GDInstructionState_unstick(GDInstructionState* this, GDGameLayer* child);

void GDInstructionState_updateAttachments(GDInstructionState* this);

void GDInstructionState_registerPlacementDepth(GDInstructionState* this, GDObject* anyType, int32_t logicalDepth, bool zeroDefault);

int32_t GDInstructionState_layerDepthOffset(GDInstructionState* this, const char* layer);

int32_t GDInstructionState_creationDepth(GDInstructionState* this, const char* layer);

void GDInstructionState_sortByY(GDInstructionState* this, GDGameLayer* layer);

void GDInstructionState_updateDepth(GDInstructionState* this, GDGameLayer* layer);


void GDInstructionState_update(GDInstructionState* this, GDSceneGlobals* scene);

void GDInstructionState_channel6(GDInstructionState* this, GDGlobals* game, int32_t index, const char* action, int32_t volume, double seconds);

HashMap* GDInstructionState_effects(GDInstructionState* this, GDGameLayer* layer);

void GDInstructionState_deleteStorage(GDInstructionState* this, const char* name, AbeClientInformationInterface* client);

void GDInstructionState_unloadStorage(GDInstructionState* this, const char* name);

void GDInstructionState_storeValue(GDInstructionState* this, const char* name, JSONObject* record, const char* path, void* value, AbeClientInformationInterface* client);

void GDInstructionState_refreshStorage(GDInstructionState* this, const char* name, JSONObject* record);

JSONObject* GDInstructionState_load(GDInstructionState* this, const char* name, AbeClientInformationInterface* client, bool cache);

void GDInstructionState_request(GDInstructionState* this, const char* url, const char* body, const char* method, const char* contentType, const char* result, const char* error, GDNode** continuation);
#define GDInstructionState_inside(...) JAVA_OVERLOADED(GDInstructionState_inside, __VA_ARGS__)
#define GDInstructionState_registerPoint(...) JAVA_OVERLOADED(GDInstructionState_registerPoint, __VA_ARGS__)
#define GDInstructionState_pointerDown(...) JAVA_OVERLOADED(GDInstructionState_pointerDown, __VA_ARGS__)
#define GDInstructionState_channel(...) JAVA_OVERLOADED(GDInstructionState_channel, __VA_ARGS__)
#define GDInstructionState_afterSeconds(...) JAVA_OVERLOADED(GDInstructionState_afterSeconds, __VA_ARGS__)
#define GDInstructionState_afterSeconds3(a1, a2, a3) _Generic((a3), Runnable*: GDInstructionState_afterSeconds3_1, nullptr_t: GDInstructionState_afterSeconds3_1, GDNode*: GDInstructionState_afterSeconds3_2, default: GDInstructionState_afterSeconds3_2)(a1, a2, a3)
#define GDInstructionState_beginFrame(...) JAVA_OVERLOADED(GDInstructionState_beginFrame, __VA_ARGS__)
#define GDInstructionState_stick(...) JAVA_OVERLOADED(GDInstructionState_stick, __VA_ARGS__)
#define GDInstructionState_gamepadButton(...) JAVA_OVERLOADED(GDInstructionState_gamepadButton, __VA_ARGS__)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

// The SwipeGesture extension tracks a single left button or touch in scene time.
typedef struct GDInstructionState_Swipe GDInstructionState_Swipe;
struct GDInstructionState_Swipe {
    bool enabled;
    bool active;
    int32_t pointer;
    int64_t start;
    int64_t end;
    int64_t endFrame;
    int32_t x;
    int32_t y;
    int32_t lastX;
    int32_t lastY;
    const char* layer;
};
extern const JavaRefs GDInstructionState_Swipe_refs;


GDInstructionState_Swipe* GDInstructionState_Swipe_new(void);
void GDInstructionState_Swipe_init(GDInstructionState_Swipe* this);
#define GDInstructionState_Swipe_new0 GDInstructionState_Swipe_new
#define GDInstructionState_Swipe_init0 GDInstructionState_Swipe_init
    
void GDInstructionState_Swipe_begin(GDInstructionState_Swipe* this, int32_t pointer, GPoint* point, int64_t now);
    
void GDInstructionState_Swipe_move(GDInstructionState_Swipe* this, int32_t pointer, GPoint* point, bool ended, int64_t now, int64_t frame);
    
double GDInstructionState_Swipe_measure(GDInstructionState_Swipe* this, const char* expression);
    
const char* GDInstructionState_Swipe_average(GDInstructionState_Swipe* this, bool diagonal);
    
double GDInstructionState_Swipe_value(GDInstructionState_Swipe* this, const char* function, int64_t now);
    
bool GDInstructionState_Swipe_direction(GDInstructionState_Swipe* this, const char* expected);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_Swipe_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_Swipe_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDInstructionState_Orbit GDInstructionState_Orbit;
struct GDInstructionState_Orbit {
    double quantity;
    double speed;
    double radiusX;
    double radiusY;
    double spin;
    double angle;
    int32_t depth;
    bool fillGap;
    WeakHashMap* offsets;
};
extern const JavaRefs GDInstructionState_Orbit_refs;


GDInstructionState_Orbit* GDInstructionState_Orbit_new(void);
void GDInstructionState_Orbit_init(GDInstructionState_Orbit* this);
#define GDInstructionState_Orbit_new0 GDInstructionState_Orbit_new
#define GDInstructionState_Orbit_init0 GDInstructionState_Orbit_init
    
void GDInstructionState_Orbit_animate(GDInstructionState_Orbit* this, GDInstructionState* state, GDGameLayer* center, GDExtensionObjectList* factory, double seconds);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_Orbit_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_Orbit_register(void);
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#pragma pop_macro("C23_STRUCT_ONLY")

typedef struct GDInstructionState_OrientationSource GDInstructionState_OrientationSource;
struct GDInstructionState_OrientationSource {
    char unused;
};
extern const JavaRefs GDInstructionState_OrientationSource_refs;


GDInstructionState_OrientationSource* GDInstructionState_OrientationSource_new(void);
void GDInstructionState_OrientationSource_init(GDInstructionState_OrientationSource* this);
#define GDInstructionState_OrientationSource_new0 GDInstructionState_OrientationSource_new
#define GDInstructionState_OrientationSource_init0 GDInstructionState_OrientationSource_init
    
void GDInstructionState_OrientationSource_update(GDInstructionState_OrientationSource* this, GDInstructionState* state, bool listening);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDInstructionState_OrientationSource_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDInstructionState_OrientationSource_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_H_AFTER_STRUCT

#include "java/io/ByteArrayOutputStream.h"
#include "java/io/InputStream.h"
#include "java/io/OutputStream.h"
#include "java/net/HttpURLConnection.h"
#include "java/net/URL.h"
#include "java/util/ArrayList.h"
#include "java/util/ArrayDeque.h"
#include "java/util/HashMap.h"
#include "java/util/Iterator.h"
#include "java/util/HashSet.h"
#include "java/util/Random.h"
#include "java/util/WeakHashMap.h"
#include "java/util/concurrent/ConcurrentLinkedQueue.h"
#include "java/lang/System.h"
#include "java/lang/Integer.h"
#include "java/lang/Long.h"
#include "java/lang/Character.h"
#include "java/lang/Double.h"
#include "java/lang/Boolean.h"
#include "java/lang/Thread.h"
#include "java/lang/Runnable.h"
#include "java/lang/Number.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDLightMap.h")
#include "org/allbinary/game/layer/GDLightMap.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
#if __has_include("org/allbinary/graphics/GPoint.h")
#include "org/allbinary/graphics/GPoint.h"
#endif
#if __has_include("org/allbinary/util/BasicArrayList.h")
#include "org/allbinary/util/BasicArrayList.h"
#endif
#if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColor.h")
#include "org/allbinary/graphics/color/BasicColor.h"
#endif
#if __has_include("org/json/me/JSONObject.h")
#include "org/json/me/JSONObject.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDialogueTree.h")
#include "org/allbinary/game/canvas/GDDialogueTree.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDQuestUI.h")
#include "org/allbinary/game/canvas/GDQuestUI.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDVoiceRecognition.h")
#include "org/allbinary/game/canvas/GDVoiceRecognition.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDCurvePath.h")
#include "org/allbinary/game/canvas/GDCurvePath.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDShadowClones.h")
#include "org/allbinary/game/canvas/GDShadowClones.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPanelControls.h")
#include "org/allbinary/game/canvas/GDPanelControls.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDEventForces.h")
#include "org/allbinary/game/canvas/GDEventForces.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDObjectSpawner.h")
#include "org/allbinary/game/canvas/GDObjectSpawner.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDLinkedGrid.h")
#include "org/allbinary/game/canvas/GDLinkedGrid.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDNoise2D.h")
#include "org/allbinary/game/canvas/GDNoise2D.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFieldPath.h")
#include "org/allbinary/game/canvas/GDFieldPath.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRelativePointer.h")
#include "org/allbinary/game/canvas/GDRelativePointer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneSave.h")
#include "org/allbinary/game/canvas/GDSceneSave.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlock.h")
#include "org/allbinary/game/canvas/GDFlock.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDeviceVibration.h")
#include "org/allbinary/game/canvas/GDDeviceVibration.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPositionTweens.h")
#include "org/allbinary/game/canvas/GDPositionTweens.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTopDownMotion.h")
#include "org/allbinary/game/canvas/GDTopDownMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRoomCamera.h")
#include "org/allbinary/game/canvas/GDRoomCamera.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRtsSelection.h")
#include "org/allbinary/game/canvas/GDRtsSelection.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPathMotion.h")
#include "org/allbinary/game/canvas/GDPathMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlash.h")
#include "org/allbinary/game/canvas/GDFlash.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPlatformMotion.h")
#include "org/allbinary/game/canvas/GDPlatformMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDHedgehogMotion.h")
#include "org/allbinary/game/canvas/GDHedgehogMotion.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDJointConnector.h")
#include "org/allbinary/game/canvas/GDJointConnector.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstanceSelection.h")
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#endif

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/json/me/JSONObject.h")
#include "org/json/me/JSONObject.h"
#endif

#endif // ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
