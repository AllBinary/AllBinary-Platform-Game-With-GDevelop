// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/jbox2d/collision/shapes/CircleShape.h"
#include "org/jbox2d/collision/shapes/PolygonShape.h"
#include "org/jbox2d/common/Vec2.h"
#include "org/jbox2d/dynamics/Body.h"
#include "org/jbox2d/dynamics/BodyDef.h"
#include "org/jbox2d/dynamics/BodyType.h"
#include "org/jbox2d/dynamics/FixtureDef.h"
#include "org/jbox2d/dynamics/World.h"
#include "org/jbox2d/dynamics/joints/FrictionJointDef.h"
#include "org/jbox2d/dynamics/joints/GearJointDef.h"
#include "org/jbox2d/dynamics/joints/Joint.h"
#include "org/jbox2d/dynamics/joints/PrismaticJoint.h"
#include "org/jbox2d/dynamics/joints/RevoluteJoint.h"
#include "org/jbox2d/dynamics/joints/WheelJoint.h"
#include "org/jbox2d/dynamics/joints/MouseJoint.h"
#include "org/jbox2d/dynamics/joints/MouseJointDef.h"
#include "org/jbox2d/dynamics/joints/RevoluteJointDef.h"
#if __has_include("org/allbinary/game/canvas/GDPhysicsPool.h")
#include "org/allbinary/game/canvas/GDPhysicsPool.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsContacts.h")
#include "org/allbinary/game/canvas/GDPhysicsContacts.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsJoints.h")
#include "org/allbinary/game/canvas/GDPhysicsJoints.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsJointSettings.h")
#include "org/allbinary/game/canvas/GDPhysicsJointSettings.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/allbinary/game/canvas/Set.h")
#include "org/allbinary/game/canvas/Set.h"
#endif
#if __has_include("org/allbinary/game/layer/Set.h")
#include "org/allbinary/game/layer/Set.h"
#endif
#if __has_include("org/allbinary/game/layout/Set.h")
#include "org/allbinary/game/layout/Set.h"
#endif
#if __has_include("org/allbinary/game/layout/Set.h")
#include "org/allbinary/game/layout/Set.h"
#endif
#if __has_include("org/allbinary/util/Set.h")
#include "org/allbinary/util/Set.h"
#endif
#if __has_include("org/jbox2d/collision/shapes/Set.h")
#include "org/jbox2d/collision/shapes/Set.h"
#endif
#if __has_include("org/jbox2d/collision/shapes/Set.h")
#include "org/jbox2d/collision/shapes/Set.h"
#endif
#if __has_include("org/jbox2d/common/Set.h")
#include "org/jbox2d/common/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/Set.h")
#include "org/jbox2d/dynamics/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/Set.h")
#include "org/jbox2d/dynamics/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/Set.h")
#include "org/jbox2d/dynamics/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/Set.h")
#include "org/jbox2d/dynamics/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/Set.h")
#include "org/jbox2d/dynamics/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Set.h")
#include "org/jbox2d/dynamics/joints/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Set.h")
#include "org/jbox2d/dynamics/joints/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Set.h")
#include "org/jbox2d/dynamics/joints/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Set.h")
#include "org/jbox2d/dynamics/joints/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Set.h")
#include "org/jbox2d/dynamics/joints/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Set.h")
#include "org/jbox2d/dynamics/joints/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Set.h")
#include "org/jbox2d/dynamics/joints/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Set.h")
#include "org/jbox2d/dynamics/joints/Set.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Set.h")
#include "org/jbox2d/dynamics/joints/Set.h"
#endif
#if __has_include("java/util/Set.h")
#include "java/util/Set.h"
#elif __has_include("java/io/Set.h")
#include "java/io/Set.h"
#elif __has_include("java/lang/reflect/Set.h")
#include "java/lang/reflect/Set.h"
#elif __has_include("java/net/Set.h")
#include "java/net/Set.h"
#endif
#if __has_include("org/allbinary/game/canvas/Collection.h")
#include "org/allbinary/game/canvas/Collection.h"
#endif
#if __has_include("org/allbinary/game/layer/Collection.h")
#include "org/allbinary/game/layer/Collection.h"
#endif
#if __has_include("org/allbinary/game/layout/Collection.h")
#include "org/allbinary/game/layout/Collection.h"
#endif
#if __has_include("org/allbinary/game/layout/Collection.h")
#include "org/allbinary/game/layout/Collection.h"
#endif
#if __has_include("org/allbinary/util/Collection.h")
#include "org/allbinary/util/Collection.h"
#endif
#if __has_include("org/jbox2d/collision/shapes/Collection.h")
#include "org/jbox2d/collision/shapes/Collection.h"
#endif
#if __has_include("org/jbox2d/collision/shapes/Collection.h")
#include "org/jbox2d/collision/shapes/Collection.h"
#endif
#if __has_include("org/jbox2d/common/Collection.h")
#include "org/jbox2d/common/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/Collection.h")
#include "org/jbox2d/dynamics/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/Collection.h")
#include "org/jbox2d/dynamics/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/Collection.h")
#include "org/jbox2d/dynamics/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/Collection.h")
#include "org/jbox2d/dynamics/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/Collection.h")
#include "org/jbox2d/dynamics/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Collection.h")
#include "org/jbox2d/dynamics/joints/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Collection.h")
#include "org/jbox2d/dynamics/joints/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Collection.h")
#include "org/jbox2d/dynamics/joints/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Collection.h")
#include "org/jbox2d/dynamics/joints/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Collection.h")
#include "org/jbox2d/dynamics/joints/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Collection.h")
#include "org/jbox2d/dynamics/joints/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Collection.h")
#include "org/jbox2d/dynamics/joints/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Collection.h")
#include "org/jbox2d/dynamics/joints/Collection.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Collection.h")
#include "org/jbox2d/dynamics/joints/Collection.h"
#endif
#if __has_include("java/util/Collection.h")
#include "java/util/Collection.h"
#elif __has_include("java/io/Collection.h")
#include "java/io/Collection.h"
#elif __has_include("java/lang/reflect/Collection.h")
#include "java/lang/reflect/Collection.h"
#elif __has_include("java/net/Collection.h")
#include "java/net/Collection.h"
#endif


typedef struct GDPhysicsWorld_Config GDPhysicsWorld_Config;
struct GDPhysicsWorld_Config {
    const char* activationName;
    BodyDef* body;
    FixtureDef* fixture;
    HashMap* anchors;
    bool circle;
    double width;
    double height;
    double offsetX;
    double offsetY;
    bool draggable;
    const char* button;
    double force;
    double frequency;
    double damping;
};
extern const JavaRefs GDPhysicsWorld_Config_refs;


GDPhysicsWorld_Config* GDPhysicsWorld_Config_new(void);
void GDPhysicsWorld_Config_init(GDPhysicsWorld_Config* this);
#define GDPhysicsWorld_Config_new0 GDPhysicsWorld_Config_new
#define GDPhysicsWorld_Config_init0 GDPhysicsWorld_Config_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPhysicsWorld_Config_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPhysicsWorld_Config_register(void);

typedef struct GDPhysicsWorld_Entry GDPhysicsWorld_Entry;
struct GDPhysicsWorld_Entry {
    Body* body;
    GDPhysicsWorld_Config* config;
    int32_t x;
    int32_t y;
    int16_t angle;
    int32_t seen;
    int32_t dragId;
    int32_t dragPointer;
    bool trackingContacts;
    GDPhysicsContacts* contacts;
};
extern const JavaRefs GDPhysicsWorld_Entry_refs;


GDPhysicsWorld_Entry* GDPhysicsWorld_Entry_new(Body* body, GDPhysicsWorld_Config* config, GDObject* anyType);
    
void GDPhysicsWorld_Entry_init(GDPhysicsWorld_Entry* this, Body* body, GDPhysicsWorld_Config* config, GDObject* anyType);
#define GDPhysicsWorld_Entry_new3 GDPhysicsWorld_Entry_new
#define GDPhysicsWorld_Entry_init3 GDPhysicsWorld_Entry_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPhysicsWorld_Entry_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPhysicsWorld_Entry_register(void);

    
// collision filtering, while a bounded impulse follows the requested relative pose.
typedef struct GDPhysicsWorld_Drive GDPhysicsWorld_Drive;
struct GDPhysicsWorld_Drive {
    Vec2* offset;
    float angle;
    float force;
    float torque;
    float correction;
};
extern const JavaRefs GDPhysicsWorld_Drive_refs;


GDPhysicsWorld_Drive* GDPhysicsWorld_Drive_new(GDInstruction* data, float scale);
    
void GDPhysicsWorld_Drive_init(GDPhysicsWorld_Drive* this, GDInstruction* data, float scale);
    
void GDPhysicsWorld_Drive_step(GDPhysicsWorld_Drive* this, Joint* joint, float dt);
#define GDPhysicsWorld_Drive_new2 GDPhysicsWorld_Drive_new
#define GDPhysicsWorld_Drive_init2 GDPhysicsWorld_Drive_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPhysicsWorld_Drive_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPhysicsWorld_Drive_register(void);

    
    
JAVA_REFS_OF(GDPhysicsWorld, nullptr, JAVA_FIELD_OFFSET(GDPhysicsWorld, pool), JAVA_FIELD_OFFSET(GDPhysicsWorld, world), JAVA_FIELD_OFFSET(GDPhysicsWorld, fixed), JAVA_FIELD_OFFSET(GDPhysicsWorld, bodies), JAVA_FIELD_OFFSET(GDPhysicsWorld, contactQueries), JAVA_FIELD_OFFSET(GDPhysicsWorld, joints), JAVA_FIELD_OFFSET(GDPhysicsWorld, cameraTargets), JAVA_FIELD_OFFSET(GDPhysicsWorld, templates), JAVA_FIELD_OFFSET(GDPhysicsWorld, sequence), JAVA_FIELD_OFFSET(GDPhysicsWorld, scale), JAVA_FIELD_OFFSET(GDPhysicsWorld, rate), JAVA_FIELD_OFFSET(GDPhysicsWorld, frame), JAVA_FIELD_OFFSET(GDPhysicsWorld, drives), JAVA_FIELD_OFFSET(GDPhysicsWorld, inverseStep), -1);














static Vec2* GDPhysicsWorld_point(GDPhysicsWorld* this, double x, double y);

static Vec2* GDPhysicsWorld_center(GDPhysicsWorld* this, GDObject* anyType);

static GDPhysicsWorld_Entry* GDPhysicsWorld_attach(GDPhysicsWorld* this, GDGameLayer* layer, const char* name);








static int32_t GDPhysicsWorld_add(GDPhysicsWorld* this, Joint* joint);






static Body* GDPhysicsWorld_body(GDPhysicsWorld* this, GDGameLayer* layer);
























static void GDPhysicsWorld_staticInitBody(void) {
}

void GDPhysicsWorld_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPhysicsWorld", GDPhysicsWorld_staticInitBody);
}

