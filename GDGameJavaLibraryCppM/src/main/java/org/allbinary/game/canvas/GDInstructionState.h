
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_H

        
        #pragma push_macro("JAVA_COMPLETE_TYPES")
        #undef JAVA_COMPLETE_TYPES
        

            #include <vector>
        
            #include <cstdint>
            #include <memory>
            #include <string>
            #include "java/lang/String.h"
        
#include <java/lang/JavaInnerConstruction.h>

            #include "java/lang/Object.h"
        
            #include "java/lang/Class.h"
        
            #include "java/lang/Character.h"
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/NoSuchMethodException.h"
        
            #include "java/lang/ClassNotFoundException.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Long.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Double.h"
        
            #include "java/lang/Thread.h"
        
            #include "java/lang/Runnable.h"
        
#include <java/io/ByteArrayOutputStream.h>
#include <java/io/InputStream.h>
#include <java/io/OutputStream.h>
#include <java/net/HttpURLConnection.h>
#include <java/net/URL.h>
#include <java/util/ArrayList.h>
#include <java/util/ArrayDeque.h>
#include <java/util/HashMap.h>
#include <java/util/Iterator.h>
#include <java/util/HashSet.h>
#include <java/util/Random.h>
#include <java/util/WeakHashMap.h>
#include <java/util/concurrent/ConcurrentLinkedQueue.h>
class Canvas;
class JSONPersistance;
class GDGameLayer;
class GDStrokeSurface;
class GDLightMap;
class GDRichText;
class AllBinaryLayer;
class GDViewControl;
class GDUtil;
class GDObject;
class GDWorldImage;
class GDButtonEffect;
class GDBitmapText;
class GDNode;
class GDPointer;
class GPoint;
class RectangleCollisionUtil;
class BasicArrayList;
class AllBinaryGameLayerManager;
class BasicColor;
class AbeClientInformationInterface;
class JSONObject;
class JSONTokener;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #if !__has_include("org/allbinary/game/canvas/GDDialogueTree.h") && __has_include("GDDialogueTree.h")
#include "GDDialogueTree.h"
#else
class GDDialogueTree;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstructionVariables.h") && __has_include("GDInstructionVariables.h")
#include "GDInstructionVariables.h"
#else
class GDInstructionVariables;
#endif
#if !__has_include("org/allbinary/game/canvas/GDQuestUI.h") && __has_include("GDQuestUI.h")
#include "GDQuestUI.h"
#else
class GDQuestUI;
#endif
#if !__has_include("org/allbinary/game/canvas/GDVoiceRecognition.h") && __has_include("GDVoiceRecognition.h")
#include "GDVoiceRecognition.h"
#else
class GDVoiceRecognition;
#endif
//class Fade;
//class Response;
#if !__has_include("org/allbinary/game/canvas/GDCurvePath.h") && __has_include("GDCurvePath.h")
#include "GDCurvePath.h"
#else
class GDCurvePath;
#endif
//class Swipe;
#if !__has_include("org/allbinary/game/canvas/GDShadowClones.h") && __has_include("GDShadowClones.h")
#include "GDShadowClones.h"
#else
class GDShadowClones;
#endif
#if !__has_include("org/allbinary/game/canvas/GDPanelControls.h") && __has_include("GDPanelControls.h")
#include "GDPanelControls.h"
#else
class GDPanelControls;
#endif
#if !__has_include("org/allbinary/game/canvas/GDEventForces.h") && __has_include("GDEventForces.h")
#include "GDEventForces.h"
#else
class GDEventForces;
#endif
#if !__has_include("org/allbinary/game/canvas/GDExtensionObjectList.h") && __has_include("GDExtensionObjectList.h")
#include "GDExtensionObjectList.h"
#else
class GDExtensionObjectList;
#endif
#if !__has_include("org/allbinary/game/canvas/GDTextInputFocus.h") && __has_include("GDTextInputFocus.h")
#include "GDTextInputFocus.h"
#else
class GDTextInputFocus;
#endif
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
//class Orbit;
#if !__has_include("org/allbinary/game/canvas/GDSceneGlobals.h") && __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#else
class GDSceneGlobals;
#endif
#include "org/allbinary/game/canvas/GDGlobals.h"
//class Drag;
//class DragOrigin;
#if !__has_include("org/allbinary/game/canvas/GDObjectSpawner.h") && __has_include("GDObjectSpawner.h")
#include "GDObjectSpawner.h"
#else
class GDObjectSpawner;
#endif
#include "org/allbinary/game/canvas/GDLinkedGrid.h"
#if !__has_include("org/allbinary/game/canvas/GDNoise2D.h") && __has_include("GDNoise2D.h")
#include "GDNoise2D.h"
#else
class GDNoise2D;
#endif
#if !__has_include("org/allbinary/game/canvas/GDFieldPath.h") && __has_include("GDFieldPath.h")
#include "GDFieldPath.h"
#else
class GDFieldPath;
#endif
#if !__has_include("org/allbinary/game/canvas/GDRelativePointer.h") && __has_include("GDRelativePointer.h")
#include "GDRelativePointer.h"
#else
class GDRelativePointer;
#endif
//class OrientationSource;
#if !__has_include("org/allbinary/game/canvas/GDSceneSave.h") && __has_include("GDSceneSave.h")
#include "GDSceneSave.h"
#else
class GDSceneSave;
#endif
#if !__has_include("org/allbinary/game/canvas/GDFlock.h") && __has_include("GDFlock.h")
#include "GDFlock.h"
#else
class GDFlock;
#endif
#if !__has_include("org/allbinary/game/canvas/GDDeviceVibration.h") && __has_include("GDDeviceVibration.h")
#include "GDDeviceVibration.h"
#else
class GDDeviceVibration;
#endif
//class ObjectTimer;
#if !__has_include("org/allbinary/game/canvas/GDPositionTweens.h") && __has_include("GDPositionTweens.h")
#include "GDPositionTweens.h"
#else
class GDPositionTweens;
#endif
//class DeferredCall;
#if !__has_include("org/allbinary/game/canvas/GDTopDownMotion.h") && __has_include("GDTopDownMotion.h")
#include "GDTopDownMotion.h"
#else
class GDTopDownMotion;
#endif
#if !__has_include("org/allbinary/game/canvas/GDRoomCamera.h") && __has_include("GDRoomCamera.h")
#include "GDRoomCamera.h"
#else
class GDRoomCamera;
#endif
#if !__has_include("org/allbinary/game/canvas/GDRtsSelection.h") && __has_include("GDRtsSelection.h")
#include "GDRtsSelection.h"
#else
class GDRtsSelection;
#endif
#if !__has_include("org/allbinary/game/canvas/GDPathMotion.h") && __has_include("GDPathMotion.h")
#include "GDPathMotion.h"
#else
class GDPathMotion;
#endif
#if !__has_include("org/allbinary/game/canvas/GDFlash.h") && __has_include("GDFlash.h")
#include "GDFlash.h"
#else
class GDFlash;
#endif
#if !__has_include("org/allbinary/game/canvas/GDPlatformMotion.h") && __has_include("GDPlatformMotion.h")
#include "GDPlatformMotion.h"
#else
class GDPlatformMotion;
#endif
#if !__has_include("org/allbinary/game/canvas/GDHedgehogMotion.h") && __has_include("GDHedgehogMotion.h")
#include "GDHedgehogMotion.h"
#else
class GDHedgehogMotion;
#endif
#if !__has_include("org/allbinary/game/canvas/GDPhysicsWorld.h") && __has_include("GDPhysicsWorld.h")
#include "GDPhysicsWorld.h"
#else
class GDPhysicsWorld;
#endif
#if !__has_include("org/allbinary/game/canvas/GDJointConnector.h") && __has_include("GDJointConnector.h")
#include "GDJointConnector.h"
#else
class GDJointConnector;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstruction.h") && __has_include("GDInstruction.h")
#include "GDInstruction.h"
#else
class GDInstruction;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") && __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
//class LinkedPress;
#if !__has_include("org/allbinary/game/canvas/GDInstanceSelection.h") && __has_include("GDInstanceSelection.h")
#include "GDInstanceSelection.h"
#else
class GDInstanceSelection;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstructionOperands.h") && __has_include("GDInstructionOperands.h")
#include "GDInstructionOperands.h"
#else
class GDInstructionOperands;
#endif
//class Attachment;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // Mutable state shared by the instruction nodes of one scene. 
class GDInstructionState
            : public virtual Object
             {
public: class Swipe;
public: class Orbit;
private: class Drag;
private: class DragOrigin;
public: class OrientationSource;
private: class ObjectTimer;
private: class DeferredCall;
private: class LinkedPress;
private: class Attachment;
private: class Fade;
private: class Response;
// The SwipeGesture extension tracks a single left button or touch in scene time.
//inner= member=true isStatic=static
public: class Swipe
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Swipe();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Swipe(JavaBlank javaBlank);
        
    public: bool enabled_ = {};

    public: bool active = {};

    public: int32_t pointer = {};

    public: int64_t start = {};

    public: int64_t end = {};

    public: int64_t endFrame = {};

    public: int32_t x = {};

    public: int32_t y = {};

    public: int32_t lastX = {};

    public: int32_t lastY = {};

    public: std::string layer = {};

    public: void begin(int32_t pointer, GPoint* point, int64_t now);

    public: void move(int32_t pointer, GPoint* point, bool ended, int64_t now, int64_t frame);

    public: double measure(std::string expression);

    public: std::string average(bool diagonal);

    public: double value(std::string function, int64_t now);

    public: bool direction(std::string expected);

    public: void javaFields();

};

            
    private: static bool insideChoice(GDGameLayer* layer, GPoint* point, JavaArray<int32_t> bounds, int32_t start);
    private: //array parameters by reference: temporaries

