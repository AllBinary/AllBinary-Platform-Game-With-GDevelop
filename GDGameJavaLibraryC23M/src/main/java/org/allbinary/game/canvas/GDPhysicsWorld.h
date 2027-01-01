#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_H
#define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_H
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
typedef struct GDPhysicsPool GDPhysicsPool;
typedef struct GDInstructionState GDInstructionState;
typedef struct GDPhysicsContacts GDPhysicsContacts;
typedef struct GDInstruction GDInstruction;
typedef struct GDPhysicsJoints GDPhysicsJoints;
typedef struct GDPhysicsJointSettings GDPhysicsJointSettings;
typedef struct GDGameLayer GDGameLayer;
typedef struct GDObject GDObject;
typedef struct GDUtil GDUtil;
typedef struct BasicArrayList BasicArrayList;
typedef struct CircleShape CircleShape;
typedef struct PolygonShape PolygonShape;
typedef struct Vec2 Vec2;
typedef struct Body Body;
typedef struct BodyDef BodyDef;
typedef struct BodyType BodyType;
typedef struct FixtureDef FixtureDef;
typedef struct World World;
typedef struct FrictionJointDef FrictionJointDef;
typedef struct GearJointDef GearJointDef;
typedef struct Joint Joint;
typedef struct PrismaticJoint PrismaticJoint;
typedef struct RevoluteJoint RevoluteJoint;
typedef struct WheelJoint WheelJoint;
typedef struct MouseJoint MouseJoint;
typedef struct MouseJointDef MouseJointDef;
typedef struct RevoluteJointDef RevoluteJointDef;
#pragma push_macro("C23_STRUCT_ONLY")
#undef C23_STRUCT_ONLY
#define C23_STRUCT_ONLY 1
#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/util/IdentityHashMap.h"
#include "java/util/Iterator.h"
#include "java/lang/Integer.h"
#pragma pop_macro("C23_STRUCT_ONLY")

// One Box2D world per active scene. Only layouts with Physics2 request this class. 
typedef struct GDPhysicsWorld_Config GDPhysicsWorld_Config;
typedef struct GDPhysicsWorld_Entry GDPhysicsWorld_Entry;
typedef struct GDPhysicsWorld_Drive GDPhysicsWorld_Drive;
typedef struct GDPhysicsWorld GDPhysicsWorld;
struct GDPhysicsWorld {
    GDPhysicsPool* pool;
    World* world;
    Body* fixed;
    IdentityHashMap* bodies;
    ArrayList* contactQueries;
    HashMap* joints;
    HashMap* cameraTargets;
    HashMap* templates;
    int32_t sequence;
    float scale;
    double rate;
    int32_t frame;
    IdentityHashMap* drives;
    float inverseStep;
};
extern const JavaRefs GDPhysicsWorld_refs;


GDPhysicsWorld* GDPhysicsWorld_new(void);
void GDPhysicsWorld_init(GDPhysicsWorld* this);
#define GDPhysicsWorld_new0 GDPhysicsWorld_new
#define GDPhysicsWorld_init0 GDPhysicsWorld_init

void GDPhysicsWorld_followCamera(GDPhysicsWorld* this, const char* name, GDGameLayer* layer);

double GDPhysicsWorld_timeScale1(GDPhysicsWorld* this);

void GDPhysicsWorld_timeScale2(GDPhysicsWorld* this, double rate);

void GDPhysicsWorld_gravity(GDPhysicsWorld* this, double x, double y);

bool GDPhysicsWorld_ready(GDPhysicsWorld* this);

void GDPhysicsWorld_restorePlacement(GDPhysicsWorld* this, GDGameLayer* layer);

void GDPhysicsWorld_begin(GDPhysicsWorld* this, double scale, double gravityX, double gravityY);

void GDPhysicsWorld_bind(GDPhysicsWorld* this, BasicArrayList* layers, const char* name, const char* bodyType, const char* shape, double width, double height, double offsetX, double offsetY, double density, double friction, double restitution, double gravityScale, double linearDamping, double angularDamping, bool fixedRotation, bool bullet, bool canSleep, int32_t category, int32_t mask, bool draggable, const char* button, double force, double frequency, double damping);

void GDPhysicsWorld_configureActivation(GDPhysicsWorld* this, const char* anyType, const char* behavior);

void GDPhysicsWorld_anchor(GDPhysicsWorld* this, const char* anyType, const char* point, double x, double y);

bool GDPhysicsWorld_hasAnchor(GDPhysicsWorld* this, GDGameLayer* layer, const char* name);

double GDPhysicsWorld_anchorValue(GDPhysicsWorld* this, GDGameLayer* layer, const char* name, bool horizontal);




int32_t GDPhysicsWorld_connect(GDPhysicsWorld* this, const char* type, GDGameLayer* first, GDGameLayer* second, GDInstruction* data);

int32_t GDPhysicsWorld_gear(GDPhysicsWorld* this, GDInstruction* data);

bool GDPhysicsWorld_sleeping(GDPhysicsWorld* this, GDGameLayer* layer);

bool GDPhysicsWorld_firstJointBody(GDPhysicsWorld* this, GDGameLayer* layer, int32_t id);

void GDPhysicsWorld_changeGravityY(GDPhysicsWorld* this, GDInstruction* data);

double GDPhysicsWorld_jointValue(GDPhysicsWorld* this, const char* property, int32_t id);

void GDPhysicsWorld_adjustJoint(GDPhysicsWorld* this, const char* type, GDInstruction* data);