void GDPhysicsWorld_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPhysicsWorld", nullptr);
    java_register_class_name("GDPhysicsWorld", "org.allbinary.game.canvas.GDPhysicsWorld");
    java_register_method("GDPhysicsWorld", "<new>", (void*) GDPhysicsWorld_new);
    java_register_method("GDPhysicsWorld", "followCamera", (void*) GDPhysicsWorld_followCamera);
    java_register_method("GDPhysicsWorld", "followCamera(String|GDGameLayer|)", (void*) GDPhysicsWorld_followCamera);
    java_register_method("GDPhysicsWorld", "followCamera@3", (void*) GDPhysicsWorld_followCamera);
    java_register_method("GDPhysicsWorld", "timeScale", (void*) GDPhysicsWorld_timeScale1);
    java_register_method("GDPhysicsWorld", "timeScale()", (void*) GDPhysicsWorld_timeScale1);
    java_register_method("GDPhysicsWorld", "timeScale@1", (void*) GDPhysicsWorld_timeScale1);
    java_register_method("GDPhysicsWorld", "timeScale(double|)", (void*) GDPhysicsWorld_timeScale2);
    java_register_method("GDPhysicsWorld", "timeScale@2", (void*) GDPhysicsWorld_timeScale2);
    java_register_method("GDPhysicsWorld", "gravity", (void*) GDPhysicsWorld_gravity);
    java_register_method("GDPhysicsWorld", "gravity(double|double|)", (void*) GDPhysicsWorld_gravity);
    java_register_method("GDPhysicsWorld", "gravity@3", (void*) GDPhysicsWorld_gravity);
    java_register_method("GDPhysicsWorld", "ready", (void*) GDPhysicsWorld_ready);
    java_register_method("GDPhysicsWorld", "ready()", (void*) GDPhysicsWorld_ready);
    java_register_method("GDPhysicsWorld", "ready@1", (void*) GDPhysicsWorld_ready);
    java_register_method("GDPhysicsWorld", "restorePlacement", (void*) GDPhysicsWorld_restorePlacement);
    java_register_method("GDPhysicsWorld", "restorePlacement(GDGameLayer|)", (void*) GDPhysicsWorld_restorePlacement);
    java_register_method("GDPhysicsWorld", "restorePlacement@2", (void*) GDPhysicsWorld_restorePlacement);
    java_register_method("GDPhysicsWorld", "begin", (void*) GDPhysicsWorld_begin);
    java_register_method("GDPhysicsWorld", "begin(double|double|double|)", (void*) GDPhysicsWorld_begin);
    java_register_method("GDPhysicsWorld", "begin@4", (void*) GDPhysicsWorld_begin);
    java_register_method("GDPhysicsWorld", "bind", (void*) GDPhysicsWorld_bind);
    java_register_method("GDPhysicsWorld", "bind(BasicArrayList|String|String|String|double|double|double|double|double|double|double|double|double|double|boolean|boolean|boolean|int|int|boolean|String|double|double|double|)", (void*) GDPhysicsWorld_bind);
    java_register_method("GDPhysicsWorld", "bind@25", (void*) GDPhysicsWorld_bind);
    java_register_method("GDPhysicsWorld", "configureActivation", (void*) GDPhysicsWorld_configureActivation);
    java_register_method("GDPhysicsWorld", "configureActivation(String|String|)", (void*) GDPhysicsWorld_configureActivation);
    java_register_method("GDPhysicsWorld", "configureActivation@3", (void*) GDPhysicsWorld_configureActivation);
    java_register_method("GDPhysicsWorld", "anchor", (void*) GDPhysicsWorld_anchor);
    java_register_method("GDPhysicsWorld", "anchor(String|String|double|double|)", (void*) GDPhysicsWorld_anchor);
    java_register_method("GDPhysicsWorld", "anchor@5", (void*) GDPhysicsWorld_anchor);
    java_register_method("GDPhysicsWorld", "hasAnchor", (void*) GDPhysicsWorld_hasAnchor);
    java_register_method("GDPhysicsWorld", "hasAnchor(GDGameLayer|String|)", (void*) GDPhysicsWorld_hasAnchor);
    java_register_method("GDPhysicsWorld", "hasAnchor@3", (void*) GDPhysicsWorld_hasAnchor);
    java_register_method("GDPhysicsWorld", "anchorValue", (void*) GDPhysicsWorld_anchorValue);
    java_register_method("GDPhysicsWorld", "anchorValue(GDGameLayer|String|boolean|)", (void*) GDPhysicsWorld_anchorValue);
    java_register_method("GDPhysicsWorld", "anchorValue@4", (void*) GDPhysicsWorld_anchorValue);
    java_register_method("GDPhysicsWorld", "point", (void*) GDPhysicsWorld_point);
    java_register_method("GDPhysicsWorld", "point(double|double|)", (void*) GDPhysicsWorld_point);
    java_register_method("GDPhysicsWorld", "point@3", (void*) GDPhysicsWorld_point);
    java_register_method("GDPhysicsWorld", "center", (void*) GDPhysicsWorld_center);
    java_register_method("GDPhysicsWorld", "center(GDObject|)", (void*) GDPhysicsWorld_center);
    java_register_method("GDPhysicsWorld", "center@2", (void*) GDPhysicsWorld_center);
    java_register_method("GDPhysicsWorld", "attach", (void*) GDPhysicsWorld_attach);
    java_register_method("GDPhysicsWorld", "attach(GDGameLayer|String|)", (void*) GDPhysicsWorld_attach);
    java_register_method("GDPhysicsWorld", "attach@3", (void*) GDPhysicsWorld_attach);
    java_register_method("GDPhysicsWorld", "connect", (void*) GDPhysicsWorld_connect);
    java_register_method("GDPhysicsWorld", "connect(String|GDGameLayer|GDGameLayer|GDInstruction|)", (void*) GDPhysicsWorld_connect);
    java_register_method("GDPhysicsWorld", "connect@5", (void*) GDPhysicsWorld_connect);
    java_register_method("GDPhysicsWorld", "gear", (void*) GDPhysicsWorld_gear);
    java_register_method("GDPhysicsWorld", "gear(GDInstruction|)", (void*) GDPhysicsWorld_gear);
    java_register_method("GDPhysicsWorld", "gear@2", (void*) GDPhysicsWorld_gear);
    java_register_method("GDPhysicsWorld", "sleeping", (void*) GDPhysicsWorld_sleeping);
    java_register_method("GDPhysicsWorld", "sleeping(GDGameLayer|)", (void*) GDPhysicsWorld_sleeping);
    java_register_method("GDPhysicsWorld", "sleeping@2", (void*) GDPhysicsWorld_sleeping);
    java_register_method("GDPhysicsWorld", "firstJointBody", (void*) GDPhysicsWorld_firstJointBody);
    java_register_method("GDPhysicsWorld", "firstJointBody(GDGameLayer|int|)", (void*) GDPhysicsWorld_firstJointBody);
    java_register_method("GDPhysicsWorld", "firstJointBody@3", (void*) GDPhysicsWorld_firstJointBody);
    java_register_method("GDPhysicsWorld", "changeGravityY", (void*) GDPhysicsWorld_changeGravityY);
    java_register_method("GDPhysicsWorld", "changeGravityY(GDInstruction|)", (void*) GDPhysicsWorld_changeGravityY);
    java_register_method("GDPhysicsWorld", "changeGravityY@2", (void*) GDPhysicsWorld_changeGravityY);
    java_register_method("GDPhysicsWorld", "jointValue", (void*) GDPhysicsWorld_jointValue);
    java_register_method("GDPhysicsWorld", "jointValue(String|int|)", (void*) GDPhysicsWorld_jointValue);
    java_register_method("GDPhysicsWorld", "jointValue@3", (void*) GDPhysicsWorld_jointValue);
    java_register_method("GDPhysicsWorld", "adjustJoint", (void*) GDPhysicsWorld_adjustJoint);
    java_register_method("GDPhysicsWorld", "adjustJoint(String|GDInstruction|)", (void*) GDPhysicsWorld_adjustJoint);
    java_register_method("GDPhysicsWorld", "adjustJoint@3", (void*) GDPhysicsWorld_adjustJoint);
    java_register_method("GDPhysicsWorld", "add", (void*) GDPhysicsWorld_add);
    java_register_method("GDPhysicsWorld", "add(Joint|)", (void*) GDPhysicsWorld_add);
    java_register_method("GDPhysicsWorld", "add@2", (void*) GDPhysicsWorld_add);
    java_register_method("GDPhysicsWorld", "mouse", (void*) GDPhysicsWorld_mouse);
    java_register_method("GDPhysicsWorld", "mouse(GDGameLayer|double|double|double|double|double|)", (void*) GDPhysicsWorld_mouse);
    java_register_method("GDPhysicsWorld", "mouse@7", (void*) GDPhysicsWorld_mouse);
    java_register_method("GDPhysicsWorld", "target", (void*) GDPhysicsWorld_target);
    java_register_method("GDPhysicsWorld", "target(int|double|double|)", (void*) GDPhysicsWorld_target);
    java_register_method("GDPhysicsWorld", "target@4", (void*) GDPhysicsWorld_target);
    java_register_method("GDPhysicsWorld", "remove", (void*) GDPhysicsWorld_remove);
    java_register_method("GDPhysicsWorld", "remove(int|)", (void*) GDPhysicsWorld_remove);
    java_register_method("GDPhysicsWorld", "remove@2", (void*) GDPhysicsWorld_remove);
    java_register_method("GDPhysicsWorld", "pivot", (void*) GDPhysicsWorld_pivot);
    java_register_method("GDPhysicsWorld", "pivot(GDGameLayer|double|double|boolean|double|double|double|boolean|double|double|)", (void*) GDPhysicsWorld_pivot);
    java_register_method("GDPhysicsWorld", "pivot@11", (void*) GDPhysicsWorld_pivot);
    java_register_method("GDPhysicsWorld", "reactionForce", (void*) GDPhysicsWorld_reactionForce);
    java_register_method("GDPhysicsWorld", "reactionForce(int|)", (void*) GDPhysicsWorld_reactionForce);
    java_register_method("GDPhysicsWorld", "reactionForce@2", (void*) GDPhysicsWorld_reactionForce);
    java_register_method("GDPhysicsWorld", "body", (void*) GDPhysicsWorld_body);
    java_register_method("GDPhysicsWorld", "body(GDGameLayer|)", (void*) GDPhysicsWorld_body);
    java_register_method("GDPhysicsWorld", "body@2", (void*) GDPhysicsWorld_body);
    java_register_method("GDPhysicsWorld", "stationary", (void*) GDPhysicsWorld_stationary);
    java_register_method("GDPhysicsWorld", "stationary(GDGameLayer|)", (void*) GDPhysicsWorld_stationary);
    java_register_method("GDPhysicsWorld", "stationary@2", (void*) GDPhysicsWorld_stationary);
    java_register_method("GDPhysicsWorld", "stationaryMode", (void*) GDPhysicsWorld_stationaryMode);
    java_register_method("GDPhysicsWorld", "stationaryMode(GDGameLayer|)", (void*) GDPhysicsWorld_stationaryMode);
    java_register_method("GDPhysicsWorld", "stationaryMode@2", (void*) GDPhysicsWorld_stationaryMode);
    java_register_method("GDPhysicsWorld", "fixedRotation", (void*) GDPhysicsWorld_fixedRotation);
    java_register_method("GDPhysicsWorld", "fixedRotation(GDGameLayer|boolean|)", (void*) GDPhysicsWorld_fixedRotation);
    java_register_method("GDPhysicsWorld", "fixedRotation@3", (void*) GDPhysicsWorld_fixedRotation);
    java_register_method("GDPhysicsWorld", "resizeCircle", (void*) GDPhysicsWorld_resizeCircle);
    java_register_method("GDPhysicsWorld", "resizeCircle(GDGameLayer|int|)", (void*) GDPhysicsWorld_resizeCircle);
    java_register_method("GDPhysicsWorld", "resizeCircle@3", (void*) GDPhysicsWorld_resizeCircle);
    java_register_method("GDPhysicsWorld", "velocity", (void*) GDPhysicsWorld_velocity3);
    java_register_method("GDPhysicsWorld", "velocity(GDGameLayer|boolean|)", (void*) GDPhysicsWorld_velocity3);
    java_register_method("GDPhysicsWorld", "velocity@3", (void*) GDPhysicsWorld_velocity3);
    java_register_method("GDPhysicsWorld", "velocity(GDGameLayer|double|double|)", (void*) GDPhysicsWorld_velocity4);
    java_register_method("GDPhysicsWorld", "velocity@4", (void*) GDPhysicsWorld_velocity4);
    java_register_method("GDPhysicsWorld", "damping", (void*) GDPhysicsWorld_damping2);
    java_register_method("GDPhysicsWorld", "damping(GDGameLayer|)", (void*) GDPhysicsWorld_damping2);
    java_register_method("GDPhysicsWorld", "damping@2", (void*) GDPhysicsWorld_damping2);
    java_register_method("GDPhysicsWorld", "damping(GDGameLayer|double|)", (void*) GDPhysicsWorld_damping3);
    java_register_method("GDPhysicsWorld", "damping@3", (void*) GDPhysicsWorld_damping3);
    java_register_method("GDPhysicsWorld", "torque", (void*) GDPhysicsWorld_torque);
    java_register_method("GDPhysicsWorld", "torque(GDGameLayer|double|)", (void*) GDPhysicsWorld_torque);
    java_register_method("GDPhysicsWorld", "torque@3", (void*) GDPhysicsWorld_torque);
    java_register_method("GDPhysicsWorld", "dragging", (void*) GDPhysicsWorld_dragging);
    java_register_method("GDPhysicsWorld", "dragging(GDGameLayer|)", (void*) GDPhysicsWorld_dragging);
    java_register_method("GDPhysicsWorld", "dragging@2", (void*) GDPhysicsWorld_dragging);
    java_register_method("GDPhysicsWorld", "release", (void*) GDPhysicsWorld_release);
    java_register_method("GDPhysicsWorld", "release(GDGameLayer|)", (void*) GDPhysicsWorld_release);
    java_register_method("GDPhysicsWorld", "release@2", (void*) GDPhysicsWorld_release);
    java_register_method("GDPhysicsWorld", "dragButton", (void*) GDPhysicsWorld_dragButton);
    java_register_method("GDPhysicsWorld", "dragButton(GDGameLayer|String|)", (void*) GDPhysicsWorld_dragButton);
    java_register_method("GDPhysicsWorld", "dragButton@3", (void*) GDPhysicsWorld_dragButton);
    java_register_method("GDPhysicsWorld", "dragSetting", (void*) GDPhysicsWorld_dragSetting);
    java_register_method("GDPhysicsWorld", "dragSetting(GDGameLayer|String|double|)", (void*) GDPhysicsWorld_dragSetting);
    java_register_method("GDPhysicsWorld", "dragSetting@4", (void*) GDPhysicsWorld_dragSetting);
    java_register_method("GDPhysicsWorld", "mass", (void*) GDPhysicsWorld_mass);
    java_register_method("GDPhysicsWorld", "mass(GDGameLayer|)", (void*) GDPhysicsWorld_mass);
    java_register_method("GDPhysicsWorld", "mass@2", (void*) GDPhysicsWorld_mass);
    java_register_method("GDPhysicsWorld", "massCenter", (void*) GDPhysicsWorld_massCenter);
    java_register_method("GDPhysicsWorld", "massCenter(GDGameLayer|boolean|)", (void*) GDPhysicsWorld_massCenter);
    java_register_method("GDPhysicsWorld", "massCenter@3", (void*) GDPhysicsWorld_massCenter);
    java_register_method("GDPhysicsWorld", "impulseToward", (void*) GDPhysicsWorld_impulseToward);
    java_register_method("GDPhysicsWorld", "impulseToward(GDGameLayer|double|double|double|double|double|)", (void*) GDPhysicsWorld_impulseToward);
    java_register_method("GDPhysicsWorld", "impulseToward@7", (void*) GDPhysicsWorld_impulseToward);
    java_register_method("GDPhysicsWorld", "impulseAt", (void*) GDPhysicsWorld_impulseAt);
    java_register_method("GDPhysicsWorld", "impulseAt(GDGameLayer|double|double|double|double|)", (void*) GDPhysicsWorld_impulseAt);
    java_register_method("GDPhysicsWorld", "impulseAt@6", (void*) GDPhysicsWorld_impulseAt);
    java_register_method("GDPhysicsWorld", "forceAt", (void*) GDPhysicsWorld_forceAt);
    java_register_method("GDPhysicsWorld", "forceAt(GDGameLayer|double|double|double|double|)", (void*) GDPhysicsWorld_forceAt);
    java_register_method("GDPhysicsWorld", "forceAt@6", (void*) GDPhysicsWorld_forceAt);
    java_register_method("GDPhysicsWorld", "dynamic", (void*) GDPhysicsWorld_dynamic);
    java_register_method("GDPhysicsWorld", "dynamic(GDGameLayer|)", (void*) GDPhysicsWorld_dynamic);
    java_register_method("GDPhysicsWorld", "dynamic@2", (void*) GDPhysicsWorld_dynamic);
    java_register_method("GDPhysicsWorld", "force", (void*) GDPhysicsWorld_force);
    java_register_method("GDPhysicsWorld", "force(GDGameLayer|double|double|double|double|double|)", (void*) GDPhysicsWorld_force);
    java_register_method("GDPhysicsWorld", "force@7", (void*) GDPhysicsWorld_force);
    java_register_method("GDPhysicsWorld", "touching", (void*) GDPhysicsWorld_touching4_1);
    java_register_method("GDPhysicsWorld", "touching(GDGameLayer|ArrayList|boolean|)", (void*) GDPhysicsWorld_touching4_1);
    java_register_method("GDPhysicsWorld", "touching@4_1", (void*) GDPhysicsWorld_touching4_1);
    java_register_method("GDPhysicsWorld", "touching(GDGameLayer|GDGameLayer|boolean|)", (void*) GDPhysicsWorld_touching4_2);
    java_register_method("GDPhysicsWorld", "touching@4_2", (void*) GDPhysicsWorld_touching4_2);
    java_register_method("GDPhysicsWorld", "step", (void*) GDPhysicsWorld_step);
    java_register_method("GDPhysicsWorld", "step(GDInstructionState|long|)", (void*) GDPhysicsWorld_step);
    java_register_method("GDPhysicsWorld", "step@3", (void*) GDPhysicsWorld_step);
    registered = true;
}