//inner= member=true isStatic=static
public: class Orbit
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: Orbit();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit Orbit(JavaBlank javaBlank);
        
    public: double quantity = {};

    public: double speed = {};

    public: double radiusX = {};

    public: double radiusY = {};

    public: double spin = {};

    public: double angle = {};

    public: int32_t depth = {};

    public: bool fillGap = {};

    public: /*final*/JavaFin<WeakHashMap<GDGameLayer*, double>*> offsets = {};

                //@Throws(Exception.constructor)
            
    public: void animate(GDInstructionState* state, GDGameLayer* center, GDExtensionObjectList* factory, double seconds);

    public: void javaFields();

};

            
//inner= member=true isStatic=static
private: class Drag
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Drag(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDGameLayer*> layer = {};

    public: /*final*/std::string behavior = {};

    public: /*final*/int32_t offsetX = {};

    public: /*final*/int32_t offsetY = {};

public: Drag(GDGameLayer* layer, std::string behavior, int32_t x, int32_t y);
public: void javaConstruct(GDGameLayer* layer, std::string behavior, int32_t x, int32_t y);

};

            
    private: static inline const /*final*/std::string RETURN_TWEEN = "__CancellableDraggable";

//inner= member=true isStatic=static
private: class DragOrigin
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit DragOrigin(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDObject*> anyType = {};

    public: /*final*/std::string behavior = {};

    public: /*final*/int32_t x = {};

    public: /*final*/int32_t y = {};

public: DragOrigin(GDGameLayer* layer, std::string behavior);
public: void javaConstruct(GDGameLayer* layer, std::string behavior);

};

            
//inner= member=true isStatic=static
public: class OrientationSource
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/



            
    public: OrientationSource();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit OrientationSource(JavaBlank javaBlank);
        
    public: virtual void update(GDInstructionState* state, bool listening);

};

            
    private: static JavaVar<OrientationSource*>& orientationSource_owner();
    public: static JavaVar<OrientationSource*> orientationSource;

//inner= member=true isStatic=static
private: class ObjectTimer
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit ObjectTimer(JavaBlank javaBlank);
        
    public: int64_t start = {};

    public: int64_t pausedAt = {};

public: ObjectTimer(int64_t now);
public: void javaConstruct(int64_t now);

    public: int64_t elapsed(int64_t now);

    public: void javaFields();

};

            
//inner= member=true isStatic=static
private: class DeferredCall
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit DeferredCall(JavaBlank javaBlank);
        
    public: /*final*/int64_t due = {};

    public: /*final*/JavaFin<Runnable*> action = {};

public: DeferredCall(int64_t due, Runnable* action);
public: void javaConstruct(int64_t due, Runnable* action);

};

            
    public: static inline const /*final*/int32_t NO_PHYSICS_POINTER = Integer.MIN_VALUE;

    private: static double followAxis(double current, double desired, double rate, int64_t elapsed);

