
        /* Generated Code Do Not Modify */
        



        #ifndef ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_H
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_H

        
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
        
            #include "java/lang/Exception.h"
        
            #include "java/lang/IllegalArgumentException.h"
        
            #include "java/lang/IllegalStateException.h"
        
            #include "java/lang/NumberFormatException.h"
        
            #include "java/lang/System.h"
        
            #include "java/lang/Math.h"
        
            #include "java/lang/Integer.h"
        
            #include "java/lang/Boolean.h"
        
            #include "java/lang/Float.h"
        
            #include "java/lang/Double.h"
        
            #include "java/lang/Runnable.h"
        
#include <java/lang/reflect/Array.h>
#include <java/lang/reflect/Field.h>
#include <java/lang/reflect/Modifier.h>
class GDStructure;
#include <java/util/HashMap.h>
#include <java/util/IdentityHashMap.h>
#include <java/util/Map.h>
#include <java/util/ArrayList.h>
class AllBinaryGameLayerManager;
class GDGameLayer;
class GDMarchingField;
class GDRectanglePath;
class GDStrokeSurface;
class GDWorldImage;
class Image;
class GDRenderView;
class GDChatBubble;
class GDRichText;
class GDPrimitiveDrawing;
class SoftJoystickInterface;
class GDNode;
class GDScreenshot;
class GDPointer;
class GDConfig;
class GDObject;
class TouchScreenFactory;
class TouchScreenTypesFactory;
class BasicColorUtil;
class SmallBasicColorCacheFactory;
class AbeClientInformationInterface;
class BasicArrayList;
class JSONArray;
class JSONObject;
















                                        
        //Current folder imports from return types, extended types, and scope (deduplicated)
        #include "org/allbinary/game/canvas/GDInstructionOperands.h"
#if !__has_include("org/allbinary/game/canvas/GDGameInputProcessor.h") && __has_include("GDGameInputProcessor.h")
#include "GDGameInputProcessor.h"
#else
class GDGameInputProcessor;
#endif
#if !__has_include("org/allbinary/game/canvas/GDSceneGlobals.h") && __has_include("GDSceneGlobals.h")
#include "GDSceneGlobals.h"
#else
class GDSceneGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGlobals.h") && __has_include("GDGlobals.h")
#include "GDGlobals.h"
#else
class GDGlobals;
#endif
#if !__has_include("org/allbinary/game/canvas/GDTextInputFocus.h") && __has_include("GDTextInputFocus.h")
#include "GDTextInputFocus.h"
#else
class GDTextInputFocus;
#endif
#if !__has_include("org/allbinary/game/canvas/GDExtensionObjectList.h") && __has_include("GDExtensionObjectList.h")
#include "GDExtensionObjectList.h"
#else
class GDExtensionObjectList;
#endif
#include "org/allbinary/game/canvas/GDInstructionState.h"
#if !__has_include("org/allbinary/game/canvas/GDRecolorizer.h") && __has_include("GDRecolorizer.h")
#include "GDRecolorizer.h"
#else
class GDRecolorizer;
#endif
#include "org/allbinary/game/canvas/GDSceneSave.h"
#if !__has_include("org/allbinary/game/canvas/GDFlashTransition.h") && __has_include("GDFlashTransition.h")
#include "GDFlashTransition.h"
#else
class GDFlashTransition;
#endif
#if !__has_include("org/allbinary/game/canvas/GDDialogueBox.h") && __has_include("GDDialogueBox.h")
#include "GDDialogueBox.h"
#else
class GDDialogueBox;
#endif
#if !__has_include("org/allbinary/game/canvas/GDWeaponHud.h") && __has_include("GDWeaponHud.h")
#include "GDWeaponHud.h"
#else
class GDWeaponHud;
#endif
#if !__has_include("org/allbinary/game/canvas/GDUpgradePicker.h") && __has_include("GDUpgradePicker.h")
#include "GDUpgradePicker.h"
#else
class GDUpgradePicker;
#endif
#if !__has_include("org/allbinary/game/canvas/GDShopDialog.h") && __has_include("GDShopDialog.h")
#include "GDShopDialog.h"
#else
class GDShopDialog;
#endif
#if !__has_include("org/allbinary/game/canvas/GDSettingsDialog.h") && __has_include("GDSettingsDialog.h")
#include "GDSettingsDialog.h"
#else
class GDSettingsDialog;
#endif
#if !__has_include("org/allbinary/game/canvas/GDDirectories.h") && __has_include("GDDirectories.h")
#include "GDDirectories.h"
#else
class GDDirectories;
#endif
#if !__has_include("org/allbinary/game/canvas/GDAbsorbus.h") && __has_include("GDAbsorbus.h")
#include "GDAbsorbus.h"
#else
class GDAbsorbus;
#endif
#if !__has_include("org/allbinary/game/canvas/GDJointConnector.h") && __has_include("GDJointConnector.h")
#include "GDJointConnector.h"
#else
class GDJointConnector;
#endif
#if !__has_include("org/allbinary/game/canvas/GDDungeonGenerator.h") && __has_include("GDDungeonGenerator.h")
#include "GDDungeonGenerator.h"
#else
class GDDungeonGenerator;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGameOverDialog.h") && __has_include("GDGameOverDialog.h")
#include "GDGameOverDialog.h"
#else
class GDGameOverDialog;
#endif
#if !__has_include("org/allbinary/game/canvas/GDCharacterSelector.h") && __has_include("GDCharacterSelector.h")
#include "GDCharacterSelector.h"
#else
class GDCharacterSelector;
#endif
#if !__has_include("org/allbinary/game/canvas/GDTitleMenu.h") && __has_include("GDTitleMenu.h")
#include "GDTitleMenu.h"
#else
class GDTitleMenu;
#endif
#if !__has_include("org/allbinary/game/canvas/ABToGBUtil.h") && __has_include("ABToGBUtil.h")
#include "ABToGBUtil.h"
#else
class ABToGBUtil;
#endif
#if !__has_include("org/allbinary/game/canvas/GDInstanceSelection.h") && __has_include("GDInstanceSelection.h")
#include "GDInstanceSelection.h"
#else
class GDInstanceSelection;
#endif
#if !__has_include("org/allbinary/game/canvas/GDLinkedGrid.h") && __has_include("GDLinkedGrid.h")
#include "GDLinkedGrid.h"
#else
class GDLinkedGrid;
#endif
#if !__has_include("org/allbinary/game/canvas/GDExtensionExpression.h") && __has_include("GDExtensionExpression.h")
#include "GDExtensionExpression.h"
#else
class GDExtensionExpression;
#endif
#if !__has_include("org/allbinary/game/canvas/GDFieldPath.h") && __has_include("GDFieldPath.h")
#include "GDFieldPath.h"
#else
class GDFieldPath;
#endif
#if !__has_include("org/allbinary/game/canvas/GDFlash.h") && __has_include("GDFlash.h")
#include "GDFlash.h"
#else
class GDFlash;
#endif
#if !__has_include("org/allbinary/game/canvas/GDGamepadTester.h") && __has_include("GDGamepadTester.h")
#include "GDGamepadTester.h"
#else
class GDGamepadTester;
#endif
#if !__has_include("org/allbinary/game/canvas/GDObjectSpawner.h") && __has_include("GDObjectSpawner.h")
#include "GDObjectSpawner.h"
#else
class GDObjectSpawner;
#endif
#if !__has_include("org/allbinary/game/canvas/GDPhysicsWorld.h") && __has_include("GDPhysicsWorld.h")
#include "GDPhysicsWorld.h"
#else
class GDPhysicsWorld;
#endif
//class RayMask;

                                
        #pragma pop_macro("JAVA_COMPLETE_TYPES")

        // One generated instruction. Parameter indices follow the original JSON, including code-only slots. 