static void GDPhysicsWorld_initFields(GDPhysicsWorld* this) {
    J_S(J_SET(this->pool, J_X(GDPhysicsPool_new())));
    J_S(J_SET(this->world, J_X(World_withPool(J_X(Vec2_of(0, 9.8f)), J_F(this->pool)))));
    J_S(J_SET(this->fixed, J_X(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_createBody)) java_virtual_method(c23_receiver, "createBody", "createBody(BodyDef|)", (void*) &World_createBody))(c23_receiver, J_X(BodyDef_new())); }))));
    J_S(J_SET(this->bodies, J_X(IdentityHashMap_new())));
    J_S(J_SET(this->contactQueries, J_X(ArrayList_new())));
    J_S(J_SET(this->joints, J_X(HashMap_new())));
    J_S(J_SET(this->cameraTargets, J_X(HashMap_new())));
    J_S(J_SET(this->templates, J_X(HashMap_new())));
    
    J_S(J_SET(this->scale, 100.0f));
    J_S(J_SET(this->rate, 1.0));
    
    J_S(J_SET(this->drives, J_X(IdentityHashMap_new())));
    J_S(J_SET(this->inverseStep, 60.0f));
}

void GDPhysicsWorld_init(GDPhysicsWorld* this) {
    GDPhysicsWorld_register();
    GDPhysicsWorld_staticInit();
    GDPhysicsWorld_initFields(this);
}

GDPhysicsWorld* GDPhysicsWorld_new(void) {
    GDPhysicsWorld* this = JAVA_NEW(GDPhysicsWorld);
    GDPhysicsWorld_init(this);
    return this;
}


void GDPhysicsWorld_followCamera(GDPhysicsWorld* this, const char* name, GDGameLayer* layer) {
        J_S(HashMap_put(J_F(this->cameraTargets), name, layer));
}


double GDPhysicsWorld_timeScale1(GDPhysicsWorld* this) {
        return J_X(J_F(this->rate));
}


// Java overloaded method: C needs a different name
void GDPhysicsWorld_timeScale2(GDPhysicsWorld* this, double rate) {
        if (rate >= 0.0) {
            J_S(J_SET(this->rate, rate));
        }
}


void GDPhysicsWorld_gravity(GDPhysicsWorld* this, double x, double y) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_setGravity)) java_virtual_method(c23_receiver, "setGravity", "setGravity(Vec2|)", (void*) &World_setGravity))(c23_receiver, J_X(Vec2_of(((float) x), ((float) y)))); }));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(IdentityHashMap_values(J_F(this->bodies)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDPhysicsWorld_Entry*, entry, java_iterator_7 == nullptr ? J_F(((GDPhysicsWorld_Entry**) java_iterable_7)[java_index_7]) : (GDPhysicsWorld_Entry*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_setAwake)) java_virtual_method(c23_receiver, "setAwake", "setAwake(boolean|)", (void*) &Body_setAwake))(c23_receiver, true); }));
            }
        }
}


bool GDPhysicsWorld_ready(GDPhysicsWorld* this) {
        return J_X(J_X(J_F(this->frame) > 0));
}


void GDPhysicsWorld_restorePlacement(GDPhysicsWorld* this, GDGameLayer* layer) {
        if (J_X(!J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer)))) {
            return;
        }
        J_VAR(GDPhysicsWorld_Entry*, entry, J_X(IdentityHashMap_get(J_F(this->bodies), layer)));
        J_VAR(GDObject*, anyType, J_F(layer->gdObject));
        J_S(J_SET(entry->x, J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))));
        J_S(J_SET(entry->y, J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))));
        J_S(J_SET(entry->angle, J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))));
        J_S(({ auto jo1 = J_X(J_F(entry->body)); auto jo2 = J_X(J_X(GDPhysicsWorld_center(this, anyType))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Body_setTransform)) java_virtual_method(c23_receiver, "setTransform", "setTransform(Vec2|float|)", (void*) &Body_setTransform))(c23_receiver, jo2, J_X(((float) J_X(((J_F(entry->angle)) * 3.14159265358979323846 / 180.0))))); }); }));
        J_S(({ auto jo3 = J_X(J_F(entry->body)); ({ void* c23_receiver = (void*) (jo3); ((typeof(&Body_setLinearVelocity)) java_virtual_method(c23_receiver, "setLinearVelocity", "setLinearVelocity(Vec2|)", (void*) &Body_setLinearVelocity))(c23_receiver, J_X(Vec2_new())); }); }));
        J_S(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_setAngularVelocity)) java_virtual_method(c23_receiver, "setAngularVelocity", "setAngularVelocity(float|)", (void*) &Body_setAngularVelocity))(c23_receiver, 0); }));
        J_S(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_setAwake)) java_virtual_method(c23_receiver, "setAwake", "setAwake(boolean|)", (void*) &Body_setAwake))(c23_receiver, true); }));
}


void GDPhysicsWorld_begin(GDPhysicsWorld* this, double scale, double gravityX, double gravityY) {
        J_S(HashMap_clear(J_F(this->cameraTargets)));
        if (J_X(J_F(this->frame) == 0)) {
            J_S(J_SET(this->scale, (scale > 0.0 ? ((float) scale) : 100)));
            J_S(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_setGravity)) java_virtual_method(c23_receiver, "setGravity", "setGravity(Vec2|)", (void*) &World_setGravity))(c23_receiver, J_X(Vec2_of(((float) gravityX), ((float) gravityY)))); }));
            J_S(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_setAutoClearForces)) java_virtual_method(c23_receiver, "setAutoClearForces", "setAutoClearForces(boolean|)", (void*) &World_setAutoClearForces))(c23_receiver, false); }));
        }
        this->frame++;
}


// throws Exception
void GDPhysicsWorld_bind(GDPhysicsWorld* this, BasicArrayList* layers, const char* name, const char* bodyType, const char* shape, double width, double height, double offsetX, double offsetY, double density, double friction, double restitution, double gravityScale, double linearDamping, double angularDamping, bool fixedRotation, bool bullet, bool canSleep, int32_t category, int32_t mask, bool draggable, const char* button, double force, double frequency, double damping) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->templates), name)))) {
            J_VAR(GDPhysicsWorld_Config*, config, J_X(GDPhysicsWorld_Config_new()));
            J_S(J_SET(J_F(config->body)->type, J_X((J_X(java_string_equals("Static", bodyType)) ? J_LS(BodyType_staticInit(), BodyType_STATIC) : J_X((J_X(java_string_equals("Kinematic", bodyType)) ? J_LS(BodyType_staticInit(), BodyType_KINEMATIC) : J_LS(BodyType_staticInit(), BodyType_DYNAMIC)))))));
            J_S(J_SET(J_F(config->body)->bullet, bullet));
            J_S(J_SET(J_F(config->body)->fixedRotation, fixedRotation));
            J_S(J_SET(J_F(config->body)->allowSleep, canSleep));
            J_S(J_SET(J_F(config->body)->gravityScale, ((float) gravityScale)));
            J_S(J_SET(J_F(config->body)->linearDamping, ((float) linearDamping)));
            J_S(J_SET(J_F(config->body)->angularDamping, ((float) angularDamping)));
            J_S(J_SET(J_L(J_F(config->fixture)->filter)->categoryBits, category));
            J_S(J_SET(J_L(J_F(config->fixture)->filter)->maskBits, mask));
            J_S(J_SET(J_F(config->fixture)->density, J_X(((float) J_X(JAVA_MAX(0, density))))));
            J_S(J_SET(J_F(config->fixture)->friction, J_X(((float) J_X(JAVA_MAX(0, friction))))));
            J_S(J_SET(J_F(config->fixture)->restitution, J_X(((float) J_X(JAVA_MAX(0, restitution))))));
            J_S(J_SET(config->circle, J_X(java_string_equals("Circle", shape))));
            J_S(J_SET(config->width, width));
            J_S(J_SET(config->height, height));
            J_S(J_SET(config->offsetX, offsetX));
            J_S(J_SET(config->offsetY, offsetY));
            J_S(J_SET(config->draggable, draggable));
            J_S(J_SET(config->button, button));
            J_S(J_SET(config->force, force));
            J_S(J_SET(config->frequency, frequency));
            J_S(J_SET(config->damping, damping));
            J_S(HashMap_put(J_F(this->templates), name, config));
        }
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                continue;
            }
            J_VAR(GDPhysicsWorld_Entry*, entry, J_X(GDPhysicsWorld_attach(this, layer, name)));
            J_VAR(GDObject*, anyType, J_F(layer->gdObject));
            J_S(J_SET(entry->seen, J_F(this->frame)));
            if (J_X(J_X(J_X(J_F(entry->x) != J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))) || J_X(J_F(entry->y) != J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })))) || J_X(J_F(entry->angle) != J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))))) {
                J_S(({ auto jo1 = J_X(J_F(entry->body)); auto jo2 = J_X(J_X(GDPhysicsWorld_center(this, anyType))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Body_setTransform)) java_virtual_method(c23_receiver, "setTransform", "setTransform(Vec2|float|)", (void*) &Body_setTransform))(c23_receiver, jo2, J_X(((float) J_X(((J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) * 3.14159265358979323846 / 180.0))))); }); }));
                J_S(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_setAwake)) java_virtual_method(c23_receiver, "setAwake", "setAwake(boolean|)", (void*) &Body_setAwake))(c23_receiver, true); }));
            }
        }
}


void GDPhysicsWorld_configureActivation(GDPhysicsWorld* this, const char* anyType, const char* behavior) {
        J_S(J_SET((J_X(((GDPhysicsWorld_Config*) J_X(HashMap_get(J_F(this->templates), anyType)))))->activationName, behavior));
}


void GDPhysicsWorld_anchor(GDPhysicsWorld* this, const char* anyType, const char* point, double x, double y) {
        if (J_X(J_F(this->frame) == 1)) {
            J_S(({ auto jo1 = J_X(J_L((J_X(((GDPhysicsWorld_Config*) J_X(HashMap_get(J_F(this->templates), anyType)))))->anchors)); HashMap_put(jo1, point, J_X(Vec2_of(((float) x), ((float) y)))); }));
        }
}


bool GDPhysicsWorld_hasAnchor(GDPhysicsWorld* this, GDGameLayer* layer, const char* name) {
        return J_X(J_X(J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer)) && (J_X(J_X(J_X(HashMap_containsKey(J_L(J_L((J_X(((GDPhysicsWorld_Entry*) J_X(IdentityHashMap_get(J_F(this->bodies), layer)))))->config)->anchors), name)) || J_X(java_string_equalsIgnoreCase("Centre", name))) || J_X(java_string_equalsIgnoreCase("Center", name))))));
}


double GDPhysicsWorld_anchorValue(GDPhysicsWorld* this, GDGameLayer* layer, const char* name, bool horizontal) {
        J_VAR(GDPhysicsWorld_Entry*, entry, J_X(IdentityHashMap_get(J_F(this->bodies), layer)));
        J_VAR(GDObject*, anyType, J_F(layer->gdObject));
        if (J_X(!J_X(HashMap_containsKey(J_L(J_F(entry->config)->anchors), name)))) {
            return J_X(((double) (J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })))))));
        }
        J_VAR(Vec2*, point, J_X(HashMap_get(J_L(J_F(entry->config)->anchors), name)));
        J_VAR(Vec2*, local, J_X(GDPhysicsWorld_point(this, J_X(J_X(J_F(point->x) * J_X(JAVA_ABS(J_F(anyType->scaleX)))) - J_X(((double) J_F(anyType->width)) * 0.5)), J_X(J_X(J_F(point->y) * J_X(JAVA_ABS(J_F(anyType->scaleY)))) - J_X(((double) J_F(anyType->height)) * 0.5)))));
        J_VAR(Vec2*, worldPoint, J_X(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_getWorldPoint)) java_virtual_method(c23_receiver, "getWorldPoint", "getWorldPoint(Vec2|)", (void*) &Body_getWorldPoint))(c23_receiver, local); })));
        return J_X(((double) (J_X(J_F(this->scale) * (J_X((horizontal ? J_F(worldPoint->x) : J_F(worldPoint->y))))))));
}


static Vec2* GDPhysicsWorld_point(GDPhysicsWorld* this, double x, double y) {
        return J_X(J_X(Vec2_of(J_X(((float) (J_X(x / ((double) J_F(this->scale)))))), J_X(((float) (J_X(y / ((double) J_F(this->scale)))))))));
}


static Vec2* GDPhysicsWorld_center(GDPhysicsWorld* this, GDObject* anyType) {
        return J_X(J_X(GDPhysicsWorld_point(this, J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))) + J_X(((double) J_F(anyType->width)) * 0.5)), J_X(((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))) + J_X(((double) J_F(anyType->height)) * 0.5)))));
}