//inner= member=true isStatic=static
private: class LinkedPress
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit LinkedPress(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<JavaArray<GDGameLayer*>> slots = {};

    public: /*final*/int32_t sourceSlot = {};

    public: /*final*/int32_t targetSlot = {};

    public: /*final*/JavaFin<GDGameLayer*> previousSource = {};

    public: /*final*/JavaFin<GDGameLayer*> previousTarget = {};

    public: /*final*/JavaFin<HashMap<std::string, GDGameLayer*>*> previousPicks = {};

public: LinkedPress(JavaArray<GDGameLayer*> slots, int32_t sourceSlot, int32_t targetSlot, HashMap<std::string, GDGameLayer*>* picks);
public: void javaConstruct(JavaArray<GDGameLayer*> slots, int32_t sourceSlot, int32_t targetSlot, HashMap<std::string, GDGameLayer*>* picks);
    public: //array parameters by reference: temporaries

};

            
//inner= member=true isStatic=static
private: class Attachment
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Attachment(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDGameLayer*> base = {};

    public: /*final*/int32_t dx = {};

    public: /*final*/int32_t dy = {};

    public: /*final*/int32_t start = {};

    public: /*final*/int32_t offset = {};

    public: /*final*/float baseX = {};

    public: /*final*/float baseY = {};

    public: float lastX = {};

    public: float lastY = {};

public: Attachment(GDGameLayer* child, GDGameLayer* base);
public: void javaConstruct(GDGameLayer* child, GDGameLayer* base);

                //@Throws(Exception.constructor)
            
    public: void apply(GDGameLayer* child);

};

            
//inner= member=true isStatic=static
private: class Fade
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Fade(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<HashMap<int32_t, GDGlobals::Channel*>*> channels = {};

    public: /*final*/int32_t index = {};

    public: /*final*/JavaFin<GDGlobals::Channel*> channel_ = {};

    public: /*final*/int32_t initial = {};

    public: /*final*/int32_t target = {};

    public: /*final*/int64_t start = {};

    public: /*final*/int64_t duration = {};

public: Fade(HashMap<int32_t, GDGlobals::Channel*>* channels, int32_t index, int32_t target, int64_t duration);
public: void javaConstruct(HashMap<int32_t, GDGlobals::Channel*>* channels, int32_t index, int32_t target, int64_t duration);

    public: bool step(int64_t now);

    public: void javaFields();

};

            
//inner= member=true isStatic=static
private: class Response
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit Response(JavaBlank javaBlank);
        
    public: /*final*/int32_t generation = {};

    public: /*final*/std::string destination = {};

    public: /*final*/std::string body = {};

    public: /*final*/JavaFin<JavaArray<GDNode*>> continuation = {};