int32_t GDPhysicsWorld_mouse(GDPhysicsWorld* this, GDGameLayer* layer, double x, double y, double force, double frequency, double damping);

void GDPhysicsWorld_target(GDPhysicsWorld* this, int32_t id, double x, double y);

void GDPhysicsWorld_remove(GDPhysicsWorld* this, int32_t id);

int32_t GDPhysicsWorld_pivot(GDPhysicsWorld* this, GDGameLayer* layer, double x, double y, bool limit, double reference, double lower, double upper, bool motor, double speed, double torque);

double GDPhysicsWorld_reactionForce(GDPhysicsWorld* this, int32_t id);


bool GDPhysicsWorld_stationary(GDPhysicsWorld* this, GDGameLayer* layer);

void GDPhysicsWorld_stationaryMode(GDPhysicsWorld* this, GDGameLayer* layer);

void GDPhysicsWorld_fixedRotation(GDPhysicsWorld* this, GDGameLayer* layer, bool fixed);

void GDPhysicsWorld_resizeCircle(GDPhysicsWorld* this, GDGameLayer* layer, int32_t diameter);

double GDPhysicsWorld_velocity3(GDPhysicsWorld* this, GDGameLayer* layer, bool velocityX);

void GDPhysicsWorld_velocity4(GDPhysicsWorld* this, GDGameLayer* layer, double x, double y);

double GDPhysicsWorld_damping2(GDPhysicsWorld* this, GDGameLayer* layer);

void GDPhysicsWorld_damping3(GDPhysicsWorld* this, GDGameLayer* layer, double value);

void GDPhysicsWorld_torque(GDPhysicsWorld* this, GDGameLayer* layer, double value);

bool GDPhysicsWorld_dragging(GDPhysicsWorld* this, GDGameLayer* layer);

void GDPhysicsWorld_release(GDPhysicsWorld* this, GDGameLayer* layer);

void GDPhysicsWorld_dragButton(GDPhysicsWorld* this, GDGameLayer* layer, const char* name);

void GDPhysicsWorld_dragSetting(GDPhysicsWorld* this, GDGameLayer* layer, const char* property, double value);

double GDPhysicsWorld_mass(GDPhysicsWorld* this, GDGameLayer* layer);

double GDPhysicsWorld_massCenter(GDPhysicsWorld* this, GDGameLayer* layer, bool horizontal);

void GDPhysicsWorld_impulseToward(GDPhysicsWorld* this, GDGameLayer* layer, double magnitude, double x, double y, double px, double py);

void GDPhysicsWorld_impulseAt(GDPhysicsWorld* this, GDGameLayer* layer, double x, double y, double px, double py);

void GDPhysicsWorld_forceAt(GDPhysicsWorld* this, GDGameLayer* layer, double x, double y, double px, double py);

void GDPhysicsWorld_dynamic(GDPhysicsWorld* this, GDGameLayer* layer);

void GDPhysicsWorld_force(GDPhysicsWorld* this, GDGameLayer* layer, double strength, double x, double y, double px, double py);

bool GDPhysicsWorld_touching4_1(GDPhysicsWorld* this, GDGameLayer* layer, ArrayList* others, bool started);

bool GDPhysicsWorld_touching4_2(GDPhysicsWorld* this, GDGameLayer* layer, GDGameLayer* other, bool started);

void GDPhysicsWorld_step(GDPhysicsWorld* this, GDInstructionState* state, int64_t elapsed);
#define GDPhysicsWorld_timeScale(...) JAVA_OVERLOADED(GDPhysicsWorld_timeScale, __VA_ARGS__)
#define GDPhysicsWorld_velocity(...) JAVA_OVERLOADED(GDPhysicsWorld_velocity, __VA_ARGS__)
#define GDPhysicsWorld_damping(...) JAVA_OVERLOADED(GDPhysicsWorld_damping, __VA_ARGS__)
#define GDPhysicsWorld_touching(...) JAVA_OVERLOADED(GDPhysicsWorld_touching, __VA_ARGS__)
#define GDPhysicsWorld_touching4(a1, a2, a3, a4) _Generic((a3), ArrayList*: GDPhysicsWorld_touching4_1, nullptr_t: GDPhysicsWorld_touching4_1, GDGameLayer*: GDPhysicsWorld_touching4_2, default: GDPhysicsWorld_touching4_2)(a1, a2, a3, a4)
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPhysicsWorld_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPhysicsWorld_register(void);


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_H
#ifndef C23_STRUCT_ONLY
#ifndef ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_H_AFTER_STRUCT
#define ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_H_AFTER_STRUCT

#include "java/util/ArrayList.h"
#include "java/util/HashMap.h"
#include "java/util/IdentityHashMap.h"
#include "java/util/Iterator.h"
#include "java/lang/Integer.h"

#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/jbox2d/dynamics/Body.h")
#include "org/jbox2d/dynamics/Body.h"
#endif
#if __has_include("org/jbox2d/dynamics/World.h")
#include "org/jbox2d/dynamics/World.h"
#endif
#if __has_include("org/jbox2d/dynamics/joints/Joint.h")
#include "org/jbox2d/dynamics/joints/Joint.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsPool.h")
#include "org/allbinary/game/canvas/GDPhysicsPool.h"
#endif


#endif // ORG_ALLBINARY_GAME_CANVAS_GDPHYSICSWORLD_H_AFTER_STRUCT
#endif // C23_STRUCT_ONLY