static GDPhysicsWorld_Entry* GDPhysicsWorld_attach(GDPhysicsWorld* this, GDGameLayer* layer, const char* name) {
        if (J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer))) {
            return J_X(J_X(IdentityHashMap_get(J_F(this->bodies), layer)));
        }
        J_VAR(GDPhysicsWorld_Config*, config, J_X(HashMap_get(J_F(this->templates), name)));
        if (config == nullptr) {
            java_throw(J_X(java_exception_new("IllegalStateException", J_X(java_concat("Missing Physics2 definition ", name)))));
        }
        J_VAR(GDObject*, anyType, J_F(layer->gdObject));
        J_S(({ auto jo1 = J_X(J_L(J_F(config->body)->position)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, J_X(GDPhysicsWorld_center(this, anyType))); }); }));
        J_S(J_SET(J_F(config->body)->angle, J_X(((float) J_X(((J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) * 3.14159265358979323846 / 180.0))))));
        J_VAR(Body*, body, J_X(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_createBody)) java_virtual_method(c23_receiver, "createBody", "createBody(BodyDef|)", (void*) &World_createBody))(c23_receiver, J_F(config->body)); })));
        if (J_F(config->circle)) {
            J_VAR(CircleShape*, circle, J_X(CircleShape_new()));
            J_S(({ auto jo4 = J_X(J_F(circle->m_p)); ({ void* c23_receiver = (void*) (jo4); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, J_X(GDPhysicsWorld_point(this, J_F(config->offsetX), J_F(config->offsetY)))); }); }));
            double radius = J_X(J_X((J_X(J_F(config->width) > 0) ? J_F(config->width) : J_X(((double) (J_X(J_F(anyType->width) + J_F(anyType->height)))) * 0.25))));
            J_S(J_SET(circle->base.m_radius, J_X(((float) (J_X(J_X(JAVA_MAX(0.1, radius)) / J_F(this->scale)))))));
            J_S(J_SET(J_F(config->fixture)->shape, circle));
        } else {
            J_VAR(PolygonShape*, rectangle, J_X(PolygonShape_new()));
            double w = J_X(J_X((J_X(J_F(config->width) > 0) ? J_F(config->width) : J_F(anyType->width))));
            double h = J_X(J_X((J_X(J_F(config->height) > 0) ? J_F(config->height) : J_F(anyType->height))));
            J_S(({ auto jo2 = J_X(J_X(((float) (J_X(J_X(J_X(JAVA_MAX(0.1, w)) * 0.5) / J_F(this->scale)))))); auto jo3 = J_X(J_X(((float) (J_X(J_X(J_X(JAVA_MAX(0.1, h)) * 0.5) / J_F(this->scale)))))); ({ void* c23_receiver = (void*) (rectangle); ((typeof(&PolygonShape_setAsOrientedBox)) java_virtual_method(c23_receiver, "setAsOrientedBox", "setAsOrientedBox(float|float|Vec2|float|)", (void*) &PolygonShape_setAsOrientedBox))(c23_receiver, jo2, jo3, J_X(GDPhysicsWorld_point(this, J_F(config->offsetX), J_F(config->offsetY))), 0); }); }));
            J_S(J_SET(J_F(config->fixture)->shape, rectangle));
        }
        J_S(({ void* c23_receiver = (void*) (body); ((typeof(&Body_createFixture)) java_virtual_method(c23_receiver, "createFixture", "createFixture(FixtureDef|)", (void*) &Body_createFixture))(c23_receiver, J_F(config->fixture)); }));
        J_VAR(GDPhysicsWorld_Entry*, entry, J_X(GDPhysicsWorld_Entry_new(body, config, anyType)));
        J_S(J_SET(entry->seen, J_F(this->frame)));
        J_S(IdentityHashMap_put(J_F(this->bodies), layer, entry));
        return J_X(entry);
}


// throws Exception
int32_t GDPhysicsWorld_connect(GDPhysicsWorld* this, const char* type, GDGameLayer* first, GDGameLayer* second, GDInstruction* data) {
        if (first == second) {
            return 0;
        }
        J_VAR(Body*, a, J_X(GDPhysicsWorld_body(this, first)));
        J_VAR(Body*, b, J_X(GDPhysicsWorld_body(this, second)));
        if (J_X(java_string_equals(type, "Physics2::AddMotorJoint"))) {
            J_VAR(FrictionJointDef*, link, J_X(FrictionJointDef_new()));
            J_S(J_SET(link->base.bodyA, a));
            J_S(J_SET(link->base.bodyB, b));
            J_S(J_SET(link->base.collideConnected, J_X(GDPhysicsJoints_enabled(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 9); }))))));
            J_VAR(GDPhysicsWorld_Drive*, drive, J_X(GDPhysicsWorld_Drive_new(data, J_F(this->scale))));
            J_VAR(Joint*, handle, J_X(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_createJoint)) java_virtual_method(c23_receiver, "createJoint", "createJoint(JointDef|)", (void*) &World_createJoint))(c23_receiver, link); })));
            J_S(IdentityHashMap_put(J_F(this->drives), handle, drive));
            return J_X(J_X(GDPhysicsWorld_add(this, handle)));
        }
        return J_X(J_X(GDPhysicsWorld_add(this, J_X(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_createJoint)) java_virtual_method(c23_receiver, "createJoint", "createJoint(JointDef|)", (void*) &World_createJoint))(c23_receiver, J_X(GDPhysicsJoints_create(type, a, b, data, J_F(this->scale)))); })))));
}


// throws Exception
int32_t GDPhysicsWorld_gear(GDPhysicsWorld* this, GDInstruction* data) {
        J_VAR(Joint*, first, J_X(HashMap_get(J_F(this->joints), JAVA_BOX(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); }))))))));
        J_VAR(Joint*, second, J_X(HashMap_get(J_F(this->joints), JAVA_BOX(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 3); }))))))));
        if (J_X(J_X(first == second || J_X(!(J_X(J_X(java_instanceof(first, "RevoluteJoint")) || J_X(java_instanceof(first, "PrismaticJoint")))))) || J_X(!(J_X(J_X(java_instanceof(second, "RevoluteJoint")) || J_X(java_instanceof(second, "PrismaticJoint"))))))) {
            return 0;
        }
        J_VAR(GearJointDef*, gear, J_X(GearJointDef_new()));
        J_S(J_SET(gear->joint1, first));
        J_S(J_SET(gear->joint2, second));
        J_S(J_SET(gear->base.bodyA, J_X(({ void* c23_receiver = (void*) (first); ((typeof(&Joint_getBodyB)) java_virtual_method(c23_receiver, "getBodyB", "getBodyB()", (void*) &Joint_getBodyB))(c23_receiver); }))));
        J_S(J_SET(gear->base.bodyB, J_X(({ void* c23_receiver = (void*) (second); ((typeof(&Joint_getBodyB)) java_virtual_method(c23_receiver, "getBodyB", "getBodyB()", (void*) &Joint_getBodyB))(c23_receiver); }))));
        J_S(J_SET(gear->ratio, J_X((J_X(J_X(((int32_t) strlen(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 4); }))))) == 0) ? 1 : J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 4); }))))))));
        J_S(J_SET(gear->base.collideConnected, J_X(GDPhysicsJoints_enabled(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 5); }))))));
        return J_X(J_X(GDPhysicsWorld_add(this, J_X(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_createJoint)) java_virtual_method(c23_receiver, "createJoint", "createJoint(JointDef|)", (void*) &World_createJoint))(c23_receiver, gear); })))));
}


bool GDPhysicsWorld_sleeping(GDPhysicsWorld* this, GDGameLayer* layer) {
        return J_X(J_X(J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer)) && J_X(!J_X(({ void* c23_receiver = (void*) (J_X(GDPhysicsWorld_body(this, layer))); ((typeof(&Body_isAwake)) java_virtual_method(c23_receiver, "isAwake", "isAwake()", (void*) &Body_isAwake))(c23_receiver); })))));
}


bool GDPhysicsWorld_firstJointBody(GDPhysicsWorld* this, GDGameLayer* layer, int32_t id) {
        return J_X(J_X(J_X(J_X(HashMap_containsKey(J_F(this->joints), JAVA_BOX(id))) && J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer))) && J_X(({ auto jo1 = J_X(J_X(JAVA_CALL(J_X(HashMap_get(J_F(this->joints), JAVA_BOX(id))), getBodyA))); (bool) (jo1 == J_X(GDPhysicsWorld_body(this, layer))); }))));
}


// throws Exception
void GDPhysicsWorld_changeGravityY(GDPhysicsWorld* this, GDInstruction* data) {
        J_S(({ auto jo1 = J_X(J_L(J_X(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_getGravity)) java_virtual_method(c23_receiver, "getGravity", "getGravity()", (void*) &World_getGravity))(c23_receiver); }))->x)); ((typeof(&GDPhysicsWorld_gravity)) java_virtual_method(this, "gravity", "gravity(double|double|)", (void*) &GDPhysicsWorld_gravity))(this, jo1, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_speedValue)) java_virtual_method(c23_receiver, "speedValue", "speedValue(double|int|)", (void*) &GDInstruction_speedValue))(c23_receiver, J_L(J_X(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_getGravity)) java_virtual_method(c23_receiver, "getGravity", "getGravity()", (void*) &World_getGravity))(c23_receiver); }))->y), 2); }))); }));
}


double GDPhysicsWorld_jointValue(GDPhysicsWorld* this, const char* property, int32_t id) {
        J_VAR(Joint*, joint, J_X(HashMap_get(J_F(this->joints), JAVA_BOX(id))));
        if (J_X(IdentityHashMap_containsKey(J_F(this->drives), joint))) {
            J_VAR(GDPhysicsWorld_Drive*, drive, J_X(IdentityHashMap_get(J_F(this->drives), joint)));
            if (J_X(java_string_equals("MotorJointOffsetX", property))) {
                return J_X(J_X(J_L(J_F(drive->offset)->x) * J_F(this->scale)));
            }
            if (J_X(java_string_equals("MotorJointOffsetY", property))) {
                return J_X(J_X(J_L(J_F(drive->offset)->y) * J_F(this->scale)));
            }
            if (J_X(java_string_equals("MotorJointAngularOffset", property))) {
                return J_X(J_X(((J_F(drive->angle)) * 180.0 / 3.14159265358979323846)));
            }
            if (J_X(java_string_equals("MotorJointMaxForce", property))) {
                return J_X(J_F(drive->force));
            }
            if (J_X(java_string_equals("MotorJointMaxTorque", property))) {
                return J_X(J_F(drive->torque));
            }
            if (J_X(java_string_equals("MotorJointCorrectionFactor", property))) {
                return J_X(J_F(drive->correction));
            }
            return 0.0;
        }
        return J_X(J_X(GDPhysicsJointSettings_read(J_F(this->joints), joint, property, J_F(this->scale), J_F(this->inverseStep))));
}


// throws Exception
void GDPhysicsWorld_adjustJoint(GDPhysicsWorld* this, const char* type, GDInstruction* data) {
        int32_t id = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); })))));
        if (J_X(!J_X(HashMap_containsKey(J_F(this->joints), JAVA_BOX(id))))) {
            return;
        }
        J_VAR(Joint*, joint, J_X(HashMap_get(J_F(this->joints), JAVA_BOX(id))));
        J_VAR(const char*, property, J_X(java_substring_from(type, J_X(((int32_t) strlen("Physics2::"))))));
        J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (joint); ((typeof(&Joint_getBodyA)) java_virtual_method(c23_receiver, "getBodyA", "getBodyA()", (void*) &Joint_getBodyA))(c23_receiver); }))); ((typeof(&Body_setAwake)) java_virtual_method(c23_receiver, "setAwake", "setAwake(boolean|)", (void*) &Body_setAwake))(c23_receiver, true); }));
        J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (joint); ((typeof(&Joint_getBodyB)) java_virtual_method(c23_receiver, "getBodyB", "getBodyB()", (void*) &Joint_getBodyB))(c23_receiver); }))); ((typeof(&Body_setAwake)) java_virtual_method(c23_receiver, "setAwake", "setAwake(boolean|)", (void*) &Body_setAwake))(c23_receiver, true); }));
        if (J_X(java_string_startsWith(property, "Enable"))) {
            bool enabled = J_X(J_X(GDPhysicsJoints_enabled(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 3); })))));
            if (J_X(java_instanceof(joint, "RevoluteJoint"))) {
                if (J_X(java_string_equals(property, "EnableRevoluteJointLimits"))) {
                    J_S(({ void* c23_receiver = (void*) ((((RevoluteJoint*) joint))); ((typeof(&RevoluteJoint_enableLimit)) java_virtual_method(c23_receiver, "enableLimit", "enableLimit(boolean|)", (void*) &RevoluteJoint_enableLimit))(c23_receiver, enabled); }));
                } else if (J_X(java_string_equals(property, "EnableRevoluteJointMotor"))) {
                    J_S(({ void* c23_receiver = (void*) ((((RevoluteJoint*) joint))); ((typeof(&RevoluteJoint_enableMotor)) java_virtual_method(c23_receiver, "enableMotor", "enableMotor(boolean|)", (void*) &RevoluteJoint_enableMotor))(c23_receiver, enabled); }));
                }
            } else if (J_X(java_instanceof(joint, "PrismaticJoint"))) {
                if (J_X(java_string_equals(property, "EnablePrismaticJointLimits"))) {
                    J_S(({ void* c23_receiver = (void*) ((((PrismaticJoint*) joint))); ((typeof(&PrismaticJoint_enableLimit)) java_virtual_method(c23_receiver, "enableLimit", "enableLimit(boolean|)", (void*) &PrismaticJoint_enableLimit))(c23_receiver, enabled); }));
                } else if (J_X(java_string_equals(property, "EnablePrismaticJointMotor"))) {
                    J_S(({ void* c23_receiver = (void*) ((((PrismaticJoint*) joint))); ((typeof(&PrismaticJoint_enableMotor)) java_virtual_method(c23_receiver, "enableMotor", "enableMotor(boolean|)", (void*) &PrismaticJoint_enableMotor))(c23_receiver, enabled); }));
                }
            } else if (J_X(J_X(java_instanceof(joint, "WheelJoint")) && J_X(java_string_equals(property, "EnableWheelJointMotor")))) {
                J_S(({ void* c23_receiver = (void*) ((((WheelJoint*) joint))); ((typeof(&WheelJoint_enableMotor)) java_virtual_method(c23_receiver, "enableMotor", "enableMotor(boolean|)", (void*) &WheelJoint_enableMotor))(c23_receiver, enabled); }));
            }
        } else if (J_X(J_X(java_string_equals(property, "RevoluteJointLimits")) && J_X(java_instanceof(joint, "RevoluteJoint")))) {
            float lower = J_X(J_X(((float) J_X(((J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 3); }))) * 3.14159265358979323846 / 180.0)))));
            float upper = J_X(J_X(((float) J_X(((J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 4); }))) * 3.14159265358979323846 / 180.0)))));
            if (lower <= upper) {
                J_S(({ void* c23_receiver = (void*) ((((RevoluteJoint*) joint))); ((typeof(&RevoluteJoint_setLimits)) java_virtual_method(c23_receiver, "setLimits", "setLimits(float|float|)", (void*) &RevoluteJoint_setLimits))(c23_receiver, lower, upper); }));
            }
        } else if (J_X(J_X(java_string_equals(property, "PrismaticJointLimits")) && J_X(java_instanceof(joint, "PrismaticJoint")))) {
            float lower = J_X(J_X(({ auto jo6 = J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 3); }))))); jo6 / J_F(this->scale); })));
            float upper = J_X(J_X(({ auto jo7 = J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 4); }))))); jo7 / J_F(this->scale); })));
            if (lower <= upper) {
                J_S(({ void* c23_receiver = (void*) ((((PrismaticJoint*) joint))); ((typeof(&PrismaticJoint_setLimits)) java_virtual_method(c23_receiver, "setLimits", "setLimits(float|float|)", (void*) &PrismaticJoint_setLimits))(c23_receiver, lower, upper); }));
            }
        } else if (J_X(IdentityHashMap_containsKey(J_F(this->drives), joint))) {
            J_VAR(GDPhysicsWorld_Drive*, drive, J_X(IdentityHashMap_get(J_F(this->drives), joint)));
            if (J_X(java_string_equals(property, "MotorJointOffset"))) {
                J_S(({ auto jo2 = J_X(J_F(drive->offset)); auto jo3 = J_X(J_X(({ auto jo4 = J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 3); }))))); jo4 / J_F(this->scale); }))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&Vec2_setXY)) java_virtual_method(c23_receiver, "setXY", "setXY(float|float|)", (void*) &Vec2_setXY))(c23_receiver, jo3, J_X(({ auto jo5 = J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 4); }))))); jo5 / J_F(this->scale); }))); }); }));
            } else {
                float value = J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_speedValue)) java_virtual_method(c23_receiver, "speedValue", "speedValue(double|int|)", (void*) &GDInstruction_speedValue))(c23_receiver, J_X(((typeof(&GDPhysicsWorld_jointValue)) java_virtual_method(this, "jointValue", "jointValue(String|int|)", (void*) &GDPhysicsWorld_jointValue))(this, property, id)), 3); })))));
                if (J_X(J_X(java_string_equals(property, "MotorJointMaxForce")) && value >= 0.0f)) {
                    J_S(J_SET(drive->force, value));
                } else if (J_X(J_X(java_string_equals(property, "MotorJointMaxTorque")) && value >= 0.0f)) {
                    J_S(J_SET(drive->torque, value));
                } else if (J_X(J_X(J_X(java_string_equals(property, "MotorJointCorrectionFactor")) && value >= 0.0f) && value <= 1.0f)) {
                    J_S(J_SET(drive->correction, value));
                } else if (J_X(java_string_equals(property, "MotorJointAngularOffset"))) {
                    J_S(J_SET(drive->angle, J_X(((float) J_X(((value) * 3.14159265358979323846 / 180.0))))));
                }
            }
        } else {
            J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_speedValue)) java_virtual_method(c23_receiver, "speedValue", "speedValue(double|int|)", (void*) &GDInstruction_speedValue))(c23_receiver, J_X(((typeof(&GDPhysicsWorld_jointValue)) java_virtual_method(this, "jointValue", "jointValue(String|int|)", (void*) &GDPhysicsWorld_jointValue))(this, property, id)), 3); }))); GDPhysicsJointSettings_update(joint, property, jo1, J_F(this->scale)); }));
        }
}