class GDInstruction: public GDInstructionOperands {
private: class RayMask;

    private: static /*final*/JavaFin<JavaArray<GDGameLayer*>> NO_PICK;

    private: static JavaVar<GDInstructionState::Orbit*>& NO_ORBIT_owner();
    private: static /*final*/JavaFin<GDInstructionState::Orbit*> NO_ORBIT;

    private: static /*final*/JavaFin<JavaArray<JavaArray<GDWorldImage*>>> NO_RECOLOR_IMAGES;

    private: static /*final*/JavaFin<JavaArray<JavaArray<std::string>>> NO_RECOLOR_NAMES;

    private: static JavaVar<GDSceneSave::Definition*>& NO_SAVE_BINDINGS_owner();
    private: static /*final*/JavaFin<GDSceneSave::Definition*> NO_SAVE_BINDINGS;

    private: static Object* copyValue(Object* source);
    private: static Object* copyValue(const std::string& source) { return JavaTemps().keep(copyValue(JavaTemps().keep(JavaString::box(source)))); }
    private: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> static Object* copyValue(BoxValue source) { return JavaTemps().keep(copyValue(JavaTemps().keep(JavaBoxes::toObject(source)))); }
    private: template<typename BoxElement> static Object* copyValue(JavaArray<BoxElement> source) { return JavaTemps().keep(copyValue(JavaTemps().keep(JavaBoxes::toObject(source)))); }

    private: static /*final*/JavaFin<JavaArray<JavaArray<std::string>>> NO_TESTER_CONTROLS;

    private: static /*final*/JavaFin<JavaArray<std::string>> NO_DEFAULTS;

    private: static /*final*/JavaFin<JavaArray<JavaArray<std::string>>> NO_HEALTH_DEFAULTS;

    private: static bool tileOverlap(GDGameLayer* map, double left, double top, double right, double bottom);

                //@Throws(Exception.constructor)
            
    private: static bool intersectsTiles(GDGameLayer* map, GDGameLayer* other);