public: Response(int32_t generation, std::string destination, std::string body, JavaArray<GDNode*> continuation);
public: void javaConstruct(int32_t generation, std::string destination, std::string body, JavaArray<GDNode*> continuation);
    public: //array parameters by reference: temporaries

};

            

            
    public: GDInstructionState();
    public: void javaConstruct();
        
    public: using JavaTwoStep = void;
    public: explicit GDInstructionState(JavaBlank javaBlank);
        
    public: /*final*/JavaFin<GDDialogueTree*> dialogue = {};

    public: JavaVar<AllBinaryGameLayerManager*> layerManager = {};

    public: /*final*/JavaFin<GDInstructionVariables*> variables = {};

    public: /*final*/JavaFin<GDQuestUI*> quests = {};

    public: /*final*/JavaFin<HashMap<std::string, double>*> layerTimeScale = {};

    private: /*final*/JavaFin<HashMap<std::string, double>*> cameraZooms = {};

    public: /*final*/JavaFin<HashSet<std::string>*> dungeonLayers = {};

    public: double cameraZoom(std::string layer);

    public: void setCameraZoom(std::string layer, double zoom);

    public: /*final*/JavaFin<HashMap<std::string, double>*> cameraAngles = {};

    public: void copyCameraAngle(std::string source, std::string destination);

    public: /*final*/JavaFin<HashMap<std::string, int32_t>*> cameraX = {};

    public: /*final*/JavaFin<HashMap<std::string, int32_t>*> cameraY = {};

    public: int32_t cameraLeft(std::string layer);

    public: int32_t cameraTop(std::string layer);

    public: /*final*/JavaFin<WeakHashMap<GDGameLayer*, BasicColor*>*> originalColors = {};

    public: /*final*/JavaFin<WeakHashMap<GDGameLayer*, HashMap<std::string, std::string>*>*> effects_ = {};

    private: /*final*/JavaFin<HashMap<std::string, JSONObject*>*> storage = {};

    private: /*final*/JavaFin<HashSet<int32_t>*> down = {};

    private: /*final*/JavaFin<HashSet<int32_t>*> pressed = {};

    private: /*final*/JavaFin<HashSet<int32_t>*> released = {};

    private: /*final*/JavaFin<HashSet<int32_t>*> releasedControllers = {};

    public: JavaVar<GDVoiceRecognition*> voiceRecognition = {};

    public: void installVoiceRecognition(GDVoiceRecognition* service);

    private: /*final*/JavaFin<HashMap<int32_t, HashSet<std::string>*>*> controllerPresses = {};

    private: /*final*/JavaFin<HashMap<int32_t, HashSet<std::string>*>*> controllerReleases = {};

    private: /*final*/JavaFin<HashMap<int32_t, HashSet<std::string>*>*> heldButtons = {};

    private: /*final*/JavaFin<HashMap<int32_t, HashSet<int32_t>*>*> controllerDown = {};

    public: bool sceneStarted = {};

    private: /*final*/JavaFin<ArrayList<Fade*>*> fades = {};

    private: /*final*/JavaFin<ConcurrentLinkedQueue<Response*>*> responses = {};

    private: /*final*/JavaFin<HashSet<int32_t>*> heldEvents = {};

    public: bool firstMatch(int32_t event, bool active);

    private: bool opened = {};

    public: bool resumed = {};

    public: bool booleanArgument(JavaArray<Object*> values, JavaArray<int32_t> numbers, int32_t index);
    public: //array parameters by reference: temporaries

    public: bool touchStarted = {};

    public: /*final*/JavaFin<WeakHashMap<GDGameLayer*, bool>*> attracted = {};

    public: /*final*/JavaFin<GDCurvePath*> curves = {};

    public: /*final*/JavaFin<Swipe*> swipe = {};

    public: /*final*/JavaFin<Swipe*> objectSwipe = {};

    public: int32_t swipePoint(std::string expression);

    private: /*final*/JavaFin<ArrayList<int32_t>*> touchStarts = {};

    private: /*final*/JavaFin<HashSet<int32_t>*> touchEnds = {};

    public: /*final*/JavaFin<HashMap<std::string, BasicArrayList*>*> layerListMap = {};

    private: /*final*/JavaFin<HashMap<int32_t, GPoint*>*> touchPoints = {};

    public: /*final*/JavaFin<HashMap<std::string, std::string>*> structureStrings = {};

    public: std::string clickedObject = {};

    private: /*final*/JavaFin<HashMap<int32_t, GPoint*>*> pressedPoints = {};

    private: /*final*/JavaFin<ArrayList<GPoint*>*> clickStarts = {};

    private: /*final*/JavaFin<ArrayList<GPoint*>*> clickEnds = {};

    private: /*final*/JavaFin<HashMap<std::string, bool>*> layersVisible = {};

    public: bool layerVisible(std::string name);

    public: void setLayerVisible(std::string name, bool visible);

    public: void initiallyHidden(std::string name);

    private: bool inside(GDGameLayer* layer, GPoint* point);

    private: bool inside(GDGameLayer* layer, int32_t x, int32_t y);

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, HashSet<std::string>*>*> disabledBehaviors = {};

    public: void enableBehavior(GDGameLayer* layer, std::string behavior, bool enabled_);

    public: /*final*/JavaFin<ArrayList<GDGameLayer*>*> bombCandidates = {};

                //@Throws(Exception.constructor)
            
    public: void initializeBombPlayer(GDGameLayer* layer, std::string behavior, double id, double capacity, double range, std::string bombKey);

    public: bool enabled(GDGameLayer* layer, std::string behavior);

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, ArrayList<GDGameLayer*>*>*> stacks = {};

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, JavaArray<std::string>>*> flipNames = {};

                //@Throws(Exception.constructor)
            
    public: ArrayList<GDGameLayer*>* stack(GDGameLayer* owner);

    public: void configureFlip(GDGameLayer* layer, std::string front, std::string back);

    public: bool flipped(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    public: void flip(GDGameLayer* layer, bool back);

    private: /*final*/JavaFin<HashMap<std::string, JavaArray<int32_t>>*> spritePoints = {};

    public: bool needsSpritePoints();

    public: void registerPoint(std::string name, int32_t animation, std::string point, int32_t x, int32_t y);

    public: void registerPoint(std::string name, int32_t animation, std::string point, int32_t x, int32_t y, int32_t originX, int32_t originY);

    public: bool hasOffsetOrigin(GDObject* anyType, std::string point);

    public: int32_t spriteWorldPoint(GDObject* anyType, std::string point, bool horizontal);

    public: int32_t pointOffset(GDGameLayer* layer, std::string point, int32_t axis, int32_t fallback);

    public: /*final*/JavaFin<WeakHashMap<GDGameLayer*, HashMap<std::string, GDGameLayer*>*>*> reflections = {};

    private: int32_t pressedButton = {};

    public: bool pointerDown(std::string name);

    private: int64_t pressNumber_ = {};

    public: int64_t pressNumber();

    public: bool touchBeganOnSide(bool left, int32_t width);

    public: bool pointerDown();

    private: int32_t randomIndex_ = {};

    public: int32_t randomIndex();

                //@Throws(Exception.constructor)
            
    public: bool chooseRandom(BasicArrayList* layers, int32_t visibility);

    public: int32_t pressedCenter(BasicArrayList* objects, bool horizontal, int32_t fallback);

    private: int64_t selectorStart = {};

    public: bool startingSelectors();

    public: void updateSelector(GDGameLayer* layer);

    public: bool pressingAny(BasicArrayList* objects);

    public: bool hasPointerInput();

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, bool>*> switches = {};

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, bool>*> previousSwitches = {};

    public: std::string selectedTool = {};

    public: /*final*/JavaFin<HashMap<GDGameLayer*, GDShadowClones*>*> shadows = {};

                //@Throws(Exception.constructor)
            
    public: void updateSwitch(GDGameLayer* layer, bool initial);

                //@Throws(Exception.constructor)
            
    public: void setSwitch(GDGameLayer* layer, bool checked);

    public: bool checked(GDGameLayer* layer);

    public: bool justSwitched(GDGameLayer* layer, bool value);

    public: /*final*/JavaFin<GDPanelControls*> panelControls = {};

    public: /*final*/JavaFin<GDEventForces*> eventForces = {};

    private: /*final*/JavaFin<HashMap<GDGameLayer*, GDGameLayer*>*> joystickPads = {};

    private: /*final*/JavaFin<HashMap<GDGameLayer*, double>*> stickAngles = {};

    private: /*final*/JavaFin<HashMap<std::string, BasicArrayList*>*> touchSticks = {};

    public: void registerTouchStick(int32_t player, std::string identifier, BasicArrayList* layers);

    public: double touchStick(int32_t player, std::string identifier, bool angle);

    private: GPoint* stickPosition(GDGameLayer* layer);

    private: /*final*/JavaFin<GPoint*> idlePoint = {};

    public: double joystick(GDGameLayer* layer, bool angle);

                //@Throws(Exception.constructor)
            
    public: void activateJoystick(GDGameLayer* layer, GDExtensionObjectList* pad);

    public: int32_t pressingX(GDGameLayer* layer);

    public: bool pressedOutside(GDGameLayer* layer);

    public: bool pressing(GDGameLayer* layer);

    public: bool overPointer(GDGameLayer* layer, int32_t x, int32_t y);

    public: bool hovered(GDGameLayer* layer, int32_t x, int32_t y);

                //@Throws(Exception.constructor)
            
    public: int32_t clickedIndex(BasicArrayList* layers);

    public: void updateInputFocus(GDGameLayer* layer);

    public: /*final*/JavaFin<GDSettingsDialog::Values*> dialogs = {};

    public: int32_t dialogCoordinate(GDGameLayer* layer, bool horizontal);

    public: /*final*/JavaFin<HashMap<std::string, std::string>*> titleClicks = {};

    public: int32_t titleHit(GDGameLayer* layer, JavaArray<int32_t> bounds);
    public: //array parameters by reference: temporaries

    public: bool choiceClicked(GDGameLayer* layer, JavaArray<int32_t> bounds);
    public: //array parameters by reference: temporaries

    public: bool hasDialogueClick();

    public: bool clicked(GDGameLayer* layer);

    public: /*final*/JavaFin<WeakHashMap<GDGameLayer*, HashMap<std::string, Orbit*>*>*> orbits = {};

    public: /*final*/JavaFin<HashMap<std::string, double>*> sceneFractions = {};

    public: /*final*/JavaFin<HashMap<std::string, double>*> eventNumbers = {};

    private: int32_t groupCoordinate(GDGameLayer* layer, int32_t pixel, bool horizontal);

                //@Throws(Exception.constructor)
            
    public: bool overNamedObjects(GDSceneGlobals* scene, GDGlobals* game, std::string name, GPoint* point);

    private: bool groupCamera = {};

    public: bool usesGroupCamera(std::string layer);

    private: /*final*/JavaFin<HashMap<int32_t, Drag*>*> drags = {};

    private: /*final*/JavaFin<HashSet<GDGameLayer*>*> dropped_ = {};

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, DragOrigin*>*> dragOrigins = {};

    private: /*final*/JavaFin<HashMap<GDGameLayer*, DragOrigin*>*> dragReturns = {};

    private: /*final*/JavaFin<HashSet<GDGameLayer*>*> cancelledDrags = {};

    public: bool dragCancelled(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    public: void cancelDrag(GDGameLayer* layer, int64_t duration, std::string easing);

                //@Throws(Exception.constructor)
            
    private: void finishDragReturns();

    public: bool dragging(GDGameLayer* layer, std::string behavior);

    public: bool dropped(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    public: void beginDrag(int32_t id, BasicArrayList* candidates, std::string behavior, double originX, double originY);

                //@Throws(Exception.constructor)
            
    public: void startTouch(int32_t id, GPoint* point);

                //@Throws(Exception.constructor)
            
    public: void moveTouch(int32_t id, GPoint* point, bool ended);

                //@Throws(Exception.constructor)
            
    public: void updateButton(GDGameLayer* layer, std::string type, std::string asset, std::string idle, std::string focused, std::string pressed, std::string easeIn, std::string easeOut, int64_t fadeIn, int64_t fadeOut, int32_t thickness, std::string outline, int32_t x, int32_t y);

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, GDObjectSpawner*>*> spawners = {};

    public: GDObjectSpawner* spawner(GDGameLayer* layer);

    public: /*final*/JavaFin<WeakHashMap<GDGameLayer*, GDLinkedGrid::Motion*>*> linkMotion = {};

                //@Throws(Exception.constructor)
            
    public: void stepLinkedPaths(BasicArrayList* layers, std::string behavior, int64_t elapsed, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset);

                //@Throws(Exception.constructor)
            
    public: void stepTurrets(BasicArrayList* layers, std::string name, int64_t elapsed);

                //@Throws(Exception.constructor)
            
    public: void updateAbilities(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    public: void updateScroll(GDGameLayer* layer);

    public: bool pinching();

    public: double pinchCenter(bool horizontal, std::string layer);

    public: int32_t startedTouches();

    public: bool hasPointer(int32_t id);

    public: int32_t startedId(int32_t index);

    public: bool hasTouchEnded();

    public: bool ended(int32_t id);

    public: int32_t touchCoordinate(int32_t id, bool horizontal);

    public: /*final*/JavaFin<WeakHashMap<GDGameLayer*, double>*> sliderValues = {};

    public: /*final*/JavaFin<WeakHashMap<GDGameLayer*, double>*> sliderMaximum = {};

    private: /*final*/JavaFin<ArrayList<GDGameLayer*>*> viewControls = {};

    private: /*final*/JavaFin<HashMap<int32_t, GDGameLayer*>*> controlPointers = {};

    public: bool draggingControl(GDGameLayer* layer);

    public: bool hasViewControl(GDGameLayer* layer);

    public: void addViewControl(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    private: void controlInput(int32_t id, GPoint* point, bool press, bool ended);

    private: int32_t sampledX = {};

    private: int32_t sampledY = {};

    private: int32_t sampledColor = {};

    private: bool sampled = {};

    private: /*final*/JavaFin<ArrayList<GDGameLayer*>*> strokeLayers = {};

    private: int32_t strokeBackground = {};

    public: void addStrokeSurface(GDGameLayer* layer, int32_t width, int32_t height, int32_t background, int32_t color);

                //@Throws(Exception.constructor)
            
    public: bool renderStroke(GDGameLayer* source, GDGameLayer* target);

    public: void forgetStroke(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    private: int32_t strokePixel(int32_t x, int32_t y);

    private: bool displayImageUnavailable = {};

                //@Throws(Exception.constructor)
            
    public: int32_t channel(std::string function, int32_t x, int32_t y);

    public: /*final*/JavaFin<GDNoise2D*> noise = {};

    public: /*final*/JavaFin<WeakHashMap<GDGameLayer*, GDFieldPath*>*> fieldPaths = {};

    public: void addFieldPath(GDGameLayer* layer, double width, double height, double minimumLength);

    public: /*final*/JavaFin<HashMap<std::string, double>*> noiseFrequencies = {};

    public: /*final*/JavaFin<HashMap<std::string, int32_t>*> noiseOctaves = {};

    public: /*final*/JavaFin<HashMap<std::string, double>*> noisePersistence = {};

    public: /*final*/JavaFin<HashMap<std::string, double>*> noiseLacunarity = {};

    public: double noise2d(std::string generator, double x, double y);

    public: double rayX = {};

    public: double rayY = {};

    public: double rayZ = {};

    public: double rayDX = {};

    public: double rayDY = {};

    public: double rayDZ = {};

    public: double intersectionX = {};

    public: double intersectionY = {};

    public: bool hasViewRay = {};

    public: void setViewRay(double x, double y, double z, double dx, double dy, double dz);

    public: double cameraPitch = {};

    public: double cameraYaw = {};

    public: /*final*/JavaFin<GDRelativePointer*> relativePointer = {};

    public: double timeScale = {};

    public: double dialogueDelta = {};

    private: bool orientationListening = {};

    private: bool orientationAvailable = {};

    private: bool orientationFromDevice = {};

    private: double alpha = {};

    private: double beta = {};

    private: double gamma = {};

    public: void listenForOrientation(bool enabled_);

    public: bool orientationActive();

    public: void orientationSample(double heading, double pitch, double roll);

    private: void keyboardOrientation(int64_t elapsed);

    public: double orientationAlpha();

    public: double orientationBeta();

    public: double orientationGamma();

    public: /*final*/JavaFin<GDSceneSave*> saves = {};

    public: /*final*/JavaFin<GDFlock*> flock = {};

    public: /*final*/JavaFin<GDDeviceVibration*> vibration = {};

    private: int64_t sceneMillis = {};

    private: /*final*/JavaFin<WeakHashMap<GDObject*, HashMap<std::string, ObjectTimer*>*>*> objectTimers = {};

    private: ObjectTimer* objectTimer(GDGameLayer* layer, std::string name);

    public: void resetObjectTimer(GDGameLayer* layer, std::string name);

    public: void pauseObjectTimer(GDGameLayer* layer, std::string name, bool paused);

    private: bool hasObjectTimer(GDGameLayer* layer, std::string name);

    public: bool objectTimerPaused(GDGameLayer* layer, std::string name);

    public: bool objectTimerReached(GDGameLayer* layer, std::string name, double seconds);

    public: double readObjectTimer(GDGameLayer* layer, std::string name);

    public: void removeObjectTimer(GDGameLayer* layer, std::string name);

    public: double objectSeconds(GDGameLayer* layer, std::string name);

    public: /*final*/JavaFin<GDPositionTweens*> tweens = {};

    public: int64_t sceneTime();

    private: int64_t cursorSampleFrame = {};

    private: int64_t lastCursorMotion = {};

    private: int32_t cursorX = {};

    private: int32_t cursorY = {};

    private: bool movedCursor = {};

    public: bool cursorMoving(int32_t x, int32_t y);

    public: bool cursorStill(int32_t x, int32_t y, double seconds);

    private: /*final*/JavaFin<ArrayList<DeferredCall*>*> deferred = {};
//@Synchronized

    public: void afterSeconds(double seconds, Runnable* action);

    public: void afterSeconds(double seconds, GDNode* action);

    private: void resumeDueCalls();

    private: /*final*/JavaFin<HashMap<std::string, int64_t>*> timerStarts = {};

    private: /*final*/JavaFin<HashMap<std::string, int64_t>*> pausedTimers = {};

    public: void removeTimer(std::string timer);

    public: bool timerPaused(std::string timer);

    public: void pauseTimer(std::string timer, bool paused);

    public: void resetTimer(std::string timer);

    public: bool repeatEvery(std::string timer, double interval);

    public: double timerSeconds(std::string timer);

    private: double sceneRemainder = {};

    private: /*final*/JavaFin<HashMap<std::string, double>*> layerRemainders = {};

    private: /*final*/JavaFin<HashMap<std::string, int64_t>*> layerDeltas = {};

    private: /*final*/JavaFin<ArrayDeque<int64_t>*> frameTimes = {};

    private: double framesPerSecond = {};

    public: void recordFrame(int64_t now);

    public: double frameRate();

                //@Throws(Exception.constructor)
            
    public: void showFrameRate(BasicArrayList* labels, std::string prefix, int32_t decimals);

    private: int64_t frameIndex_ = {};

    public: int64_t frameIndex();

    public: int64_t beginFrame(int64_t elapsed);

    public: int64_t beginFrame(int64_t elapsed, int32_t minimumFPS);

    public: int64_t layerDelta(std::string layer, int64_t elapsed);

    private: int32_t generation = {};

    public: void open();

    public: /*final*/JavaFin<GDLightMap*> lights = {};

    public: /*final*/JavaFin<GDTopDownMotion*> topDown = {};

    public: /*final*/JavaFin<GDRoomCamera*> roomCamera = {};

    public: /*final*/JavaFin<GDRtsSelection*> unitSelection = {};

    public: /*final*/JavaFin<HashMap<std::string, double>*> sliderNumbers = {};

    public: /*final*/JavaFin<GDPathMotion*> paths = {};

    public: /*final*/JavaFin<GDPathMotion*> navigation = {};

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, HashMap<std::string, GDFlash*>*>*> flashes = {};

    public: GDFlash* flash(GDGameLayer* layer, std::string behavior, std::string kind, double period);

                //@Throws(Exception.constructor)
            
    public: void updateFlash(GDGameLayer* layer, std::string behavior, std::string kind, double period, int64_t delta);

                //@Throws(Exception.constructor)
            
    public: JavaArray<std::string> childKeys(GDSceneGlobals* scene, std::string path);

                //@Throws(Exception.constructor)
            
    public: bool bindNestedChild(GDSceneGlobals* scene, std::string path, std::string key, std::string keyVariable, std::string valueVariable);

                //@Throws(Exception.constructor)
            
    public: JavaArray<std::string> structureKeys(Object* structure, JavaArray<std::string> declared);
    public: //array parameters by reference: temporaries
    public: JavaArray<std::string> structureKeys(const std::string& structure, JavaArray<std::string> declared) { return JavaTemps().keep(structureKeys(JavaTemps().keep(JavaString::box(structure)), declared)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> JavaArray<std::string> structureKeys(BoxValue structure, JavaArray<std::string> declared) { return JavaTemps().keep(structureKeys(JavaTemps().keep(JavaBoxes::toObject(structure)), declared)); }
    public: template<typename BoxElement> JavaArray<std::string> structureKeys(JavaArray<BoxElement> structure, JavaArray<std::string> declared) { return JavaTemps().keep(structureKeys(JavaTemps().keep(JavaBoxes::toObject(structure)), declared)); }

                //@Throws(Exception.constructor)
            
    public: int32_t childCount(GDSceneGlobals* scene, std::string name);

                //@Throws(Exception.constructor)
            
    public: bool bindArrayChild(GDSceneGlobals* scene, std::string name, int32_t index, std::string keyVariable, std::string valueVariable);

                //@Throws(Exception.constructor)
            
    public: bool bindChild(GDSceneGlobals* scene, Object* structure, std::string key, std::string keyVariable, std::string valueVariable);
    public: bool bindChild(GDSceneGlobals* scene, const std::string& structure, std::string key, std::string keyVariable, std::string valueVariable) { return JavaTemps().keep(bindChild(scene, JavaTemps().keep(JavaString::box(structure)), key, keyVariable, valueVariable)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> bool bindChild(GDSceneGlobals* scene, BoxValue structure, std::string key, std::string keyVariable, std::string valueVariable) { return JavaTemps().keep(bindChild(scene, JavaTemps().keep(JavaBoxes::toObject(structure)), key, keyVariable, valueVariable)); }
    public: template<typename BoxElement> bool bindChild(GDSceneGlobals* scene, JavaArray<BoxElement> structure, std::string key, std::string keyVariable, std::string valueVariable) { return JavaTemps().keep(bindChild(scene, JavaTemps().keep(JavaBoxes::toObject(structure)), key, keyVariable, valueVariable)); }

    public: /*final*/JavaFin<GDPlatformMotion*> platforms = {};

    public: /*final*/JavaFin<GDHedgehogMotion*> hedgehog = {};

    private: /*final*/JavaFin<ArrayList<GDPhysicsWorld*>*> worlds = {};

    public: bool hasPhysics();

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, GDJointConnector*>*> jointConnectors = {};

    private: int32_t externalX = {};

    private: int32_t externalY = {};

    public: GDJointConnector* jointConnector(GDGameLayer* marker);

                //@Throws(Exception.constructor)
            
    public: void placeExternalLayout(GDSceneGlobals* scene, GDGlobals* game, GDNode* layout, std::string x, std::string y);

    public: void offsetExternalObject(GDObject* anyType);

    public: GDPhysicsWorld* physics();

    private: double physicsCoordinate(GDGameLayer* layer, GPoint* point, bool horizontal);

    public: int32_t physicsPress(GDGameLayer* layer);

    public: bool physicsHeld(int32_t id);

    public: double physicsPointer(GDGameLayer* layer, int32_t id, bool start, bool horizontal);

    public: bool pointerReleased(std::string button);

    private: /*final*/JavaFin<HashMap<std::string, JavaArray<GDWorldImage*>>*> worldImages = {};

                //@Throws(Exception.constructor)
            
    public: JavaArray<GDWorldImage*> worldImage(std::string resource);

                //@Throws(Exception.constructor)
            
    public: void spriteEffect(GDGameLayer* layer, std::string resource, std::string name, std::string type, double size, std::string color);

    private: /*final*/JavaFin<HashMap<std::string, JavaArray<double>>*> followedViews = {};

    private: /*final*/JavaFin<HashMap<std::string, JavaArray<int32_t>>*> followLimits = {};

    public: void limitFollow(std::string layer, int32_t left, int32_t top, int32_t right, int32_t bottom, int32_t width, int32_t height);

    public: int32_t projectedOrigin(std::string layer, bool horizontal);

                //@Throws(Exception.constructor)
            
    public: void follow(BasicArrayList* layers, int32_t halfWidth, int32_t halfHeight, int64_t elapsed, bool horizontal, bool vertical, double offsetX, double offsetY, double left, double right, double up, double down);

    public: void easeView(std::string name, double left, double top, double targetZoom, double ratio);

    public: void centerWorldView(std::string name, int32_t x, int32_t y);

    private: void projectView(std::string name, int32_t originX, int32_t originY);

    public: void reset();

    private: int32_t lastPressedCode = {};

    private: bool keySeen = {};

    private: int32_t polledLetters = {};

    public: int32_t polledLetterMask();

    public: std::string lastPressedKey();

    private: /*final*/JavaFin<HashMap<int32_t, std::string>*> controllerNames = {};

    private: /*final*/JavaFin<HashMap<int32_t, HashMap<std::string, std::string>*>*> controllerButtons = {};

    private: /*final*/JavaFin<HashMap<int32_t, int32_t>*> lastButtonIds = {};

    public: void gamepadButtonState(int32_t player, std::string controller, std::string layout, std::string button, int32_t id, bool held);

    public: int32_t gamepadCount();

    public: bool buttonHeld(int32_t player, std::string button);

    public: bool buttonReleased(int32_t player, std::string button);

    public: double stick(int32_t player, std::string name, bool angle);

    public: bool anyGamepadButtonReleased(int32_t player);

    public: bool gamepadJustPressed(int32_t player, std::string button);

    private: /*final*/JavaFin<HashMap<int32_t, JavaArray<float>>*> stickPositions = {};

    public: void gamepadButton(int32_t player, std::string controller, std::string layout, std::string button, int32_t id);

    public: int32_t lastButtonId(int32_t player);

    public: void gamepadStick(int32_t player, std::string controller, bool right, float x, float y);

    public: float axisValue(int32_t player, std::string stick, std::string direction);

    public: void gamepadButton(int32_t player, std::string controller, std::string layout, std::string button);

    public: void disconnectGamepad(int32_t player);

    public: std::string gamepadType(int32_t player);

    public: std::string lastGamepadButton(int32_t player, std::string layout);

    public: void updateTextEntries(BasicArrayList* entries);

    public: void key(int32_t code, bool held);

    public: bool justPressed(std::string name);

    public: bool held(std::string name);

    public: bool anyKeyPressed();

    public: bool anyKeyReleased();

    public: bool justReleased(std::string name);

    private: bool pollsSpace = {};

    private: bool pollsControl = {};

    public: bool pollsPhysicalKey(int32_t code);

    private: bool hasKey(HashSet<int32_t>* keys, std::string name);

    public: /*final*/JavaFin<HashMap<std::string, GDGameLayer*>*> releasedGroups = {};

    private: /*final*/JavaFin<ArrayDeque<LinkedPress*>*> linkedPresses = {};

                //@Throws(Exception.constructor)
            
    public: bool beginLinkedPress(GDSceneGlobals* scene, std::string sourceName, std::string targetName, int32_t pointerId, JavaArray<GDGameLayer*> slots, int32_t sourceSlot, int32_t targetSlot);
    public: //array parameters by reference: temporaries

    public: void endLinkedPress();

                //@Throws(Exception.constructor)
            
    public: bool pickPressedGroup(GDSceneGlobals* scene, GDGlobals* game, std::string group, std::string button);

                //@Throws(Exception.constructor)
            
    public: bool pickGroupAt(GDSceneGlobals* scene, GDGlobals* game, std::string group, int32_t x, int32_t y);

    public: GDGameLayer* groupPick(std::string group);

    public: void endGroupPick(std::string group);

                //@Throws(Exception.constructor)
            
    public: bool deleteGroupPick(std::string group);

                //@Throws(Exception.constructor)
            
    public: int32_t pickAt(BasicArrayList* layers, int32_t x, int32_t y);

    public: /*final*/JavaFin<HashMap<int32_t, GDGameLayer*>*> nearestByNode = {};

    public: /*final*/JavaFin<Random*> instanceRandom = {};

    private: /*final*/JavaFin<HashMap<int32_t, GDInstanceSelection*>*> instancePicks = {};

                //@Throws(Exception.constructor)
            
    public: JavaArray<GDGameLayer*> selectedLayers(GDSceneGlobals* scene, std::string name, int32_t node);

    public: GDInstanceSelection* picks(int32_t node);

    public: bool isPicked(int32_t node, GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    public: GDGameLayer* pickedLayer(GDSceneGlobals* scene, std::string name, int32_t node);

    public: void finishFrame();

    public: void setLoopIndex(std::string key, int32_t index);

    public: int32_t eventNumber(std::string key);

    public: int32_t structureNumber(std::string array, std::string index, std::string key);

                //@Throws(Exception.constructor)
            
    public: std::string readText(GDSceneGlobals* scene, GDGlobals* game, std::string expression);

                //@Throws(Exception.constructor)
            
    public: int32_t readColor(GDSceneGlobals* scene, GDGlobals* game, std::string expression);

                //@Throws(Exception.constructor)
            
    public: int32_t readNumber(GDSceneGlobals* scene, GDGlobals* game, std::string expression);

                //@Throws(Exception.constructor)
            
    public: double readDecimal(GDSceneGlobals* scene, GDGlobals* game, std::string expression);

                //@Throws(Exception.constructor)
            
    public: int32_t repeatExtensionCount(GDSceneGlobals* scene, GDGlobals* game, GDNode* expression, std::string argument);

                //@Throws(Exception.constructor)
            
    public: int32_t repeatCount(GDSceneGlobals* scene, GDGlobals* game, std::string expression);

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, JavaArray<double>>*> oscillations = {};

                //@Throws(Exception.constructor)
            
    public: void sineMotion(BasicArrayList* layers, std::string behavior, double x, double y, double horizontal, double vertical, double speedX, double speedY, double phaseX, double phaseY, int64_t elapsed);

                //@Throws(Exception.constructor)
            
    public: bool attached(GDGameLayer* child, GDGameLayer* base);

    private: /*final*/JavaFin<WeakHashMap<GDGameLayer*, Attachment*>*> attachments = {};

    public: void stick(GDGameLayer* child, GDGameLayer* base);

    public: void unstick(GDGameLayer* child);

                //@Throws(Exception.constructor)
            
    public: void updateAttachments();

    private: /*final*/JavaFin<HashMap<std::string, int32_t>*> depthOffsets = {};

    private: /*final*/JavaFin<HashMap<std::string, int32_t>*> creationDepths = {};

    public: void registerPlacementDepth(GDObject* anyType, int32_t logicalDepth, bool zeroDefault);

    public: int32_t layerDepthOffset(std::string layer);

    public: int32_t creationDepth(std::string layer);

    private: bool initialDepthPending = {};

    private: bool initialDepthChecked = {};

                //@Throws(Exception.constructor)
            
    public: void sortByY(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    public: void updateDepth(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    private: void initializeDepthOrder();

                //@Throws(Exception.constructor)
            
    public: void update(GDSceneGlobals* scene);

                //@Throws(Exception.constructor)
            
    public: void channel(GDGlobals* game, int32_t index, std::string action, int32_t volume, double seconds);

    public: HashMap<std::string, std::string>* effects(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    public: void deleteStorage(std::string name, AbeClientInformationInterface* client);

    public: void unloadStorage(std::string name);

                //@Throws(Exception.constructor)
            
    public: void storeValue(std::string name, JSONObject* record, std::string path, Object* value, AbeClientInformationInterface* client);
    public: void storeValue(std::string name, JSONObject* record, std::string path, const std::string& value, AbeClientInformationInterface* client) { (JavaTemps(), storeValue(name, record, path, JavaTemps().keep(JavaString::box(value)), client)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void storeValue(std::string name, JSONObject* record, std::string path, BoxValue value, AbeClientInformationInterface* client) { (JavaTemps(), storeValue(name, record, path, JavaTemps().keep(JavaBoxes::toObject(value)), client)); }
    public: template<typename BoxElement> void storeValue(std::string name, JSONObject* record, std::string path, JavaArray<BoxElement> value, AbeClientInformationInterface* client) { (JavaTemps(), storeValue(name, record, path, JavaTemps().keep(JavaBoxes::toObject(value)), client)); }

    public: void refreshStorage(std::string name, JSONObject* record);

                //@Throws(Exception.constructor)
            
    public: JSONObject* load(std::string name, AbeClientInformationInterface* client, bool cache);

    public: void request(std::string url, std::string body, std::string method, std::string contentType, std::string result, std::string error, JavaArray<GDNode*> continuation);
    public: //array parameters by reference: temporaries

    private: void javaFields();

};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTIONSTATE_H_COMPLETE
        #if __has_include(<java/io/ByteArrayOutputStream.h>)
#include <java/io/ByteArrayOutputStream.h>
#endif
#if __has_include(<java/io/InputStream.h>)
#include <java/io/InputStream.h>
#endif
#if __has_include(<java/io/OutputStream.h>)
#include <java/io/OutputStream.h>
#endif
#if __has_include(<java/net/HttpURLConnection.h>)
#include <java/net/HttpURLConnection.h>
#endif
#if __has_include(<java/net/URL.h>)
#include <java/net/URL.h>
#endif
#if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<java/util/ArrayDeque.h>)
#include <java/util/ArrayDeque.h>
#endif
#if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<java/util/Iterator.h>)
#include <java/util/Iterator.h>
#endif
#if __has_include(<java/util/HashSet.h>)
#include <java/util/HashSet.h>
#endif
#if __has_include(<java/util/Random.h>)
#include <java/util/Random.h>
#endif
#if __has_include(<java/util/WeakHashMap.h>)
#include <java/util/WeakHashMap.h>
#endif
#if __has_include(<java/util/concurrent/ConcurrentLinkedQueue.h>)
#include <java/util/concurrent/ConcurrentLinkedQueue.h>
#endif
#if __has_include(<javax/microedition/lcdui/Canvas.h>)
#include <javax/microedition/lcdui/Canvas.h>
#endif
#if __has_include(<org/allbinary/game/configuration/persistance/JSONPersistance.h>)
#include <org/allbinary/game/configuration/persistance/JSONPersistance.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDStrokeSurface.h>)
#include <org/allbinary/game/layer/GDStrokeSurface.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDLightMap.h>)
#include <org/allbinary/game/layer/GDLightMap.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDRichText.h>)
#include <org/allbinary/game/layer/GDRichText.h>
#endif
#if __has_include(<org/allbinary/layer/AllBinaryLayer.h>)
#include <org/allbinary/layer/AllBinaryLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDViewControl.h>)
#include <org/allbinary/game/layer/GDViewControl.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDUtil.h>)
#include <org/allbinary/game/layout/GDUtil.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDWorldImage.h>)
#include <org/allbinary/game/layer/GDWorldImage.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDButtonEffect.h>)
#include <org/allbinary/game/layer/GDButtonEffect.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDBitmapText.h>)
#include <org/allbinary/game/layer/GDBitmapText.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDNode.h>)
#include <org/allbinary/game/layout/GDNode.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDPointer.h>)
#include <org/allbinary/game/layout/GDPointer.h>
#endif
#if __has_include(<org/allbinary/graphics/GPoint.h>)
#include <org/allbinary/graphics/GPoint.h>
#endif
#if __has_include(<org/allbinary/math/RectangleCollisionUtil.h>)
#include <org/allbinary/math/RectangleCollisionUtil.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/allbinary/game/layer/AllBinaryGameLayerManager.h>)
#include <org/allbinary/game/layer/AllBinaryGameLayerManager.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColor.h>)
#include <org/allbinary/graphics/color/BasicColor.h>
#endif
#if __has_include(<org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>)
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>
#endif
#if __has_include(<org/json/me/JSONObject.h>)
#include <org/json/me/JSONObject.h>
#endif
#if __has_include(<org/json/me/JSONTokener.h>)
#include <org/json/me/JSONTokener.h>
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
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTextInputFocus.h")
#include "org/allbinary/game/canvas/GDTextInputFocus.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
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
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstanceSelection.h")
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#endif

        #endif
    