static int32_t GDPhysicsWorld_add(GDPhysicsWorld* this, Joint* joint) {
        int32_t id = ++this->sequence;
        J_S(HashMap_put(J_F(this->joints), id, joint));
        J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (joint); ((typeof(&Joint_getBodyB)) java_virtual_method(c23_receiver, "getBodyB", "getBodyB()", (void*) &Joint_getBodyB))(c23_receiver); }))); ((typeof(&Body_setAwake)) java_virtual_method(c23_receiver, "setAwake", "setAwake(boolean|)", (void*) &Body_setAwake))(c23_receiver, true); }));
        return id;
}


int32_t GDPhysicsWorld_mouse(GDPhysicsWorld* this, GDGameLayer* layer, double x, double y, double force, double frequency, double damping) {
        J_VAR(MouseJointDef*, joint, J_X(MouseJointDef_new()));
        J_S(J_SET(joint->base.bodyA, J_F(this->fixed)));
        J_S(J_SET(joint->base.bodyB, J_L(J_X(GDPhysicsWorld_attach(this, layer, J_L(J_F(layer->gdObject)->name)))->body)));
        J_S(({ auto jo1 = J_X(J_F(joint->target)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, J_X(GDPhysicsWorld_point(this, x, y))); }); }));
        J_S(J_SET(joint->maxForce, J_X(((float) J_X(JAVA_MAX(0, force))))));
        J_S(J_SET(joint->frequencyHz, (frequency > 0.0 ? ((float) frequency) : 1)));
        J_S(J_SET(joint->dampingRatio, J_X(((float) J_X(JAVA_MAX(0, damping))))));
        return J_X(J_X(GDPhysicsWorld_add(this, J_X(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_createJoint)) java_virtual_method(c23_receiver, "createJoint", "createJoint(JointDef|)", (void*) &World_createJoint))(c23_receiver, joint); })))));
}


void GDPhysicsWorld_target(GDPhysicsWorld* this, int32_t id, double x, double y) {
        if (J_X(java_instanceof(J_X(HashMap_get(J_F(this->joints), JAVA_BOX(id))), "MouseJoint"))) {
            J_S(({ auto jo1 = J_X((J_X(((MouseJoint*) J_X(HashMap_get(J_F(this->joints), JAVA_BOX(id))))))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&MouseJoint_setTarget)) java_virtual_method(c23_receiver, "setTarget", "setTarget(Vec2|)", (void*) &MouseJoint_setTarget))(c23_receiver, J_X(GDPhysicsWorld_point(this, x, y))); }); }));
        }
}


void GDPhysicsWorld_remove(GDPhysicsWorld* this, int32_t id) {
        if (J_X(HashMap_containsKey(J_F(this->joints), JAVA_BOX(id)))) {
            J_VAR(Joint*, joint, J_X(HashMap_remove(J_F(this->joints), JAVA_BOX(id))));
            J_S(IdentityHashMap_remove(J_F(this->drives), joint));
            J_S(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_destroyJoint)) java_virtual_method(c23_receiver, "destroyJoint", "destroyJoint(Joint|)", (void*) &World_destroyJoint))(c23_receiver, joint); }));
        }
}


int32_t GDPhysicsWorld_pivot(GDPhysicsWorld* this, GDGameLayer* layer, double x, double y, bool limit, double reference, double lower, double upper, bool motor, double speed, double torque) {
        J_VAR(RevoluteJointDef*, joint, J_X(RevoluteJointDef_new()));
        J_S(({ auto jo1 = J_X(J_L(J_X(GDPhysicsWorld_attach(this, layer, J_L(J_F(layer->gdObject)->name)))->body)); ({ void* c23_receiver = (void*) (joint); ((typeof(&RevoluteJointDef_initialize)) java_virtual_method(c23_receiver, "initialize", "initialize(Body|Body|Vec2|)", (void*) &RevoluteJointDef_initialize))(c23_receiver, J_F(this->fixed), jo1, J_X(GDPhysicsWorld_point(this, x, y))); }); }));
        J_S(J_SET(joint->referenceAngle, J_X(((float) J_X(((reference) * 3.14159265358979323846 / 180.0))))));
        J_S(J_SET(joint->enableLimit, limit));
        J_S(J_SET(joint->lowerAngle, J_X(((float) J_X(((lower) * 3.14159265358979323846 / 180.0))))));
        J_S(J_SET(joint->upperAngle, J_X(((float) J_X(((upper) * 3.14159265358979323846 / 180.0))))));
        J_S(J_SET(joint->enableMotor, motor));
        J_S(J_SET(joint->motorSpeed, J_X(((float) J_X(((speed) * 3.14159265358979323846 / 180.0))))));
        J_S(J_SET(joint->maxMotorTorque, ((float) torque)));
        return J_X(J_X(GDPhysicsWorld_add(this, J_X(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_createJoint)) java_virtual_method(c23_receiver, "createJoint", "createJoint(JointDef|)", (void*) &World_createJoint))(c23_receiver, joint); })))));
}


double GDPhysicsWorld_reactionForce(GDPhysicsWorld* this, int32_t id) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->joints), JAVA_BOX(id))))) {
            return 0.0;
        }
        J_VAR(Vec2*, force, J_X(Vec2_new()));
        J_S(JAVA_ORDERED_CALL({ auto jo1 = J_X(J_X(HashMap_get(J_F(this->joints), JAVA_BOX(id)))); JAVA_CALL(jo1, getReactionForce, 60, force); }));
        return J_X(((double) J_X(({ void* c23_receiver = (void*) (force); ((typeof(&Vec2_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &Vec2_length))(c23_receiver); }))));
}


static Body* GDPhysicsWorld_body(GDPhysicsWorld* this, GDGameLayer* layer) {
        return J_X(J_L(J_X(GDPhysicsWorld_attach(this, layer, J_L(J_F(layer->gdObject)->name)))->body));
}


bool GDPhysicsWorld_stationary(GDPhysicsWorld* this, GDGameLayer* layer) {
        return J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_X(GDPhysicsWorld_body(this, layer))); ((typeof(&Body_getType)) java_virtual_method(c23_receiver, "getType", "getType()", (void*) &Body_getType))(c23_receiver); })) == J_LS(BodyType_staticInit(), BodyType_STATIC)));
}


void GDPhysicsWorld_stationaryMode(GDPhysicsWorld* this, GDGameLayer* layer) {
        J_S(({ void* c23_receiver = (void*) (J_X(GDPhysicsWorld_body(this, layer))); ((typeof(&Body_setType)) java_virtual_method(c23_receiver, "setType", "setType(BodyType|)", (void*) &Body_setType))(c23_receiver, J_LS(BodyType_staticInit(), BodyType_STATIC)); }));
}


void GDPhysicsWorld_fixedRotation(GDPhysicsWorld* this, GDGameLayer* layer, bool fixed) {
        J_VAR(Body*, body, J_X(GDPhysicsWorld_body(this, layer)));
        if (J_X(J_X(({ void* c23_receiver = (void*) (body); ((typeof(&Body_isFixedRotation)) java_virtual_method(c23_receiver, "isFixedRotation", "isFixedRotation()", (void*) &Body_isFixedRotation))(c23_receiver); })) != fixed)) {
            if (fixed) {
                J_S(({ void* c23_receiver = (void*) (body); ((typeof(&Body_setAngularVelocity)) java_virtual_method(c23_receiver, "setAngularVelocity", "setAngularVelocity(float|)", (void*) &Body_setAngularVelocity))(c23_receiver, 0); }));
            }
            J_S(({ void* c23_receiver = (void*) (body); ((typeof(&Body_setFixedRotation)) java_virtual_method(c23_receiver, "setFixedRotation", "setFixedRotation(boolean|)", (void*) &Body_setFixedRotation))(c23_receiver, fixed); }));
            J_S(({ void* c23_receiver = (void*) (body); ((typeof(&Body_setAwake)) java_virtual_method(c23_receiver, "setAwake", "setAwake(boolean|)", (void*) &Body_setAwake))(c23_receiver, true); }));
        }
}


void GDPhysicsWorld_resizeCircle(GDPhysicsWorld* this, GDGameLayer* layer, int32_t diameter) {
        J_VAR(GDPhysicsWorld_Entry*, entry, J_X(IdentityHashMap_get(J_F(this->bodies), layer)));
        if (J_X(entry == nullptr || J_X(!J_L(J_F(entry->config)->circle)))) {
            return;
        }
        J_VAR(CircleShape*, circle, J_X(CircleShape_new()));
        J_S(({ auto jo1 = J_X(J_F(circle->m_p)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, J_X(GDPhysicsWorld_point(this, J_L(J_F(entry->config)->offsetX), J_L(J_F(entry->config)->offsetY)))); }); }));
        J_S(J_SET(circle->base.m_radius, J_X(((float) (J_X(J_X(JAVA_MAX(0.1, ((double) diameter) * 0.5)) / J_F(this->scale)))))));
        J_S(J_SET(J_L(J_F(entry->config)->fixture)->shape, circle));
        J_S(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_destroyFixture)) java_virtual_method(c23_receiver, "destroyFixture", "destroyFixture(Fixture|)", (void*) &Body_destroyFixture))(c23_receiver, J_X(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_getFixtureList)) java_virtual_method(c23_receiver, "getFixtureList", "getFixtureList()", (void*) &Body_getFixtureList))(c23_receiver); }))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_createFixture)) java_virtual_method(c23_receiver, "createFixture", "createFixture(FixtureDef|)", (void*) &Body_createFixture))(c23_receiver, J_L(J_F(entry->config)->fixture)); }));
        J_S(({ auto jo2 = J_X(J_F(entry->body)); auto jo3 = J_X(J_X(GDPhysicsWorld_center(this, J_F(layer->gdObject)))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&Body_setTransform)) java_virtual_method(c23_receiver, "setTransform", "setTransform(Vec2|float|)", (void*) &Body_setTransform))(c23_receiver, jo3, J_X(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_getAngle)) java_virtual_method(c23_receiver, "getAngle", "getAngle()", (void*) &Body_getAngle))(c23_receiver); }))); }); }));
}


double GDPhysicsWorld_velocity3(GDPhysicsWorld* this, GDGameLayer* layer, bool velocityX) {
        J_VAR(Vec2*, v, J_X(({ void* c23_receiver = (void*) (J_X(GDPhysicsWorld_body(this, layer))); ((typeof(&Body_getLinearVelocity)) java_virtual_method(c23_receiver, "getLinearVelocity", "getLinearVelocity()", (void*) &Body_getLinearVelocity))(c23_receiver); })));
        return J_X(((double) (J_X((J_X((velocityX ? J_F(v->x) : J_F(v->y)))) * J_F(this->scale)))));
}