    private: static /*final*/JavaFin<JavaArray<double>> NO_CONTACT;

    private: static bool orbitContact(GDObject* surface, GDObject* moving, JavaArray<double> contact);
    private: //array parameters by reference: temporaries

    private: static bool fieldContact(GDMarchingField* field, GDGameLayer* body, JavaArray<double> displacement);
    private: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: static bool intersects(GDGameLayer* first, GDGameLayer* second);

    private: static void restrictLinkSource(ArrayList<GDGameLayer*>* layers, GDGameLayer* source);

                //@Throws(Exception.constructor)
            
    private: static void unlinkAll(GDGameLayer* owner);

                //@Throws(Exception.constructor)
            
    public: static void link(GDGameLayer* first, GDGameLayer* second);

    private: static inline const /*final*/int32_t BOMB_CELL = 48;

    private: static inline const /*final*/int32_t BOMB_CLEARANCE = 59;

    private: static inline const /*final*/int32_t BOMB_DEPTH = 10;

    private: static int32_t bombCoordinate(int32_t position);

    public: static bool around(double angle, double target, double tolerance);

    public: static void moveStackRange(ArrayList<GDGameLayer*>* destination, int32_t height, ArrayList<GDGameLayer*>* source, int32_t lower, int32_t upper);

    public: static int32_t tintColor(std::string color);

    public: static int32_t clamp(int32_t offset, int32_t min, int32_t max, int32_t size);

    public: static double hit(double x, double y, double dx, double dy, double left, double top, double right, double bottom, bool far);

    public: static double boxHit(GDInstructionState* state, double distance, double left, double top, double right, double bottom, double z, double depth);

//inner= member=true isStatic=static
private: class RayMask
            : public virtual Object
             {
/*Static stuff is not allowed for CPP inner classes*//**/


    public: using JavaTwoStep = void;
    public: explicit RayMask(JavaBlank javaBlank);
        
    public: /*final*/std::string name = {};

    public: /*final*/int32_t animation = {};

    public: /*final*/JavaFin<JavaArray<JavaArray<double>>> polygons = {};

public: RayMask(std::string name, int32_t animation, JavaArray<JavaArray<double>> polygons);
public: void javaConstruct(std::string name, int32_t animation, JavaArray<JavaArray<double>> polygons);
    public: //array parameters by reference: temporaries

};

            
    private: static /*final*/JavaFin<JavaArray<RayMask*>> NO_MASKS;

    public: static double hitPolygon(JavaArray<double> points, double x, double y, double dx, double dy, bool far);
    public: //array parameters by reference: temporaries

    public: using JavaTwoStep = void;
    public: explicit GDInstruction(JavaBlank javaBlank);
        
    private: /*final*/std::string type = {};

    private: /*final*/JavaFin<JavaArray<std::string>> parameters = {};

    private: /*final*/bool inverted = {};

    private: /*final*/JavaFin<JavaArray<BasicArrayList*>> channels = {};

public: GDInstruction(GDSceneGlobals* scene, GDGlobals* game, JavaArray<BasicArrayList*> channels, std::string type, bool inverted, JavaArray<std::string> parameters);
public: void javaConstruct(GDSceneGlobals* scene, GDGlobals* game, JavaArray<BasicArrayList*> channels, std::string type, bool inverted, JavaArray<std::string> parameters);
    public: //array parameters by reference: temporaries

    private: int32_t seenSubmissions = {};

    private: bool isSubmitted(GDGameLayer* layer);

    private: /*final*/JavaFin<ArrayList<GDExtensionObjectList*>*> creationBindings = {};

    private: JavaVar<GDInstructionState::Orbit*> orbitDefaults = {};

    private: /*final*/JavaFin<HashMap<std::string, GDExtensionObjectList*>*> namedObjects = {};

    private: /*final*/JavaFin<HashMap<std::string, std::string>*> dungeonImages = {};

    public: GDInstruction* withDungeonObject(std::string name, std::string image, GDExtensionObjectList* binding);

    private: /*final*/JavaFin<HashMap<std::string, std::string>*> sliceImages = {};

    private: JavaArray<JavaArray<GDWorldImage*>> recolorImages = {};

    private: JavaArray<JavaArray<std::string>> recolorNames = {};

    public: GDInstruction* withRecolorFrames(JavaArray<JavaArray<std::string>> names);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    private: void recolor(GDGameLayer* layer);

    public: GDInstruction* withSliceSource(std::string name, std::string resource);

                //@Throws(Exception.constructor)
            