// Java overloaded method: C needs a different name
void GDPhysicsWorld_velocity4(GDPhysicsWorld* this, GDGameLayer* layer, double x, double y) {
        J_VAR(Body*, body, J_X(GDPhysicsWorld_body(this, layer)));
        J_S(({ void* c23_receiver = (void*) (body); ((typeof(&Body_setLinearVelocity)) java_virtual_method(c23_receiver, "setLinearVelocity", "setLinearVelocity(Vec2|)", (void*) &Body_setLinearVelocity))(c23_receiver, J_X(GDPhysicsWorld_point(this, x, y))); }));
        J_S(({ void* c23_receiver = (void*) (body); ((typeof(&Body_setAwake)) java_virtual_method(c23_receiver, "setAwake", "setAwake(boolean|)", (void*) &Body_setAwake))(c23_receiver, true); }));
}


double GDPhysicsWorld_damping2(GDPhysicsWorld* this, GDGameLayer* layer) {
        return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_X(GDPhysicsWorld_body(this, layer))); ((typeof(&Body_getLinearDamping)) java_virtual_method(c23_receiver, "getLinearDamping", "getLinearDamping()", (void*) &Body_getLinearDamping))(c23_receiver); }))));
}


// Java overloaded method: C needs a different name
void GDPhysicsWorld_damping3(GDPhysicsWorld* this, GDGameLayer* layer, double value) {
        J_S(({ void* c23_receiver = (void*) (J_X(GDPhysicsWorld_body(this, layer))); ((typeof(&Body_setLinearDamping)) java_virtual_method(c23_receiver, "setLinearDamping", "setLinearDamping(float|)", (void*) &Body_setLinearDamping))(c23_receiver, J_X(((float) J_X(JAVA_MAX(0, value))))); }));
}


void GDPhysicsWorld_torque(GDPhysicsWorld* this, GDGameLayer* layer, double value) {
        J_S(({ void* c23_receiver = (void*) (J_X(GDPhysicsWorld_body(this, layer))); ((typeof(&Body_applyTorque)) java_virtual_method(c23_receiver, "applyTorque", "applyTorque(float|)", (void*) &Body_applyTorque))(c23_receiver, ((float) value)); }));
}


bool GDPhysicsWorld_dragging(GDPhysicsWorld* this, GDGameLayer* layer) {
        return J_X(J_X(J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer)) && J_X(J_L((J_X(((GDPhysicsWorld_Entry*) J_X(IdentityHashMap_get(J_F(this->bodies), layer)))))->dragId) > 0)));
}


void GDPhysicsWorld_release(GDPhysicsWorld* this, GDGameLayer* layer) {
        if (J_X(((typeof(&GDPhysicsWorld_dragging)) java_virtual_method(this, "dragging", "dragging(GDGameLayer|)", (void*) &GDPhysicsWorld_dragging))(this, layer))) {
            J_VAR(GDPhysicsWorld_Entry*, entry, J_X(IdentityHashMap_get(J_F(this->bodies), layer)));
            J_S(((typeof(&GDPhysicsWorld_remove)) java_virtual_method(this, "remove", "remove(int|)", (void*) &GDPhysicsWorld_remove))(this, J_F(entry->dragId)));
            J_S(J_SET(entry->dragId, 0));
        }
}


void GDPhysicsWorld_dragButton(GDPhysicsWorld* this, GDGameLayer* layer, const char* name) {
        if (J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer))) {
            J_S(J_SET(J_L((J_X(((GDPhysicsWorld_Entry*) J_X(IdentityHashMap_get(J_F(this->bodies), layer)))))->config)->button, name));
        }
}


void GDPhysicsWorld_dragSetting(GDPhysicsWorld* this, GDGameLayer* layer, const char* property, double value) {
        if (J_X(!J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer)))) {
            return;
        }
        J_VAR(GDPhysicsWorld_Config*, config, J_L((J_X(((GDPhysicsWorld_Entry*) J_X(IdentityHashMap_get(J_F(this->bodies), layer)))))->config));
        if (J_X(java_string_equals("SetMaxForce", property))) {
            J_S(J_SET(config->force, value));
        }
        if (J_X(java_string_equals("SetFrequency", property))) {
            J_S(J_SET(config->frequency, value));
        }
        if (J_X(java_string_equals("SetDamping", property))) {
            J_S(J_SET(config->damping, value));
        }
}


double GDPhysicsWorld_mass(GDPhysicsWorld* this, GDGameLayer* layer) {
        if (J_X(J_X(!J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer))) && J_X(!J_X(HashMap_containsKey(J_F(this->templates), J_L(J_F(layer->gdObject)->name)))))) {
            return 0.0;
        }
        J_VAR(Body*, body, J_X(GDPhysicsWorld_body(this, layer)));
        J_S(({ void* c23_receiver = (void*) (body); ((typeof(&Body_setAwake)) java_virtual_method(c23_receiver, "setAwake", "setAwake(boolean|)", (void*) &Body_setAwake))(c23_receiver, true); }));
        return J_X(((double) J_X(({ void* c23_receiver = (void*) (body); ((typeof(&Body_getMass)) java_virtual_method(c23_receiver, "getMass", "getMass()", (void*) &Body_getMass))(c23_receiver); }))));
}


double GDPhysicsWorld_massCenter(GDPhysicsWorld* this, GDGameLayer* layer, bool horizontal) {
        if (J_X(J_X(!J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer))) && J_X(!J_X(HashMap_containsKey(J_F(this->templates), J_L(J_F(layer->gdObject)->name)))))) {
            return J_X(((double) (J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })))))));
        }
        J_VAR(Vec2*, center, J_X(({ void* c23_receiver = (void*) (J_X(GDPhysicsWorld_body(this, layer))); ((typeof(&Body_getWorldCenter)) java_virtual_method(c23_receiver, "getWorldCenter", "getWorldCenter()", (void*) &Body_getWorldCenter))(c23_receiver); })));
        return J_X(((double) (J_X((J_X((horizontal ? J_F(center->x) : J_F(center->y)))) * J_F(this->scale)))));
}


void GDPhysicsWorld_impulseToward(GDPhysicsWorld* this, GDGameLayer* layer, double magnitude, double x, double y, double px, double py) {
        J_VAR(Vec2*, position, J_X(({ void* c23_receiver = (void*) (J_X(GDPhysicsWorld_body(this, layer))); ((typeof(&Body_getPosition)) java_virtual_method(c23_receiver, "getPosition", "getPosition()", (void*) &Body_getPosition))(c23_receiver); })));
        double angle = J_X(J_X(atan2(J_X(J_X(y / ((double) J_F(this->scale))) - ((double) J_F(position->y))), J_X(J_X(x / ((double) J_F(this->scale))) - ((double) J_F(position->x))))));
        J_S(((typeof(&GDPhysicsWorld_impulseAt)) java_virtual_method(this, "impulseAt", "impulseAt(GDGameLayer|double|double|double|double|)", (void*) &GDPhysicsWorld_impulseAt))(this, layer, J_X(magnitude * J_X(cos(angle))), J_X(magnitude * J_X(sin(angle))), px, py));
}


void GDPhysicsWorld_impulseAt(GDPhysicsWorld* this, GDGameLayer* layer, double x, double y, double px, double py) {
        J_S(({ auto jo1 = J_X(J_X(GDPhysicsWorld_body(this, layer))); auto jo2 = J_X(J_X(Vec2_of(((float) x), ((float) y)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Body_applyLinearImpulse)) java_virtual_method(c23_receiver, "applyLinearImpulse", "applyLinearImpulse(Vec2|Vec2|)", (void*) &Body_applyLinearImpulse))(c23_receiver, jo2, J_X(GDPhysicsWorld_point(this, px, py))); }); }));
}


void GDPhysicsWorld_forceAt(GDPhysicsWorld* this, GDGameLayer* layer, double x, double y, double px, double py) {
        J_S(({ auto jo1 = J_X(J_X(GDPhysicsWorld_body(this, layer))); auto jo2 = J_X(J_X(Vec2_of(((float) x), ((float) y)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Body_applyForce)) java_virtual_method(c23_receiver, "applyForce", "applyForce(Vec2|Vec2|)", (void*) &Body_applyForce))(c23_receiver, jo2, J_X(GDPhysicsWorld_point(this, px, py))); }); }));
}


void GDPhysicsWorld_dynamic(GDPhysicsWorld* this, GDGameLayer* layer) {
        J_S(({ void* c23_receiver = (void*) (J_L(J_X(GDPhysicsWorld_attach(this, layer, J_L(J_F(layer->gdObject)->name)))->body)); ((typeof(&Body_setType)) java_virtual_method(c23_receiver, "setType", "setType(BodyType|)", (void*) &Body_setType))(c23_receiver, J_LS(BodyType_staticInit(), BodyType_DYNAMIC)); }));
}


void GDPhysicsWorld_force(GDPhysicsWorld* this, GDGameLayer* layer, double strength, double x, double y, double px, double py) {
        J_VAR(Body*, body, J_L(J_X(GDPhysicsWorld_attach(this, layer, J_L(J_F(layer->gdObject)->name)))->body));
        J_VAR(Vec2*, direction, J_X(({ auto jo1 = J_X(J_X(GDPhysicsWorld_point(this, x, y))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Vec2_sub)) java_virtual_method(c23_receiver, "sub", "sub(Vec2|)", (void*) &Vec2_sub))(c23_receiver, J_X(({ void* c23_receiver = (void*) (body); ((typeof(&Body_getPosition)) java_virtual_method(c23_receiver, "getPosition", "getPosition()", (void*) &Body_getPosition))(c23_receiver); }))); }); })));
        if (J_X(J_X(({ void* c23_receiver = (void*) (direction); ((typeof(&Vec2_normalize)) java_virtual_method(c23_receiver, "normalize", "normalize()", (void*) &Vec2_normalize))(c23_receiver); })) > 0.0f)) {
            J_S(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (direction); ((typeof(&Vec2_mulLocal)) java_virtual_method(c23_receiver, "mulLocal", "mulLocal(float|)", (void*) &Vec2_mulLocal))(c23_receiver, ((float) strength)); }))); ({ void* c23_receiver = (void*) (body); ((typeof(&Body_applyForce)) java_virtual_method(c23_receiver, "applyForce", "applyForce(Vec2|Vec2|)", (void*) &Body_applyForce))(c23_receiver, jo2, J_X(GDPhysicsWorld_point(this, px, py))); }); }));
        }
}


bool GDPhysicsWorld_touching4_1(GDPhysicsWorld* this, GDGameLayer* layer, ArrayList* others, bool started) {
        {
            J_VAR(void*, java_iterable_7, (void*) (others));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, other, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(GDPhysicsWorld_touching(this, layer, other, started))) {
                return true;
            }
            }
        }
        return false;
}


// Java overloaded method: C needs a different name
bool GDPhysicsWorld_touching4_2(GDPhysicsWorld* this, GDGameLayer* layer, GDGameLayer* other, bool started) {
        if (J_X(!J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer)))) {
            return false;
        }
        J_VAR(GDPhysicsWorld_Entry*, entry, J_X(IdentityHashMap_get(J_F(this->bodies), layer)));
        if (J_X(!J_F(entry->trackingContacts))) {
            J_S(J_SET(entry->trackingContacts, true));
            J_S(({ void* c23_receiver = (void*) (J_F(entry->contacts)); ((typeof(&GDPhysicsContacts_sample)) java_virtual_method(c23_receiver, "sample", "sample(Body|)", (void*) &GDPhysicsContacts_sample))(c23_receiver, J_F(entry->body)); }));
        }
        return J_X(J_X(J_X(IdentityHashMap_containsKey(J_F(this->bodies), other)) && J_X(({ auto jo1 = J_X(J_F(entry->contacts)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDPhysicsContacts_touching)) java_virtual_method(c23_receiver, "touching", "touching(Body|boolean|)", (void*) &GDPhysicsContacts_touching))(c23_receiver, J_L((J_X(((GDPhysicsWorld_Entry*) J_X(IdentityHashMap_get(J_F(this->bodies), other)))))->body), started); }); }))));
}


// throws Exception
void GDPhysicsWorld_step(GDPhysicsWorld* this, GDInstructionState* state, int64_t elapsed) {
        J_S(ArrayList_clear(J_F(this->contactQueries)));
        J_VAR(Iterator*, it, J_X(Set_iterator(J_X(IdentityHashMap_keySet(J_F(this->bodies))))));
        while (J_X(Iterator_hasNext(it))) {
            J_VAR(GDGameLayer*, layer, J_X(Iterator_next(it)));
            J_VAR(GDPhysicsWorld_Entry*, entry, J_X(IdentityHashMap_get(J_F(this->bodies), layer)));
            if (J_X(J_X(J_F(entry->seen) == J_F(this->frame)) && J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))))) {
                J_VAR(GDObject*, anyType, J_F(layer->gdObject));
                bool moved = J_X(J_X((J_X(J_X(J_F(entry->x) != J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))) || J_X(J_F(entry->y) != J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))))) && J_X(J_X(({ void* c23_receiver = (void*) (J_F(state->eventForces)); ((typeof(&GDEventForces_speed)) java_virtual_method(c23_receiver, "speed", "speed(GDGameLayer|)", (void*) &GDEventForces_speed))(c23_receiver, layer); })) > 0.0)));
                if (J_X(moved || J_X(J_F(entry->angle) != J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))))) {
                    J_VAR(Vec2*, position, J_X((moved ? J_X(GDPhysicsWorld_center(this, anyType)) : J_X(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_getPosition)) java_virtual_method(c23_receiver, "getPosition", "getPosition()", (void*) &Body_getPosition))(c23_receiver); })))));
                    J_S(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_setTransform)) java_virtual_method(c23_receiver, "setTransform", "setTransform(Vec2|float|)", (void*) &Body_setTransform))(c23_receiver, position, J_X(((float) J_X(((J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) * 3.14159265358979323846 / 180.0))))); }));
                    J_S(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_setAwake)) java_virtual_method(c23_receiver, "setAwake", "setAwake(boolean|)", (void*) &Body_setAwake))(c23_receiver, true); }));
                }
            }
            if (J_X(J_X(J_F(entry->seen) != J_F(this->frame)) || J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                J_VAR(Iterator*, joints, J_X(Collection_iterator(J_X(HashMap_values(J_F(this->joints))))));
                while (J_X(Iterator_hasNext(joints))) {
                    J_VAR(Joint*, joint, J_X(Iterator_next(joints)));
                    if (J_X(J_X(J_X(({ void* c23_receiver = (void*) (joint); ((typeof(&Joint_getBodyB)) java_virtual_method(c23_receiver, "getBodyB", "getBodyB()", (void*) &Joint_getBodyB))(c23_receiver); })) == J_F(entry->body)) || J_X(J_X(({ void* c23_receiver = (void*) (joint); ((typeof(&Joint_getBodyA)) java_virtual_method(c23_receiver, "getBodyA", "getBodyA()", (void*) &Joint_getBodyA))(c23_receiver); })) == J_F(entry->body)))) {
                        J_S(IdentityHashMap_remove(J_F(this->drives), joint));
                        J_S(Iterator_remove(joints));
                    }
                }
                J_S(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_destroyBody)) java_virtual_method(c23_receiver, "destroyBody", "destroyBody(Body|)", (void*) &World_destroyBody))(c23_receiver, J_F(entry->body)); }));
                J_S(Iterator_remove(it));
                continue;
            }
            J_VAR(GDPhysicsWorld_Config*, config, J_F(entry->config));
            if (J_X(J_X(((int32_t) strlen(J_F(config->activationName)))) > 0)) {
                bool active = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_enabled)) java_virtual_method(c23_receiver, "enabled", "enabled(GDGameLayer|String|)", (void*) &GDInstructionState_enabled))(c23_receiver, layer, J_F(config->activationName)); })));
                if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_isActive)) java_virtual_method(c23_receiver, "isActive", "isActive()", (void*) &Body_isActive))(c23_receiver); })) != active)) {
                    if (active) {
                        J_S(({ auto jo1 = J_X(J_F(entry->body)); auto jo2 = J_X(J_X(GDPhysicsWorld_center(this, J_F(layer->gdObject)))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Body_setTransform)) java_virtual_method(c23_receiver, "setTransform", "setTransform(Vec2|float|)", (void*) &Body_setTransform))(c23_receiver, jo2, J_X(((float) J_X(((J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) * 3.14159265358979323846 / 180.0))))); }); }));
                        J_S(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_setAwake)) java_virtual_method(c23_receiver, "setAwake", "setAwake(boolean|)", (void*) &Body_setAwake))(c23_receiver, true); }));
                    }
                    J_S(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_setActive)) java_virtual_method(c23_receiver, "setActive", "setActive(boolean|)", (void*) &Body_setActive))(c23_receiver, active); }));
                }
                if (!active) {
                    if (J_X(J_F(entry->dragId) > 0)) {
                        J_S(((typeof(&GDPhysicsWorld_remove)) java_virtual_method(this, "remove", "remove(int|)", (void*) &GDPhysicsWorld_remove))(this, J_F(entry->dragId)));
                        J_S(J_SET(entry->dragId, 0));
                    }
                    J_S(({ void* c23_receiver = (void*) (J_F(entry->contacts)); ((typeof(&GDPhysicsContacts_begin)) java_virtual_method(c23_receiver, "begin", "begin(Body|)", (void*) &GDPhysicsContacts_begin))(c23_receiver, J_F(entry->body)); }));
                    continue;
                }
            }
            if (J_F(entry->trackingContacts)) {
                J_S(ArrayList_add(J_F(this->contactQueries), entry));
            }
            if (J_X(!J_F(config->draggable))) {
                continue;
            }
            if (J_X(J_X(J_X(J_F(entry->dragId) == 0) && J_F(state->touchStarted)) && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_pointerDown2)) java_virtual_method(c23_receiver, "pointerDown@2", "pointerDown(String|)", (void*) &GDInstructionState_pointerDown2))(c23_receiver, J_F(config->button)); })))) {
                J_S(J_SET(entry->dragPointer, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_physicsPress)) java_virtual_method(c23_receiver, "physicsPress", "physicsPress(GDGameLayer|)", (void*) &GDInstructionState_physicsPress))(c23_receiver, layer); }))));
                if (J_X(J_F(entry->dragPointer) != J_LS(GDInstructionState_staticInit(), GDInstructionState_NO_PHYSICS_POINTER))) {
                    J_S(J_SET(entry->dragId, J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_physicsPointer)) java_virtual_method(c23_receiver, "physicsPointer", "physicsPointer(GDGameLayer|int|boolean|boolean|)", (void*) &GDInstructionState_physicsPointer))(c23_receiver, layer, J_F(entry->dragPointer), true, true); }))); auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_physicsPointer)) java_virtual_method(c23_receiver, "physicsPointer", "physicsPointer(GDGameLayer|int|boolean|boolean|)", (void*) &GDInstructionState_physicsPointer))(c23_receiver, layer, J_F(entry->dragPointer), true, false); }))); ((typeof(&GDPhysicsWorld_mouse)) java_virtual_method(this, "mouse", "mouse(GDGameLayer|double|double|double|double|double|)", (void*) &GDPhysicsWorld_mouse))(this, layer, jo3, jo4, J_F(config->force), J_F(config->frequency), J_F(config->damping)); }))));
                }
            }
            if (J_X(J_F(entry->dragId) > 0)) {
                if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_pointerDown2)) java_virtual_method(c23_receiver, "pointerDown@2", "pointerDown(String|)", (void*) &GDInstructionState_pointerDown2))(c23_receiver, J_F(config->button)); })) && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_physicsHeld)) java_virtual_method(c23_receiver, "physicsHeld", "physicsHeld(int|)", (void*) &GDInstructionState_physicsHeld))(c23_receiver, J_F(entry->dragPointer)); })))) {
                    J_S(({ auto jo5 = J_X(J_F(entry->dragId)); auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_physicsPointer)) java_virtual_method(c23_receiver, "physicsPointer", "physicsPointer(GDGameLayer|int|boolean|boolean|)", (void*) &GDInstructionState_physicsPointer))(c23_receiver, layer, J_F(entry->dragPointer), false, true); }))); ((typeof(&GDPhysicsWorld_target)) java_virtual_method(this, "target", "target(int|double|double|)", (void*) &GDPhysicsWorld_target))(this, jo5, jo6, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_physicsPointer)) java_virtual_method(c23_receiver, "physicsPointer", "physicsPointer(GDGameLayer|int|boolean|boolean|)", (void*) &GDInstructionState_physicsPointer))(c23_receiver, layer, J_F(entry->dragPointer), false, false); }))); }));
                } else {
                    J_S(((typeof(&GDPhysicsWorld_remove)) java_virtual_method(this, "remove", "remove(int|)", (void*) &GDPhysicsWorld_remove))(this, J_F(entry->dragId)));
                    J_S(J_SET(entry->dragId, 0));
                }
            }
        }
        if (elapsed <= 0LL) {
            return;
        }
        if (J_X(J_F(this->rate) == 0.0)) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_clearForces)) java_virtual_method(c23_receiver, "clearForces", "clearForces()", (void*) &World_clearForces))(c23_receiver); }));
            return;
        }
        float seconds = J_X(J_X(((float) (J_X(J_X(J_X(JAVA_MIN(100, elapsed)) * J_F(this->rate)) / 1000)))));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->contactQueries)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDPhysicsWorld_Entry*, entry, java_iterator_7 == nullptr ? J_F(((GDPhysicsWorld_Entry**) java_iterable_7)[java_index_7]) : (GDPhysicsWorld_Entry*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (J_F(entry->contacts)); ((typeof(&GDPhysicsContacts_begin)) java_virtual_method(c23_receiver, "begin", "begin(Body|)", (void*) &GDPhysicsContacts_begin))(c23_receiver, J_F(entry->body)); }));
            }
        }
        int32_t steps = J_X(J_X(JAVA_MIN(60, J_X(JAVA_MAX(1, J_X(java_double_to_int32(J_X(ceil(seconds * 60.0f)))))))));
        for (int32_t frameIndex = 0; frameIndex < steps; frameIndex++) {
            if (J_X(!J_X(IdentityHashMap_isEmpty(J_F(this->drives))))) {
                {
                    J_VAR(void*, java_iterable_13, (void*) (J_X(IdentityHashMap_keySet(J_F(this->drives)))));
                    J_VAR(void*, java_iterator_13, java_is_array(java_iterable_13) ? nullptr : java_iterator_of(java_iterable_13));
                    const int32_t java_length_13 = java_iterator_13 == nullptr ? java_array_length(java_iterable_13) : 0;
                    for (int32_t java_index_13 = 0; java_iterator_13 == nullptr ? java_index_13 < java_length_13 : java_iterator_hasNext(java_iterator_13); java_index_13++) {
                        J_VAR(Joint*, joint, java_iterator_13 == nullptr ? J_F(((Joint**) java_iterable_13)[java_index_13]) : (Joint*) java_iterator_next(java_iterator_13));
                    J_S(JAVA_ORDERED_CALL({ auto jo7 = J_X(J_X(IdentityHashMap_get(J_F(this->drives), joint))); JAVA_CALL(jo7, step, joint, seconds / ((float) steps)); }));
                    }
                }
            }
            if (seconds > 0.0f) {
                J_S(J_SET(this->inverseStep, ((float) steps) / seconds));
            }
            J_S(({ void* c23_receiver = (void*) (J_F(this->pool)); ((typeof(&GDPhysicsPool_step)) java_virtual_method(c23_receiver, "step", "step(World|float|int|int|)", (void*) &GDPhysicsPool_step))(c23_receiver, J_F(this->world), seconds / ((float) steps), 8, 4); }));
            {
                J_VAR(void*, java_iterable_10, (void*) (J_F(this->contactQueries)));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDPhysicsWorld_Entry*, entry, java_iterator_10 == nullptr ? J_F(((GDPhysicsWorld_Entry**) java_iterable_10)[java_index_10]) : (GDPhysicsWorld_Entry*) java_iterator_next(java_iterator_10));
                J_S(({ void* c23_receiver = (void*) (J_F(entry->contacts)); ((typeof(&GDPhysicsContacts_sample)) java_virtual_method(c23_receiver, "sample", "sample(Body|)", (void*) &GDPhysicsContacts_sample))(c23_receiver, J_F(entry->body)); }));
                }
            }
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->world)); ((typeof(&World_clearForces)) java_virtual_method(c23_receiver, "clearForces", "clearForces()", (void*) &World_clearForces))(c23_receiver); }));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(IdentityHashMap_keySet(J_F(this->bodies)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, layer, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            J_VAR(GDPhysicsWorld_Entry*, entry, J_X(IdentityHashMap_get(J_F(this->bodies), layer)));
            if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_isActive)) java_virtual_method(c23_receiver, "isActive", "isActive()", (void*) &Body_isActive))(c23_receiver); }))) || J_X(J_X(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_getType)) java_virtual_method(c23_receiver, "getType", "getType()", (void*) &Body_getType))(c23_receiver); })) == J_LS(BodyType_staticInit(), BodyType_STATIC)))) {
                continue;
            }
            J_VAR(GDObject*, anyType, J_F(layer->gdObject));
            J_VAR(Vec2*, position, J_X(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_getPosition)) java_virtual_method(c23_receiver, "getPosition", "getPosition()", (void*) &Body_getPosition))(c23_receiver); })));
            J_S(J_SET(entry->x, J_X(JAVA_ROUND(J_X(J_X(J_F(position->x) * J_F(this->scale)) - J_X(((float) J_F(anyType->width)) * 0.5f))))));
            J_S(J_SET(entry->y, J_X(JAVA_ROUND(J_X(J_X(J_F(position->y) * J_F(this->scale)) - J_X(((float) J_F(anyType->height)) * 0.5f))))));
            J_S(J_SET(entry->angle, J_X((int16_t) JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(__builtin_fmod(J_X(((J_X(({ void* c23_receiver = (void*) (J_F(entry->body)); ((typeof(&Body_getAngle)) java_virtual_method(c23_receiver, "getAngle", "getAngle()", (void*) &Body_getAngle))(c23_receiver); }))) * 180.0 / 3.14159265358979323846)), 360.0))))))));
            J_S(({ auto jo8 = J_X(J_F(entry->x)); auto jo9 = J_X(J_F(entry->y)); ({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, jo8, jo9, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }); }));
            if (J_X(J_F(entry->angle) != J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })))) {
                J_S(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_F(entry->angle), layer); }));
            }
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, elapsed); }));
            J_S(J_SET(entry->angle, J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))));
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_keySet(J_F(this->cameraTargets)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char*, camera, java_iterator_7 == nullptr ? J_F(((const char**) java_iterable_7)[java_index_7]) : (const char*) java_iterator_next(java_iterator_7));
            J_VAR(GDGameLayer*, target, J_X(HashMap_get(J_F(this->cameraTargets), camera)));
            if (J_X(J_X(IdentityHashMap_containsKey(J_F(this->bodies), target)) && J_X(!J_X(({ void* c23_receiver = (void*) (target); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))))) {
                J_VAR(GDObject*, focus, J_F(target->gdObject));
                J_VAR(GDUtil*, util, J_X(GDUtil_getInstance()));
                J_S(({ auto jo10 = J_X(J_X(({ auto jo11 = J_X(J_X(J_X(({ void* c23_receiver = (void*) (focus); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) + J_X(J_F(focus->width) / 2))); jo11 - J_X(J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); })) / 2); }))); ({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_centerWorldView)) java_virtual_method(c23_receiver, "centerWorldView", "centerWorldView(String|int|int|)", (void*) &GDInstructionState_centerWorldView))(c23_receiver, camera, jo10, J_X(({ auto jo12 = J_X(J_X(J_X(({ void* c23_receiver = (void*) (focus); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) + J_X(J_F(focus->height) / 2))); jo12 - J_X(J_X(({ void* c23_receiver = (void*) (util); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); })) / 2); }))); }); }));
            }
            }
        }
        J_S(HashMap_clear(J_F(this->cameraTargets)));
}


JAVA_REFS_OF(GDPhysicsWorld_Config, nullptr, JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, activationName), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, body), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, fixture), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, anchors), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, circle), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, width), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, height), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, offsetX), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, offsetY), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, draggable), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, button), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, force), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, frequency), JAVA_FIELD_OFFSET(GDPhysicsWorld_Config, damping), -1);


static void GDPhysicsWorld_Config_staticInitBody(void) {
}

void GDPhysicsWorld_Config_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPhysicsWorld$Config", GDPhysicsWorld_Config_staticInitBody);
}