    private: bool sliceObjects(JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

    public: GDInstruction* withNamedObject(std::string name, GDExtensionObjectList* binding);

    private: int32_t targetCollision = {};

    private: double maskAnchorX = {};

    private: double maskAnchorY = {};

    public: GDInstruction* withMaskAnchor(double x, double y);

    private: JavaArray<GDGameLayer*> collisionContext = {};

    private: JavaArray<GDGameLayer*> createSource = {};

    private: int32_t collisionActionOffset = {};

    public: GDInstruction* withCreateSource(JavaArray<GDGameLayer*> context);
    public: //array parameters by reference: temporaries

    public: GDInstruction* withCollisionActionContext(JavaArray<GDGameLayer*> context, int32_t secondOffset);
    public: //array parameters by reference: temporaries

    public: GDInstruction* withCollisionTargets(int32_t node, JavaArray<GDGameLayer*> context);
    public: //array parameters by reference: temporaries

    private: JavaArray<int32_t> choiceBounds = {};

    private: std::string choiceName = {};

    public: GDInstruction* withChoices(std::string name, JavaArray<int32_t> bounds);
    public: //array parameters by reference: temporaries

    private: JavaArray<GDExtensionObjectList*> selectionBoxes = {};

    private: int32_t boxColor = {};

    private: bool drawingStyle = {};

    public: GDInstruction* withDrawingStyle();

    public: GDInstruction* withSelectionBox(GDExtensionObjectList* binding, int32_t color);

                //@Throws(Exception.constructor)
            
    private: bool gridCell();

    private: bool roomView = {};

    private: double initialMotionSetting = {};

    public: GDInstruction* withMotionSetting(double initial);

    private: JavaArray<GDExtensionObjectList*> floodTiles = {};

    public: GDInstruction* withRoomView();

    public: GDInstruction* withFloodTiles(GDExtensionObjectList* tiles);

    private: JavaVar<GDChatBubble*> bubble = {};

    private: JavaArray<GDExtensionObjectList*> bubbleText = {};

    private: JavaArray<std::string> bubbleInitial = {};

    public: GDInstruction* withBubbleText(GDExtensionObjectList* binding, std::string initial);

    public: GDInstruction* withBubbleColor(std::string background, std::string tag);

                //@Throws(Exception.constructor)
            
    private: std::string bubbleString(int32_t index);

    public: GDInstruction* withSatellite(GDExtensionObjectList* binding);

    public: GDInstruction* withOrbit(double quantity, double speed, double radiusX, double radiusY, double spin, double offset, double depth, bool fillGap);

                //@Throws(Exception.constructor)
            
    private: void orbit(GDGameLayer* layer);

    public: GDInstruction* withJoystick(GDExtensionObjectList* binding);

    public: GDInstruction* withPoint(int32_t x, int32_t y);

    private: int32_t resultNode = {};

    public: GDInstruction* withInstanceFilters(int32_t outputNode, JavaArray<int32_t> inputs);
    public: //array parameters by reference: temporaries

    public: GDInstruction* withPositionFilter(std::string target, bool horizontal, std::string op, std::string threshold, bool inverted);

    public: int32_t parameterCount();

    public: std::string p(int32_t index);

                //@Throws(Exception.constructor)
            
    public: double n(int32_t index);

                //@Throws(Exception.constructor)
            
    private: std::string s(int32_t index);

                //@Throws(Exception.constructor)
            
    public: bool executeAwaited(JavaArray<GDNode*> continuation);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: bool execute();

                //@Throws(Exception.constructor)
            
    public: bool executeIndex(int32_t index);

                //@Throws(Exception.constructor)
            
    public: bool executePicked(JavaArray<GDGameLayer*> picked);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: bool executeLinkSource(JavaArray<GDGameLayer*> picked, int32_t slot);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: bool linkCreated(GDGameLayer* created, GDGameLayer* source);

                //@Throws(Exception.constructor)
            
    public: bool scaleCreatedText(JavaArray<GDGameLayer*> created);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: bool executeExtension(JavaArray<std::string> names, JavaArray<Object*> objects, JavaArray<int32_t> ints, JavaArray<int64_t> longs, JavaArray<float> floats);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    public: bool storagePicked(Object* client, JavaArray<GDGameLayer*> layers);
    public: //array parameters by reference: temporaries
    public: bool storagePicked(const std::string& client, JavaArray<GDGameLayer*> layers) { return JavaTemps().keep(storagePicked(JavaTemps().keep(JavaString::box(client)), layers)); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> bool storagePicked(BoxValue client, JavaArray<GDGameLayer*> layers) { return JavaTemps().keep(storagePicked(JavaTemps().keep(JavaBoxes::toObject(client)), layers)); }
    public: template<typename BoxElement> bool storagePicked(JavaArray<BoxElement> client, JavaArray<GDGameLayer*> layers) { return JavaTemps().keep(storagePicked(JavaTemps().keep(JavaBoxes::toObject(client)), layers)); }

                //@Throws(Exception.constructor)
            
    public: bool storageExists(Object* client);
    public: bool storageExists(const std::string& client) { return JavaTemps().keep(storageExists(JavaTemps().keep(JavaString::box(client)))); }
    public: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> bool storageExists(BoxValue client) { return JavaTemps().keep(storageExists(JavaTemps().keep(JavaBoxes::toObject(client)))); }
    public: template<typename BoxElement> bool storageExists(JavaArray<BoxElement> client) { return JavaTemps().keep(storageExists(JavaTemps().keep(JavaBoxes::toObject(client)))); }

    private: JavaVar<GDSceneSave::Definition*> saveBindings = {};

    public: GDInstruction* withSavedVariable(std::string name, bool global);

    public: GDInstruction* withSavedSprite(std::string name, GDExtensionObjectList* factory, bool standard, std::string profiles);

                //@Throws(Exception.constructor)
            
    public: bool storage(AbeClientInformationInterface* client);

                //@Throws(Exception.constructor)
            
    private: Object* storageJson(Object* value);
    private: Object* storageJson(const std::string& value) { return JavaTemps().keep(storageJson(JavaTemps().keep(JavaString::box(value)))); }
    private: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> Object* storageJson(BoxValue value) { return JavaTemps().keep(storageJson(JavaTemps().keep(JavaBoxes::toObject(value)))); }
    private: template<typename BoxElement> Object* storageJson(JavaArray<BoxElement> value) { return JavaTemps().keep(storageJson(JavaTemps().keep(JavaBoxes::toObject(value)))); }

                //@Throws(Exception.constructor)
            
    public: bool readNumber(JSONObject* record, std::string path);

                //@Throws(Exception.constructor)
            
    private: bool copyToArgument(std::string argument, std::string source);

                //@Throws(Exception.constructor)
            
    private: double adjusted(double original);

                //@Throws(Exception.constructor)
            
    private: double adjusted(double original, int32_t operator_);

                //@Throws(Exception.constructor)
            
    private: bool adjustAudioChannel();

                //@Throws(Exception.constructor)
            
    private: bool flag(bool current);

                //@Throws(Exception.constructor)
            
    private: void toggle(Object* owner, std::string path);
    private: void toggle(const std::string& owner, std::string path) { (JavaTemps(), toggle(JavaTemps().keep(JavaString::box(owner)), path)); }
    private: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void toggle(BoxValue owner, std::string path) { (JavaTemps(), toggle(JavaTemps().keep(JavaBoxes::toObject(owner)), path)); }
    private: template<typename BoxElement> void toggle(JavaArray<BoxElement> owner, std::string path) { (JavaTemps(), toggle(JavaTemps().keep(JavaBoxes::toObject(owner)), path)); }

                //@Throws(Exception.constructor)
            
    private: bool matches(double left, int32_t op);

                //@Throws(Exception.constructor)
            
    private: void readStructure(Object* destination, JSONObject* source);
    private: void readStructure(const std::string& destination, JSONObject* source) { (JavaTemps(), readStructure(JavaTemps().keep(JavaString::box(destination)), source)); }
    private: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> void readStructure(BoxValue destination, JSONObject* source) { (JavaTemps(), readStructure(JavaTemps().keep(JavaBoxes::toObject(destination)), source)); }
    private: template<typename BoxElement> void readStructure(JavaArray<BoxElement> destination, JSONObject* source) { (JavaTemps(), readStructure(JavaTemps().keep(JavaBoxes::toObject(destination)), source)); }

                //@Throws(Exception.constructor)
            
    private: Object* jsonValue(Object* item);
    private: Object* jsonValue(const std::string& item) { return JavaTemps().keep(jsonValue(JavaTemps().keep(JavaString::box(item)))); }
    private: template<typename BoxValue, typename std::enable_if<std::is_arithmetic<BoxValue>::value, int>::type = 0> Object* jsonValue(BoxValue item) { return JavaTemps().keep(jsonValue(JavaTemps().keep(JavaBoxes::toObject(item)))); }
    private: template<typename BoxElement> Object* jsonValue(JavaArray<BoxElement> item) { return JavaTemps().keep(jsonValue(JavaTemps().keep(JavaBoxes::toObject(item)))); }

                //@Throws(Exception.constructor)
            
    private: bool followGroup();

                //@Throws(Exception.constructor)
            
    private: bool copyView();

    private: bool copySetting(int32_t index);

                //@Throws(Exception.constructor)
            
    private: bool travel(int32_t index, JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

    private: GDGameLayer* sourceLayerForTravel(JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

    private: int32_t sceneConditionArguments = {};

    public: GDInstruction* withSceneCondition(GDNode* node, int32_t count);

                //@Throws(Exception.constructor)
            
    private: bool evaluateSceneCondition(int32_t index, JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

    public: GDInstruction* withSettingsClient(AbeClientInformationInterface* client);

    private: double noticeDistance = {};

    private: double noticeSeconds = {};

    public: GDInstruction* withFloatingLabel(double distance, double seconds);

    private: std::string directoryResult = {};

    public: GDInstruction* afterDirectoryCreation(std::string result);

                //@Throws(Exception.constructor)
            
    private: bool transition(bool start);

                //@Throws(Exception.constructor)
            
    private: bool dialogueBox();

    private: JavaArray<JavaArray<std::string>> testerControls = {};

    private: int32_t testerWidth = {};

    private: int32_t testerHeight = {};

    private: int32_t testerSceneWidth = {};

    private: int32_t testerSceneHeight = {};

    public: GDInstruction* withGamepadTester(JavaArray<JavaArray<std::string>> controls, int32_t width, int32_t height, int32_t sceneWidth, int32_t sceneHeight);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    private: bool weaponHud();

                //@Throws(Exception.constructor)
            
    private: bool upgradePicker();

                //@Throws(Exception.constructor)
            
    private: bool inventory();

                //@Throws(Exception.constructor)
            
    private: bool dialog();

    private: int32_t absorptionSource = {};

    private: int32_t absorptionTarget = {};

    public: GDInstruction* withAbsorptionSlots(int32_t source, int32_t target);

                //@Throws(Exception.constructor)
            
    private: bool execute(int32_t index, JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

    private: /*final*/JavaFin<ArrayList<JavaArray<std::string>>*> numberFilters = {};

    public: GDInstruction* withNumberFilter(std::string name, std::string operator_, std::string value, bool inverted);

                //@Throws(Exception.constructor)
            
    private: bool matchesNumbers(GDObject* anyType);

    private: /*final*/JavaFin<ArrayList<JavaArray<std::string>>*> stringFilters = {};

    public: GDInstruction* withStringFilter(std::string name, std::string operator_, std::string text, bool inverted);

    private: /*final*/JavaFin<ArrayList<JavaArray<std::string>>*> captionFilters = {};

    public: GDInstruction* withCaptionFilter(std::string operator_, std::string text, bool inverted);

                //@Throws(Exception.constructor)
            
    private: bool matchesCaptions(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    private: bool matchesStrings(GDObject* anyType);

    private: /*final*/JavaFin<HashMap<std::string, GDNode*>*> behaviorExpressions = {};

    private: bool behaviorAction = {};

    private: JavaArray<std::string> behaviorDefaults = {};

    private: bool accumulatedForce = {};

    public: GDInstruction* withAccumulatedForce();

    public: GDInstruction* withBehaviorAction(GDNode* node, JavaArray<std::string> defaults = {});

    private: JavaArray<JavaArray<std::string>> healthDefaults = {};

    public: GDInstruction* withHealthDefaults(std::string initial, std::string maximum);

    private: double swipeSeconds = {};

    private: double swipeDistance = {};

    public: GDInstruction* withSwipe(double seconds, double distance);

    public: GDInstruction* withBehaviorExpression(std::string function, GDNode* node);

                //@Throws(Exception.constructor)
            
    public: double behaviorValue(GDGameLayer* layer, std::string function, std::string argument);

    private: bool pointerFilter = {};

    private: std::string buttonFilter = {};

    private: bool buttonInverted = {};

    public: GDInstruction* withButtonFilter(std::string type, bool inverted);

                //@Throws(Exception.constructor)
            
    private: bool buttonMatches(GDGameLayer* layer, std::string type);

    public: GDInstruction* withPointerSelection(std::string name);

    private: double originX = {};

    private: double originY = {};

    public: GDInstruction* withCollisionOrigin(double x, double y);

    public: GDInstruction* withPointerSource();

    public: GDInstruction* withPointerFilter();

    private: int32_t objectSlot = {};

    private: bool createdOrbitTarget = {};

    private: int32_t fieldCellWidth = {};

    private: int32_t fieldCellHeight = {};

    public: GDInstruction* withCreatedMarchingField(int32_t width, int32_t height);

    private: bool newestStackMember = {};

    public: GDInstruction* withNewestStackMember();

    public: GDInstruction* withCreatedOrbitTarget();

    public: GDInstruction* withNewestInstance();

    private: bool platformCollisionSelection = {};

    public: GDInstruction* withPlatformCollisionSelection();

    private: int32_t collisionSlot = {};

    private: bool iteratedCollisionTarget = {};

    public: GDInstruction* withIteratedCollisionTarget();

    public: GDInstruction* withCollisionSlot(int32_t slot);

    private: bool pairSelection = {};

    private: bool movingPair = {};

    private: int64_t pairFrame = {};

    private: int32_t previousPairX = {};

    private: int32_t previousPairY = {};

                //@Throws(Exception.constructor)
            
    private: bool followRectangleBorder(JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

    private: bool unlinkOnDelete = {};

    public: GDInstruction* withUnlinkOnDelete();

                //@Throws(Exception.constructor)
            
    private: bool canPutBomb(GDGameLayer* player);

                //@Throws(Exception.constructor)
            
    private: void putBomb(GDGameLayer* player);

                //@Throws(Exception.constructor)
            
    private: void bombContact(GDGameLayer* player, bool allow);

                //@Throws(Exception.constructor)
            
    private: bool calculateGridNeighbors();

                //@Throws(Exception.constructor)
            
    private: bool linkHexagonalNeighbors(JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

    private: bool linkPoint(GDGameLayer* neighbor, double x, double y);

                //@Throws(Exception.constructor)
            
    private: bool canReach(JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

    public: GDInstruction* withCollisionPair(int32_t output, bool moving);

                //@Throws(Exception.constructor)
            
    private: bool selectPhysicsPairs();

                //@Throws(Exception.constructor)
            
    private: bool selectPair();

    private: void saveActionPair(GDGameLayer* source, GDGameLayer* target);

                //@Throws(Exception.constructor)
            
    private: bool filteredContact(GDGameLayer* source, GDGameLayer* target);

                //@Throws(Exception.constructor)
            
    private: bool collisionSelection(JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    private: bool colliding(JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

    private: int32_t cameraPointer = {};

    private: int32_t previousPointerX = {};

    private: int32_t previousPointerY = {};

                //@Throws(Exception.constructor)
            
    private: void dragCamera();

    private: bool distanceTargets = {};

    public: GDInstruction* withDistanceTargets(int32_t output);

                //@Throws(Exception.constructor)
            
    private: bool selectDistanceTargets();

    public: GDInstruction* withNearestNode(int32_t node);

    public: GDInstruction* withObjectSlot(int32_t slot);

    private: void pick(JavaArray<GDGameLayer*> picked, GDGameLayer* layer);
    private: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    private: bool objects(std::string name, int32_t index, JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    private: bool test(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    private: int32_t centerPosition(int32_t position, int32_t size, int32_t op);

                //@Throws(Exception.constructor)
            
    public: bool reflect(GDExtensionObjectList* factory);

                //@Throws(Exception.constructor)
            
    private: void bounce(GDGameLayer* layer);

                //@Throws(Exception.constructor)
            
    public: double speedValue(double current, int32_t operator_);

    private: /*final*/JavaFin<JavaArray<GDExtensionObjectList*>> spawnTarget = {};

                //@Throws(Exception.constructor)
            
    public: bool spawn(int32_t index, JavaArray<GDGameLayer*> picked, GDExtensionObjectList* target);
    public: //array parameters by reference: temporaries

                //@Throws(Exception.constructor)
            
    private: void change(GDGameLayer* layer);

    private: void applyEffectColor(GDGameLayer* layer, std::string effect, HashMap<std::string, std::string>* effects);

    public: double expressionProperty(GDObject* anyType, std::string name);

    private: GDGameLayer* pickedViewLayer();

                //@Throws(Exception.constructor)
            
    private: void clampCamera();

                //@Throws(Exception.constructor)
            
    public: bool moveCamera(bool horizontal);

                //@Throws(Exception.constructor)
            
    private: void setCameraOrigin(std::string name, int32_t nextX, int32_t nextY);

                //@Throws(Exception.constructor)
            
    private: bool castViewRay(JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

    private: JavaArray<RayMask*> rayMasks = {};

    public: GDInstruction* withRayMask(std::string name, int32_t animation, JavaArray<JavaArray<double>> polygons);
    public: //array parameters by reference: temporaries

    private: double spriteHit(GDObject* anyType, double x, double y, double dx, double dy, bool far);

                //@Throws(Exception.constructor)
            
    private: bool raycast(JavaArray<GDGameLayer*> picked);
    private: //array parameters by reference: temporaries

    private: void javaFields();


};

            


        #endif //ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_H

        
        #if defined(JAVA_COMPLETE_TYPES) && !defined(ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_H_COMPLETE)
        #define ORG_ALLBINARY_GAME_CANVAS_GDINSTRUCTION_H_COMPLETE
        #if __has_include(<java/lang/reflect/Array.h>)
#include <java/lang/reflect/Array.h>
#endif
#if __has_include(<java/lang/reflect/Field.h>)
#include <java/lang/reflect/Field.h>
#endif
#if __has_include(<java/lang/reflect/Modifier.h>)
#include <java/lang/reflect/Modifier.h>
#endif
#if __has_include(<org/allbinary/game/configuration/persistance/GDStructure.h>)
#include <org/allbinary/game/configuration/persistance/GDStructure.h>
#endif
#if __has_include(<java/util/HashMap.h>)
#include <java/util/HashMap.h>
#endif
#if __has_include(<java/util/IdentityHashMap.h>)
#include <java/util/IdentityHashMap.h>
#endif
#if __has_include(<java/util/Map.h>)
#include <java/util/Map.h>
#endif
#if __has_include(<java/util/ArrayList.h>)
#include <java/util/ArrayList.h>
#endif
#if __has_include(<org/allbinary/game/layer/AllBinaryGameLayerManager.h>)
#include <org/allbinary/game/layer/AllBinaryGameLayerManager.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDGameLayer.h>)
#include <org/allbinary/game/layer/GDGameLayer.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDMarchingField.h>)
#include <org/allbinary/game/layer/GDMarchingField.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDRectanglePath.h>)
#include <org/allbinary/game/layer/GDRectanglePath.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDStrokeSurface.h>)
#include <org/allbinary/game/layer/GDStrokeSurface.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDWorldImage.h>)
#include <org/allbinary/game/layer/GDWorldImage.h>
#endif
#if __has_include(<javax/microedition/lcdui/Image.h>)
#include <javax/microedition/lcdui/Image.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDRenderView.h>)
#include <org/allbinary/game/layer/GDRenderView.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDChatBubble.h>)
#include <org/allbinary/game/layer/GDChatBubble.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDRichText.h>)
#include <org/allbinary/game/layer/GDRichText.h>
#endif
#if __has_include(<org/allbinary/game/layer/GDPrimitiveDrawing.h>)
#include <org/allbinary/game/layer/GDPrimitiveDrawing.h>
#endif
#if __has_include(<org/allbinary/game/layer/SoftJoystickInterface.h>)
#include <org/allbinary/game/layer/SoftJoystickInterface.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDNode.h>)
#include <org/allbinary/game/layout/GDNode.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDScreenshot.h>)
#include <org/allbinary/game/layout/GDScreenshot.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDPointer.h>)
#include <org/allbinary/game/layout/GDPointer.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDConfig.h>)
#include <org/allbinary/game/layout/GDConfig.h>
#endif
#if __has_include(<org/allbinary/game/layout/GDObject.h>)
#include <org/allbinary/game/layout/GDObject.h>
#endif
#if __has_include(<org/allbinary/input/motion/button/TouchScreenFactory.h>)
#include <org/allbinary/input/motion/button/TouchScreenFactory.h>
#endif
#if __has_include(<org/allbinary/input/motion/button/TouchScreenTypesFactory.h>)
#include <org/allbinary/input/motion/button/TouchScreenTypesFactory.h>
#endif
#if __has_include(<org/allbinary/graphics/color/BasicColorUtil.h>)
#include <org/allbinary/graphics/color/BasicColorUtil.h>
#endif
#if __has_include(<org/allbinary/graphics/color/SmallBasicColorCacheFactory.h>)
#include <org/allbinary/graphics/color/SmallBasicColorCacheFactory.h>
#endif
#if __has_include(<org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>)
#include <org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h>
#endif
#if __has_include(<org/allbinary/util/BasicArrayList.h>)
#include <org/allbinary/util/BasicArrayList.h>
#endif
#if __has_include(<org/json/me/JSONArray.h>)
#include <org/json/me/JSONArray.h>
#endif
#if __has_include(<org/json/me/JSONObject.h>)
#include <org/json/me/JSONObject.h>
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionOperands.h")
#include "org/allbinary/game/canvas/GDInstructionOperands.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameInputProcessor.h")
#include "org/allbinary/game/canvas/GDGameInputProcessor.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTextInputFocus.h")
#include "org/allbinary/game/canvas/GDTextInputFocus.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDRecolorizer.h")
#include "org/allbinary/game/canvas/GDRecolorizer.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneSave.h")
#include "org/allbinary/game/canvas/GDSceneSave.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlashTransition.h")
#include "org/allbinary/game/canvas/GDFlashTransition.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDialogueBox.h")
#include "org/allbinary/game/canvas/GDDialogueBox.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDWeaponHud.h")
#include "org/allbinary/game/canvas/GDWeaponHud.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDUpgradePicker.h")
#include "org/allbinary/game/canvas/GDUpgradePicker.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDShopDialog.h")
#include "org/allbinary/game/canvas/GDShopDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDirectories.h")
#include "org/allbinary/game/canvas/GDDirectories.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDAbsorbus.h")
#include "org/allbinary/game/canvas/GDAbsorbus.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDJointConnector.h")
#include "org/allbinary/game/canvas/GDJointConnector.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDDungeonGenerator.h")
#include "org/allbinary/game/canvas/GDDungeonGenerator.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGameOverDialog.h")
#include "org/allbinary/game/canvas/GDGameOverDialog.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDCharacterSelector.h")
#include "org/allbinary/game/canvas/GDCharacterSelector.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDTitleMenu.h")
#include "org/allbinary/game/canvas/GDTitleMenu.h"
#endif
#if __has_include("org/allbinary/game/canvas/ABToGBUtil.h")
#include "org/allbinary/game/canvas/ABToGBUtil.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstanceSelection.h")
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDLinkedGrid.h")
#include "org/allbinary/game/canvas/GDLinkedGrid.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionExpression.h")
#include "org/allbinary/game/canvas/GDExtensionExpression.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFieldPath.h")
#include "org/allbinary/game/canvas/GDFieldPath.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDFlash.h")
#include "org/allbinary/game/canvas/GDFlash.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGamepadTester.h")
#include "org/allbinary/game/canvas/GDGamepadTester.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDObjectSpawner.h")
#include "org/allbinary/game/canvas/GDObjectSpawner.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif

        #endif
    