void GDPhysicsWorld_Config_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPhysicsWorld_Config", nullptr);
    java_register_class_name("GDPhysicsWorld_Config", "org.allbinary.game.canvas.GDPhysicsWorld$Config");
    java_register_method("GDPhysicsWorld_Config", "<new>", (void*) GDPhysicsWorld_Config_new);
    registered = true;
}

static void GDPhysicsWorld_Config_initFields(GDPhysicsWorld_Config* this) {
        J_S(J_SET(this->activationName, ""));
        J_S(J_SET(this->body, J_X(BodyDef_new())));
        J_S(J_SET(this->fixture, J_X(FixtureDef_new())));
        J_S(J_SET(this->anchors, J_X(HashMap_new())));
        
        
        
        
        
        
        J_S(J_SET(this->button, "Left"));
        
        
        
}

void GDPhysicsWorld_Config_init(GDPhysicsWorld_Config* this) {
    GDPhysicsWorld_Config_register();
    GDPhysicsWorld_Config_staticInit();
    GDPhysicsWorld_Config_initFields(this);
}

GDPhysicsWorld_Config* GDPhysicsWorld_Config_new(void) {
    GDPhysicsWorld_Config* this = JAVA_NEW(GDPhysicsWorld_Config);
    GDPhysicsWorld_Config_init(this);
    return this;
}


JAVA_REFS_OF(GDPhysicsWorld_Entry, nullptr, JAVA_FIELD_OFFSET(GDPhysicsWorld_Entry, body), JAVA_FIELD_OFFSET(GDPhysicsWorld_Entry, config), JAVA_FIELD_OFFSET(GDPhysicsWorld_Entry, x), JAVA_FIELD_OFFSET(GDPhysicsWorld_Entry, y), JAVA_FIELD_OFFSET(GDPhysicsWorld_Entry, angle), JAVA_FIELD_OFFSET(GDPhysicsWorld_Entry, seen), JAVA_FIELD_OFFSET(GDPhysicsWorld_Entry, dragId), JAVA_FIELD_OFFSET(GDPhysicsWorld_Entry, dragPointer), JAVA_FIELD_OFFSET(GDPhysicsWorld_Entry, trackingContacts), JAVA_FIELD_OFFSET(GDPhysicsWorld_Entry, contacts), -1);

    

static void GDPhysicsWorld_Entry_staticInitBody(void) {
}

void GDPhysicsWorld_Entry_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPhysicsWorld$Entry", GDPhysicsWorld_Entry_staticInitBody);
}

void GDPhysicsWorld_Entry_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPhysicsWorld_Entry", nullptr);
    java_register_class_name("GDPhysicsWorld_Entry", "org.allbinary.game.canvas.GDPhysicsWorld$Entry");
    registered = true;
}

static void GDPhysicsWorld_Entry_initFields(GDPhysicsWorld_Entry* this) {
        
        
        
        
        
        
        
        J_S(J_SET(this->dragPointer, J_LS(GDInstructionState_staticInit(), GDInstructionState_NO_PHYSICS_POINTER)));
        
        J_S(J_SET(this->contacts, J_X(GDPhysicsContacts_new())));
}
    

    void GDPhysicsWorld_Entry_init(GDPhysicsWorld_Entry* this, Body* body, GDPhysicsWorld_Config* config, GDObject* anyType) {
    GDPhysicsWorld_Entry_register();
    GDPhysicsWorld_Entry_staticInit();
        GDPhysicsWorld_Entry_initFields(this);
            J_S(J_SET(this->body, body));
            J_S(J_SET(this->config, config));
            J_S(J_SET(this->x, J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))));
            J_S(J_SET(this->y, J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))));
            J_S(J_SET(this->angle, J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))));
    }

    GDPhysicsWorld_Entry* GDPhysicsWorld_Entry_new(Body* body, GDPhysicsWorld_Config* config, GDObject* anyType) {
        GDPhysicsWorld_Entry* this = JAVA_NEW(GDPhysicsWorld_Entry);
        GDPhysicsWorld_Entry_init(this, body, config, anyType);
        return this;
    }


JAVA_REFS_OF(GDPhysicsWorld_Drive, nullptr, JAVA_FIELD_OFFSET(GDPhysicsWorld_Drive, offset), JAVA_FIELD_OFFSET(GDPhysicsWorld_Drive, angle), JAVA_FIELD_OFFSET(GDPhysicsWorld_Drive, force), JAVA_FIELD_OFFSET(GDPhysicsWorld_Drive, torque), JAVA_FIELD_OFFSET(GDPhysicsWorld_Drive, correction), -1);

    
    

static void GDPhysicsWorld_Drive_staticInitBody(void) {
}

void GDPhysicsWorld_Drive_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPhysicsWorld$Drive", GDPhysicsWorld_Drive_staticInitBody);
}

void GDPhysicsWorld_Drive_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPhysicsWorld_Drive", nullptr);
    java_register_class_name("GDPhysicsWorld_Drive", "org.allbinary.game.canvas.GDPhysicsWorld$Drive");
    java_register_method("GDPhysicsWorld_Drive", "step", (void*) GDPhysicsWorld_Drive_step);
    java_register_method("GDPhysicsWorld_Drive", "step(Joint|float|)", (void*) GDPhysicsWorld_Drive_step);
    java_register_method("GDPhysicsWorld_Drive", "step@3", (void*) GDPhysicsWorld_Drive_step);
    registered = true;
}

static void GDPhysicsWorld_Drive_initFields(GDPhysicsWorld_Drive* this) {
        
        
        
        
        
}
    

    void GDPhysicsWorld_Drive_init(GDPhysicsWorld_Drive* this, GDInstruction* data, float scale) {
    GDPhysicsWorld_Drive_register();
    GDPhysicsWorld_Drive_staticInit();
        GDPhysicsWorld_Drive_initFields(this);
            J_S(J_SET(this->offset, J_X(({ auto jo1 = J_X(J_X(({ auto jo2 = J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 3); }))))); jo2 / scale; }))); Vec2_of(jo1, J_X(({ auto jo3 = J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 4); }))))); jo3 / scale; }))); }))));
            J_S(J_SET(this->angle, J_X(((float) J_X(((J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 5); }))) * 3.14159265358979323846 / 180.0))))));
            J_S(J_SET(this->force, J_X(((float) J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 6); }))))))));
            J_S(J_SET(this->torque, J_X(((float) J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 7); }))))))));
            J_S(J_SET(this->correction, J_X((J_X(J_X(((int32_t) strlen(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 8); }))))) == 0) ? 0.3f : J_X(((float) J_X(JAVA_MAX(0, J_X(JAVA_MIN(1, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 8); }))))))))))));
    }

    GDPhysicsWorld_Drive* GDPhysicsWorld_Drive_new(GDInstruction* data, float scale) {
        GDPhysicsWorld_Drive* this = JAVA_NEW(GDPhysicsWorld_Drive);
        GDPhysicsWorld_Drive_init(this, data, scale);
        return this;
    }
    

    void GDPhysicsWorld_Drive_step(GDPhysicsWorld_Drive* this, Joint* joint, float dt) {
            J_VAR(Body*, a, J_X(({ void* c23_receiver = (void*) (joint); ((typeof(&Joint_getBodyA)) java_virtual_method(c23_receiver, "getBodyA", "getBodyA()", (void*) &Joint_getBodyA))(c23_receiver); })));
            J_VAR(Body*, b, J_X(({ void* c23_receiver = (void*) (joint); ((typeof(&Joint_getBodyB)) java_virtual_method(c23_receiver, "getBodyB", "getBodyB()", (void*) &Joint_getBodyB))(c23_receiver); })));
            J_VAR(Vec2*, target, J_X(({ void* c23_receiver = (void*) (a); ((typeof(&Body_getWorldPoint)) java_virtual_method(c23_receiver, "getWorldPoint", "getWorldPoint(Vec2|)", (void*) &Body_getWorldPoint))(c23_receiver, J_F(this->offset)); })));
            J_VAR(Vec2*, error, J_X(({ void* c23_receiver = (void*) (target); ((typeof(&Vec2_sub)) java_virtual_method(c23_receiver, "sub", "sub(Vec2|)", (void*) &Vec2_sub))(c23_receiver, J_X(({ void* c23_receiver = (void*) (b); ((typeof(&Body_getPosition)) java_virtual_method(c23_receiver, "getPosition", "getPosition()", (void*) &Body_getPosition))(c23_receiver); }))); })));
            J_VAR(Vec2*, desired, J_X(({ auto jo1 = J_X(J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (error); ((typeof(&Vec2_mulLocal)) java_virtual_method(c23_receiver, "mulLocal", "mulLocal(float|)", (void*) &Vec2_mulLocal))(c23_receiver, J_X(J_F(this->correction) / dt)); }))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&Vec2_addLocal)) java_virtual_method(c23_receiver, "addLocal", "addLocal(Vec2|)", (void*) &Vec2_addLocal))(c23_receiver, J_X(({ void* c23_receiver = (void*) (a); ((typeof(&Body_getLinearVelocityFromWorldPoint)) java_virtual_method(c23_receiver, "getLinearVelocityFromWorldPoint", "getLinearVelocityFromWorldPoint(Vec2|)", (void*) &Body_getLinearVelocityFromWorldPoint))(c23_receiver, target); }))); }); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Vec2_subLocal)) java_virtual_method(c23_receiver, "subLocal", "subLocal(Vec2|)", (void*) &Vec2_subLocal))(c23_receiver, J_X(({ void* c23_receiver = (void*) (b); ((typeof(&Body_getLinearVelocity)) java_virtual_method(c23_receiver, "getLinearVelocity", "getLinearVelocity()", (void*) &Body_getLinearVelocity))(c23_receiver); }))); }); })));
            float speed = J_X(J_X(({ void* c23_receiver = (void*) (desired); ((typeof(&Vec2_normalize)) java_virtual_method(c23_receiver, "normalize", "normalize()", (void*) &Vec2_normalize))(c23_receiver); })));
            float arm = J_X(J_X(Vec2_cross(J_X(({ void* c23_receiver = (void*) (target); ((typeof(&Vec2_sub)) java_virtual_method(c23_receiver, "sub", "sub(Vec2|)", (void*) &Vec2_sub))(c23_receiver, J_X(({ void* c23_receiver = (void*) (a); ((typeof(&Body_getWorldCenter)) java_virtual_method(c23_receiver, "getWorldCenter", "getWorldCenter()", (void*) &Body_getWorldCenter))(c23_receiver); }))); })), desired)));
            float inverse = J_X(J_X(J_X(J_F(a->m_invMass) + J_F(b->m_invMass)) + J_X(arm * arm * J_F(a->m_invI))));
            if (inverse > 0.0f && speed > 0.0f) {
                J_VAR(Vec2*, impulse, J_X(({ void* c23_receiver = (void*) (desired); ((typeof(&Vec2_mulLocal)) java_virtual_method(c23_receiver, "mulLocal", "mulLocal(float|)", (void*) &Vec2_mulLocal))(c23_receiver, J_X(JAVA_MIN(J_X(J_F(this->force) * dt), speed / inverse))); })));
                J_S(({ void* c23_receiver = (void*) (b); ((typeof(&Body_applyLinearImpulse)) java_virtual_method(c23_receiver, "applyLinearImpulse", "applyLinearImpulse(Vec2|Vec2|)", (void*) &Body_applyLinearImpulse))(c23_receiver, impulse, J_X(({ void* c23_receiver = (void*) (b); ((typeof(&Body_getWorldCenter)) java_virtual_method(c23_receiver, "getWorldCenter", "getWorldCenter()", (void*) &Body_getWorldCenter))(c23_receiver); }))); }));
                J_S(({ void* c23_receiver = (void*) (a); ((typeof(&Body_applyLinearImpulse)) java_virtual_method(c23_receiver, "applyLinearImpulse", "applyLinearImpulse(Vec2|Vec2|)", (void*) &Body_applyLinearImpulse))(c23_receiver, J_X(({ void* c23_receiver = (void*) (impulse); ((typeof(&Vec2_negate)) java_virtual_method(c23_receiver, "negate", "negate()", (void*) &Vec2_negate))(c23_receiver); })), target); }));
            }
            float angularInverse = J_X(J_X(J_F(a->m_invI) + J_F(b->m_invI)));
            if (angularInverse > 0.0f) {
                float delta = J_X(J_X(({ auto jo3 = J_X(J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (a); ((typeof(&Body_getAngle)) java_virtual_method(c23_receiver, "getAngle", "getAngle()", (void*) &Body_getAngle))(c23_receiver); }))); jo4 + J_F(this->angle); }))); jo3 - J_X(({ void* c23_receiver = (void*) (b); ((typeof(&Body_getAngle)) java_virtual_method(c23_receiver, "getAngle", "getAngle()", (void*) &Body_getAngle))(c23_receiver); })); })));
                float required = J_X(J_X((J_X(J_X(J_X(J_X(delta * J_F(this->correction)) / dt) + J_X(({ void* c23_receiver = (void*) (a); ((typeof(&Body_getAngularVelocity)) java_virtual_method(c23_receiver, "getAngularVelocity", "getAngularVelocity()", (void*) &Body_getAngularVelocity))(c23_receiver); }))) - J_X(({ void* c23_receiver = (void*) (b); ((typeof(&Body_getAngularVelocity)) java_virtual_method(c23_receiver, "getAngularVelocity", "getAngularVelocity()", (void*) &Body_getAngularVelocity))(c23_receiver); })))) / angularInverse));
                float impulse = J_X(J_X(JAVA_MAX(J_X(J_X(-J_F(this->torque)) * dt), J_X(JAVA_MIN(J_X(J_F(this->torque) * dt), required)))));
                J_S(({ void* c23_receiver = (void*) (b); ((typeof(&Body_applyAngularImpulse)) java_virtual_method(c23_receiver, "applyAngularImpulse", "applyAngularImpulse(float|)", (void*) &Body_applyAngularImpulse))(c23_receiver, impulse); }));
                J_S(({ void* c23_receiver = (void*) (a); ((typeof(&Body_applyAngularImpulse)) java_virtual_method(c23_receiver, "applyAngularImpulse", "applyAngularImpulse(float|)", (void*) &Body_applyAngularImpulse))(c23_receiver, -impulse); }));
            }
    }

