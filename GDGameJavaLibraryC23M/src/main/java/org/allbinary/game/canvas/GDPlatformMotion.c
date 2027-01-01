// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDPlatformMotion.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/GDMutableGrid.h"
#include "org/allbinary/game/layer/GDPrimitiveDrawing.h"
#include "org/allbinary/game/layer/GDMarchingField.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/canvas/GDPlatformerTrajectory.h")
#include "org/allbinary/game/canvas/GDPlatformerTrajectory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


typedef struct GDPlatformMotion_Body GDPlatformMotion_Body;
struct GDPlatformMotion_Body {
    const char** controls;
    double vx;
    double vy;
    double remainderX;
    double remainderY;
    bool grounded;
    bool footOrigin;
    int64_t graceMillis;
    int64_t remainingMillis;
    bool initialStep;
    bool paused;
    bool canJump;
    bool jump;
    bool jumpHeld;
    bool touchJumpHeld;
    double jumpSpeed;
    bool customJumpSpeed;
    bool evaluator;
    bool customSustain;
    double gravity;
    double maxFall;
    bool customGravity;
    bool customMaxFall;
    double flightTime;
    double flightSpeed;
    double flightSustain;
    double sustainLeft;
    double sustainDuration;
    bool diving;
    bool requestDive;
    bool dashHeld;
    bool dashing;
    bool dashReady;
    int32_t facing;
    double dashTime;
    double dashInitial;
    double dashAcceleration;
    double dashMax;
    double dashGravity;
    double minDuration;
    double maxDuration;
    double diveSpeed;
    double diveGravity;
    double diveLimit;
    int32_t move;
    double speedLimit;
    double maxSpeed;
    bool ignoreControls;
    bool jumpThrough;
    bool climbing;
    bool grabLadder;
    int32_t climb;
};
extern const JavaRefs GDPlatformMotion_Body_refs;


GDPlatformMotion_Body* GDPlatformMotion_Body_new(void);
void GDPlatformMotion_Body_init(GDPlatformMotion_Body* this);
#define GDPlatformMotion_Body_new0 GDPlatformMotion_Body_new
#define GDPlatformMotion_Body_init0 GDPlatformMotion_Body_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPlatformMotion_Body_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPlatformMotion_Body_register(void);

static int32_t* GDPlatformMotion_WHOLE_OBJECT;
JAVA_REFS_OF(GDPlatformMotion, nullptr, JAVA_FIELD_OFFSET(GDPlatformMotion, bodies), JAVA_FIELD_OFFSET(GDPlatformMotion, bounds), JAVA_FIELD_OFFSET(GDPlatformMotion, surfaces), JAVA_FIELD_OFFSET(GDPlatformMotion, ladders), -1);


static GDPlatformMotion_Body* GDPlatformMotion_body(GDPlatformMotion* this, GDGameLayer* layer);







static bool GDPlatformMotion_nearLadder(GDPlatformMotion* this, GDGameLayer* layer);













































static void GDPlatformMotion_staticInitBody(void) {
    J_S(J_SET(GDPlatformMotion_WHOLE_OBJECT, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}

void GDPlatformMotion_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPlatformMotion", GDPlatformMotion_staticInitBody);
}

void GDPlatformMotion_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPlatformMotion", nullptr);
    java_register_class_name("GDPlatformMotion", "org.allbinary.game.canvas.GDPlatformMotion");
    java_register_method("GDPlatformMotion", "<new>", (void*) GDPlatformMotion_new);
    java_register_method("GDPlatformMotion", "body", (void*) GDPlatformMotion_body);
    java_register_method("GDPlatformMotion", "body(GDGameLayer|)", (void*) GDPlatformMotion_body);
    java_register_method("GDPlatformMotion", "body@2", (void*) GDPlatformMotion_body);
    java_register_method("GDPlatformMotion", "reset", (void*) GDPlatformMotion_reset);
    java_register_method("GDPlatformMotion", "reset()", (void*) GDPlatformMotion_reset);
    java_register_method("GDPlatformMotion", "reset@1", (void*) GDPlatformMotion_reset);
    java_register_method("GDPlatformMotion", "beginFrame", (void*) GDPlatformMotion_beginFrame);
    java_register_method("GDPlatformMotion", "beginFrame()", (void*) GDPlatformMotion_beginFrame);
    java_register_method("GDPlatformMotion", "beginFrame@1", (void*) GDPlatformMotion_beginFrame);
    java_register_method("GDPlatformMotion", "addLadders", (void*) GDPlatformMotion_addLadders2);
    java_register_method("GDPlatformMotion", "addLadders(BasicArrayList|)", (void*) GDPlatformMotion_addLadders2);
    java_register_method("GDPlatformMotion", "addLadders@2", (void*) GDPlatformMotion_addLadders2);
    java_register_method("GDPlatformMotion", "addLadders(BasicArrayList|int[]|)", (void*) GDPlatformMotion_addLadders3);
    java_register_method("GDPlatformMotion", "addLadders@3", (void*) GDPlatformMotion_addLadders3);
    java_register_method("GDPlatformMotion", "addJumpThroughTiles", (void*) GDPlatformMotion_addJumpThroughTiles);
    java_register_method("GDPlatformMotion", "addJumpThroughTiles(BasicArrayList|int[]|)", (void*) GDPlatformMotion_addJumpThroughTiles);
    java_register_method("GDPlatformMotion", "addJumpThroughTiles@3", (void*) GDPlatformMotion_addJumpThroughTiles);
    java_register_method("GDPlatformMotion", "onLadder", (void*) GDPlatformMotion_onLadder);
    java_register_method("GDPlatformMotion", "onLadder(GDGameLayer|)", (void*) GDPlatformMotion_onLadder);
    java_register_method("GDPlatformMotion", "onLadder@2", (void*) GDPlatformMotion_onLadder);
    java_register_method("GDPlatformMotion", "nearLadder", (void*) GDPlatformMotion_nearLadder);
    java_register_method("GDPlatformMotion", "nearLadder(GDGameLayer|)", (void*) GDPlatformMotion_nearLadder);
    java_register_method("GDPlatformMotion", "nearLadder@2", (void*) GDPlatformMotion_nearLadder);
    java_register_method("GDPlatformMotion", "addSurfaces", (void*) GDPlatformMotion_addSurfaces2);
    java_register_method("GDPlatformMotion", "addSurfaces(BasicArrayList|)", (void*) GDPlatformMotion_addSurfaces2);
    java_register_method("GDPlatformMotion", "addSurfaces@2", (void*) GDPlatformMotion_addSurfaces2);
    java_register_method("GDPlatformMotion", "contains", (void*) GDPlatformMotion_contains);
    java_register_method("GDPlatformMotion", "contains(GDGameLayer|int|int|)", (void*) GDPlatformMotion_contains);
    java_register_method("GDPlatformMotion", "contains@4", (void*) GDPlatformMotion_contains);
    java_register_method("GDPlatformMotion", "addSurfaces(BasicArrayList|int[]|)", (void*) GDPlatformMotion_addSurfaces3);
    java_register_method("GDPlatformMotion", "addSurfaces@3", (void*) GDPlatformMotion_addSurfaces3);
    java_register_method("GDPlatformMotion", "falling", (void*) GDPlatformMotion_falling);
    java_register_method("GDPlatformMotion", "falling(GDGameLayer|)", (void*) GDPlatformMotion_falling);
    java_register_method("GDPlatformMotion", "falling@2", (void*) GDPlatformMotion_falling);
    java_register_method("GDPlatformMotion", "grounded", (void*) GDPlatformMotion_grounded);
    java_register_method("GDPlatformMotion", "grounded(GDGameLayer|)", (void*) GDPlatformMotion_grounded);
    java_register_method("GDPlatformMotion", "grounded@2", (void*) GDPlatformMotion_grounded);
    java_register_method("GDPlatformMotion", "markFootOrigin", (void*) GDPlatformMotion_markFootOrigin);
    java_register_method("GDPlatformMotion", "markFootOrigin(GDGameLayer|)", (void*) GDPlatformMotion_markFootOrigin);
    java_register_method("GDPlatformMotion", "markFootOrigin@2", (void*) GDPlatformMotion_markFootOrigin);
    java_register_method("GDPlatformMotion", "canJump", (void*) GDPlatformMotion_canJump);
    java_register_method("GDPlatformMotion", "canJump(GDGameLayer|)", (void*) GDPlatformMotion_canJump);
    java_register_method("GDPlatformMotion", "canJump@2", (void*) GDPlatformMotion_canJump);
    java_register_method("GDPlatformMotion", "allowJump", (void*) GDPlatformMotion_allowJump);
    java_register_method("GDPlatformMotion", "allowJump(GDGameLayer|)", (void*) GDPlatformMotion_allowJump);
    java_register_method("GDPlatformMotion", "allowJump@2", (void*) GDPlatformMotion_allowJump);
    java_register_method("GDPlatformMotion", "jumpSpeed", (void*) GDPlatformMotion_jumpSpeed2);
    java_register_method("GDPlatformMotion", "jumpSpeed(GDGameLayer|)", (void*) GDPlatformMotion_jumpSpeed2);
    java_register_method("GDPlatformMotion", "jumpSpeed@2", (void*) GDPlatformMotion_jumpSpeed2);
    java_register_method("GDPlatformMotion", "configureEvaluator", (void*) GDPlatformMotion_configureEvaluator);
    java_register_method("GDPlatformMotion", "configureEvaluator(BasicArrayList|double|double|double|double|double|)", (void*) GDPlatformMotion_configureEvaluator);
    java_register_method("GDPlatformMotion", "configureEvaluator@7", (void*) GDPlatformMotion_configureEvaluator);
    java_register_method("GDPlatformMotion", "gravity", (void*) GDPlatformMotion_gravity2);
    java_register_method("GDPlatformMotion", "gravity(GDGameLayer|)", (void*) GDPlatformMotion_gravity2);
    java_register_method("GDPlatformMotion", "gravity@2", (void*) GDPlatformMotion_gravity2);
    java_register_method("GDPlatformMotion", "maxFall", (void*) GDPlatformMotion_maxFall2);
    java_register_method("GDPlatformMotion", "maxFall(GDGameLayer|)", (void*) GDPlatformMotion_maxFall2);
    java_register_method("GDPlatformMotion", "maxFall@2", (void*) GDPlatformMotion_maxFall2);
    java_register_method("GDPlatformMotion", "sustain", (void*) GDPlatformMotion_sustain2);
    java_register_method("GDPlatformMotion", "sustain(GDGameLayer|)", (void*) GDPlatformMotion_sustain2);
    java_register_method("GDPlatformMotion", "sustain@2", (void*) GDPlatformMotion_sustain2);
    java_register_method("GDPlatformMotion", "gravity(GDGameLayer|double|)", (void*) GDPlatformMotion_gravity3);
    java_register_method("GDPlatformMotion", "gravity@3", (void*) GDPlatformMotion_gravity3);
    java_register_method("GDPlatformMotion", "maxFall(GDGameLayer|double|)", (void*) GDPlatformMotion_maxFall3);
    java_register_method("GDPlatformMotion", "maxFall@3", (void*) GDPlatformMotion_maxFall3);
    java_register_method("GDPlatformMotion", "sustain(GDGameLayer|double|)", (void*) GDPlatformMotion_sustain3);
    java_register_method("GDPlatformMotion", "sustain@3", (void*) GDPlatformMotion_sustain3);
    java_register_method("GDPlatformMotion", "jumpHeight", (void*) GDPlatformMotion_jumpHeight);
    java_register_method("GDPlatformMotion", "jumpHeight(GDGameLayer|double|)", (void*) GDPlatformMotion_jumpHeight);
    java_register_method("GDPlatformMotion", "jumpHeight@3", (void*) GDPlatformMotion_jumpHeight);
    java_register_method("GDPlatformMotion", "drawJump", (void*) GDPlatformMotion_drawJump);
    java_register_method("GDPlatformMotion", "drawJump(GDGameLayer|GDPrimitiveDrawing|)", (void*) GDPlatformMotion_drawJump);
    java_register_method("GDPlatformMotion", "drawJump@3", (void*) GDPlatformMotion_drawJump);
    java_register_method("GDPlatformMotion", "evaluateJump", (void*) GDPlatformMotion_evaluateJump);
    java_register_method("GDPlatformMotion", "evaluateJump(GDGameLayer|String|double|double|)", (void*) GDPlatformMotion_evaluateJump);
    java_register_method("GDPlatformMotion", "evaluateJump@5", (void*) GDPlatformMotion_evaluateJump);
    java_register_method("GDPlatformMotion", "jumpSpeed(GDGameLayer|double|)", (void*) GDPlatformMotion_jumpSpeed3);
    java_register_method("GDPlatformMotion", "jumpSpeed@3", (void*) GDPlatformMotion_jumpSpeed3);
    java_register_method("GDPlatformMotion", "coyoteTime", (void*) GDPlatformMotion_coyoteTime);
    java_register_method("GDPlatformMotion", "coyoteTime(GDGameLayer|double|)", (void*) GDPlatformMotion_coyoteTime);
    java_register_method("GDPlatformMotion", "coyoteTime@3", (void*) GDPlatformMotion_coyoteTime);
    java_register_method("GDPlatformMotion", "canCoyoteJump", (void*) GDPlatformMotion_canCoyoteJump);
    java_register_method("GDPlatformMotion", "canCoyoteJump(GDGameLayer|)", (void*) GDPlatformMotion_canCoyoteJump);
    java_register_method("GDPlatformMotion", "canCoyoteJump@2", (void*) GDPlatformMotion_canCoyoteJump);
    java_register_method("GDPlatformMotion", "jumping", (void*) GDPlatformMotion_jumping);
    java_register_method("GDPlatformMotion", "jumping(GDGameLayer|)", (void*) GDPlatformMotion_jumping);
    java_register_method("GDPlatformMotion", "jumping@2", (void*) GDPlatformMotion_jumping);
    java_register_method("GDPlatformMotion", "hasBodies", (void*) GDPlatformMotion_hasBodies);
    java_register_method("GDPlatformMotion", "hasBodies()", (void*) GDPlatformMotion_hasBodies);
    java_register_method("GDPlatformMotion", "hasBodies@1", (void*) GDPlatformMotion_hasBodies);
    java_register_method("GDPlatformMotion", "usesLayerBounds", (void*) GDPlatformMotion_usesLayerBounds);
    java_register_method("GDPlatformMotion", "usesLayerBounds(GDGameLayer|)", (void*) GDPlatformMotion_usesLayerBounds);
    java_register_method("GDPlatformMotion", "usesLayerBounds@2", (void*) GDPlatformMotion_usesLayerBounds);
    java_register_method("GDPlatformMotion", "horizontalSpeed", (void*) GDPlatformMotion_horizontalSpeed);
    java_register_method("GDPlatformMotion", "horizontalSpeed(GDGameLayer|)", (void*) GDPlatformMotion_horizontalSpeed);
    java_register_method("GDPlatformMotion", "horizontalSpeed@2", (void*) GDPlatformMotion_horizontalSpeed);
    java_register_method("GDPlatformMotion", "moving", (void*) GDPlatformMotion_moving);
    java_register_method("GDPlatformMotion", "moving(GDGameLayer|)", (void*) GDPlatformMotion_moving);
    java_register_method("GDPlatformMotion", "moving@2", (void*) GDPlatformMotion_moving);
    java_register_method("GDPlatformMotion", "movingEvenALittle", (void*) GDPlatformMotion_movingEvenALittle);
    java_register_method("GDPlatformMotion", "movingEvenALittle(GDGameLayer|)", (void*) GDPlatformMotion_movingEvenALittle);
    java_register_method("GDPlatformMotion", "movingEvenALittle@2", (void*) GDPlatformMotion_movingEvenALittle);
    java_register_method("GDPlatformMotion", "setMaximumSpeed", (void*) GDPlatformMotion_setMaximumSpeed);
    java_register_method("GDPlatformMotion", "setMaximumSpeed(GDGameLayer|double|)", (void*) GDPlatformMotion_setMaximumSpeed);
    java_register_method("GDPlatformMotion", "setMaximumSpeed@3", (void*) GDPlatformMotion_setMaximumSpeed);
    java_register_method("GDPlatformMotion", "maximumSpeed", (void*) GDPlatformMotion_maximumSpeed);
    java_register_method("GDPlatformMotion", "maximumSpeed(GDGameLayer|)", (void*) GDPlatformMotion_maximumSpeed);
    java_register_method("GDPlatformMotion", "maximumSpeed@2", (void*) GDPlatformMotion_maximumSpeed);
    java_register_method("GDPlatformMotion", "ignoreControls", (void*) GDPlatformMotion_ignoreControls);
    java_register_method("GDPlatformMotion", "ignoreControls(GDGameLayer|boolean|)", (void*) GDPlatformMotion_ignoreControls);
    java_register_method("GDPlatformMotion", "ignoreControls@3", (void*) GDPlatformMotion_ignoreControls);
    java_register_method("GDPlatformMotion", "jumpThrough", (void*) GDPlatformMotion_jumpThrough);
    java_register_method("GDPlatformMotion", "jumpThrough(GDGameLayer|boolean|)", (void*) GDPlatformMotion_jumpThrough);
    java_register_method("GDPlatformMotion", "jumpThrough@3", (void*) GDPlatformMotion_jumpThrough);
    java_register_method("GDPlatformMotion", "active", (void*) GDPlatformMotion_active);
    java_register_method("GDPlatformMotion", "active(GDGameLayer|boolean|)", (void*) GDPlatformMotion_active);
    java_register_method("GDPlatformMotion", "active@3", (void*) GDPlatformMotion_active);
    java_register_method("GDPlatformMotion", "configureDive", (void*) GDPlatformMotion_configureDive);
    java_register_method("GDPlatformMotion", "configureDive(GDGameLayer|double|double|double|)", (void*) GDPlatformMotion_configureDive);
    java_register_method("GDPlatformMotion", "configureDive@5", (void*) GDPlatformMotion_configureDive);
    java_register_method("GDPlatformMotion", "configureDash", (void*) GDPlatformMotion_configureDash);
    java_register_method("GDPlatformMotion", "configureDash(GDGameLayer|double|double|double|double|double|double|)", (void*) GDPlatformMotion_configureDash);
    java_register_method("GDPlatformMotion", "configureDash@8", (void*) GDPlatformMotion_configureDash);
    java_register_method("GDPlatformMotion", "dash", (void*) GDPlatformMotion_dash);
    java_register_method("GDPlatformMotion", "dash(GDGameLayer|)", (void*) GDPlatformMotion_dash);
    java_register_method("GDPlatformMotion", "dash@2", (void*) GDPlatformMotion_dash);
    java_register_method("GDPlatformMotion", "dive", (void*) GDPlatformMotion_dive);
    java_register_method("GDPlatformMotion", "dive(GDGameLayer|)", (void*) GDPlatformMotion_dive);
    java_register_method("GDPlatformMotion", "dive@2", (void*) GDPlatformMotion_dive);
    java_register_method("GDPlatformMotion", "setJumpSustain", (void*) GDPlatformMotion_setJumpSustain);
    java_register_method("GDPlatformMotion", "setJumpSustain(GDGameLayer|double|)", (void*) GDPlatformMotion_setJumpSustain);
    java_register_method("GDPlatformMotion", "setJumpSustain@3", (void*) GDPlatformMotion_setJumpSustain);
    java_register_method("GDPlatformMotion", "mapControls", (void*) GDPlatformMotion_mapControls);
    java_register_method("GDPlatformMotion", "mapControls(GDGameLayer|String|String|String|String|String|)", (void*) GDPlatformMotion_mapControls);
    java_register_method("GDPlatformMotion", "mapControls@7", (void*) GDPlatformMotion_mapControls);
    java_register_method("GDPlatformMotion", "remappedControls", (void*) GDPlatformMotion_remappedControls);
    java_register_method("GDPlatformMotion", "remappedControls(GDGameLayer|GDInstructionState|boolean|)", (void*) GDPlatformMotion_remappedControls);
    java_register_method("GDPlatformMotion", "remappedControls@4", (void*) GDPlatformMotion_remappedControls);
    java_register_method("GDPlatformMotion", "defaultControls", (void*) GDPlatformMotion_defaultControls);
    java_register_method("GDPlatformMotion", "defaultControls(GDGameLayer|GDInstructionState|)", (void*) GDPlatformMotion_defaultControls);
    java_register_method("GDPlatformMotion", "defaultControls@3", (void*) GDPlatformMotion_defaultControls);
    java_register_method("GDPlatformMotion", "touchControls", (void*) GDPlatformMotion_touchControls);
    java_register_method("GDPlatformMotion", "touchControls(GDGameLayer|GDInstructionState|String|BasicArrayList|BasicArrayList|)", (void*) GDPlatformMotion_touchControls);
    java_register_method("GDPlatformMotion", "touchControls@6", (void*) GDPlatformMotion_touchControls);
    java_register_method("GDPlatformMotion", "control", (void*) GDPlatformMotion_control);
    java_register_method("GDPlatformMotion", "control(GDGameLayer|String|)", (void*) GDPlatformMotion_control);
    java_register_method("GDPlatformMotion", "control@3", (void*) GDPlatformMotion_control);
    java_register_method("GDPlatformMotion", "step", (void*) GDPlatformMotion_step);
    java_register_method("GDPlatformMotion", "step(GDGameLayer|long|double|double|double|double|double|double|)", (void*) GDPlatformMotion_step);
    java_register_method("GDPlatformMotion", "step@9", (void*) GDPlatformMotion_step);
    registered = true;
}

static void GDPlatformMotion_initFields(GDPlatformMotion* this) {
    J_S(J_SET(this->bodies, J_X(WeakHashMap_new())));
    J_S(J_SET(this->bounds, J_X(IdentityHashMap_new())));
    J_S(J_SET(this->surfaces, J_X(ArrayList_new())));
    J_S(J_SET(this->ladders, J_X(ArrayList_new())));
}

void GDPlatformMotion_init(GDPlatformMotion* this) {
    GDPlatformMotion_register();
    GDPlatformMotion_staticInit();
    GDPlatformMotion_initFields(this);
}

GDPlatformMotion* GDPlatformMotion_new(void) {
    GDPlatformMotion* this = JAVA_NEW(GDPlatformMotion);
    GDPlatformMotion_init(this);
    return this;
}


static GDPlatformMotion_Body* GDPlatformMotion_body(GDPlatformMotion* this, GDGameLayer* layer) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->bodies), layer)))) {
            J_S(WeakHashMap_put(J_F(this->bodies), layer, J_X(GDPlatformMotion_Body_new())));
        }
        return J_X(J_X(WeakHashMap_get(J_F(this->bodies), layer)));
}


void GDPlatformMotion_reset(GDPlatformMotion* this) {
        J_S(ArrayList_clear(J_F(this->surfaces)));
        J_S(ArrayList_clear(J_F(this->ladders)));
        J_S(WeakHashMap_clear(J_F(this->bodies)));
        J_S(IdentityHashMap_clear(J_F(this->bounds)));
}


void GDPlatformMotion_beginFrame(GDPlatformMotion* this) {
        J_S(ArrayList_clear(J_F(this->surfaces)));
        J_S(ArrayList_clear(J_F(this->ladders)));
}


void GDPlatformMotion_addLadders2(GDPlatformMotion* this, BasicArrayList* platforms) {
        J_S(ArrayList_add(J_F(this->ladders), platforms));
}


// Java overloaded method: C needs a different name
void GDPlatformMotion_addLadders3(GDPlatformMotion* this, BasicArrayList* platforms, int32_t* rectangles) {
        J_S(((typeof(&GDPlatformMotion_addLadders2)) java_virtual_method(this, "addLadders@2", "addLadders(BasicArrayList|)", (void*) &GDPlatformMotion_addLadders2))(this, platforms));
        J_S(IdentityHashMap_put(J_F(this->bounds), platforms, rectangles));
}


// throws Exception
void GDPlatformMotion_addJumpThroughTiles(GDPlatformMotion* this, BasicArrayList* platforms, int32_t* rectangles) {
        J_S(((typeof(&GDPlatformMotion_addSurfaces3)) java_virtual_method(this, "addSurfaces@3", "addSurfaces(BasicArrayList|int[]|)", (void*) &GDPlatformMotion_addSurfaces3))(this, platforms, rectangles));
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (platforms); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_S(((typeof(&GDPlatformMotion_jumpThrough)) java_virtual_method(this, "jumpThrough", "jumpThrough(GDGameLayer|boolean|)", (void*) &GDPlatformMotion_jumpThrough))(this, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (platforms); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))), true));
        }
}


bool GDPlatformMotion_onLadder(GDPlatformMotion* this, GDGameLayer* layer) {
        return J_X(J_L(J_X(GDPlatformMotion_body(this, layer))->climbing));
}


// throws Exception
static bool GDPlatformMotion_nearLadder(GDPlatformMotion* this, GDGameLayer* layer) {
        int32_t mid = J_X(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo1 + J_X(J_L(J_F(layer->gdObject)->width) / 2); })));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->ladders)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(BasicArrayList*, list, java_iterator_7 == nullptr ? J_F(((BasicArrayList**) java_iterable_7)[java_index_7]) : (BasicArrayList*) java_iterator_next(java_iterator_7));
            for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
                J_VAR(GDGameLayer*, ladder, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
                if (J_X(({ void* c23_receiver = (void*) (ladder); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                    continue;
                }
                if (J_X(IdentityHashMap_containsKey(J_F(this->bounds), list))) {
                    J_VAR(int32_t*, rectangles, J_X(IdentityHashMap_get(J_F(this->bounds), list)));
                    for (int32_t r = 0; J_X(r < J_X(java_array_length(rectangles))); r += 4) {
                        int32_t left = J_X(J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (ladder); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo2 + J_F((*JAVA_AT(rectangles, r))); })));
                        int32_t top = J_X(J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (ladder); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo3 + J_F((*JAVA_AT(rectangles, r + 1))); })));
                        if (J_X(J_X(J_X(mid >= left && J_X(mid < J_X(left + J_F((*JAVA_AT(rectangles, r + 2)))))) && J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); })) > top)) && J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); (bool) (jo4 < J_X(top + J_F((*JAVA_AT(rectangles, r + 3))))); })))) {
                            return true;
                        }
                    }
                    continue;
                }
                if (J_X(J_X(J_X(J_X(mid >= J_X(({ void* c23_receiver = (void*) (ladder); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))) && J_X(mid < J_X(({ void* c23_receiver = (void*) (ladder); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); })))) && J_X(({ auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); }))); (bool) (jo5 > J_X(({ void* c23_receiver = (void*) (ladder); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); }))) && J_X(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); (bool) (jo6 < J_X(({ void* c23_receiver = (void*) (ladder); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); }))); })))) {
                    return true;
                }
            }
            }
        }
        return false;
}


void GDPlatformMotion_addSurfaces2(GDPlatformMotion* this, BasicArrayList* platforms) {
        J_S(ArrayList_add(J_F(this->surfaces), platforms));
}


bool GDPlatformMotion_contains(GDPlatformMotion* this, GDGameLayer* target, int32_t x, int32_t y) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(IdentityHashMap_keySet(J_F(this->bounds)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(BasicArrayList*, list, java_iterator_7 == nullptr ? J_F(((BasicArrayList**) java_iterable_7)[java_index_7]) : (BasicArrayList*) java_iterator_next(java_iterator_7));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, target); })))) {
                continue;
            }
            J_VAR(int32_t*, rectangles, J_X(IdentityHashMap_get(J_F(this->bounds), list)));
            for (int32_t r = 0; J_X(r < J_X(java_array_length(rectangles))); r += 4) {
                int32_t left = J_X(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (target); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo1 + J_F((*JAVA_AT(rectangles, r))); })));
                int32_t top = J_X(J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (target); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo2 + J_F((*JAVA_AT(rectangles, r + 1))); })));
                if (J_X(J_X(J_X(x >= left && J_X(x < J_X(left + J_F((*JAVA_AT(rectangles, r + 2)))))) && y >= top) && J_X(y < J_X(top + J_F((*JAVA_AT(rectangles, r + 3))))))) {
                    return true;
                }
            }
            return false;
            }
        }
        return J_X(J_X(J_X(J_X(J_X(x >= J_X(({ void* c23_receiver = (void*) (target); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))) && J_X(x < J_X(({ void* c23_receiver = (void*) (target); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); })))) && J_X(y >= J_X(({ void* c23_receiver = (void*) (target); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })))) && J_X(y < J_X(({ void* c23_receiver = (void*) (target); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); })))));
}


// Java overloaded method: C needs a different name
void GDPlatformMotion_addSurfaces3(GDPlatformMotion* this, BasicArrayList* platforms, int32_t* rectangles) {
        J_S(((typeof(&GDPlatformMotion_addSurfaces2)) java_virtual_method(this, "addSurfaces@2", "addSurfaces(BasicArrayList|)", (void*) &GDPlatformMotion_addSurfaces2))(this, platforms));
        J_S(IdentityHashMap_put(J_F(this->bounds), platforms, rectangles));
}


bool GDPlatformMotion_falling(GDPlatformMotion* this, GDGameLayer* layer) {
        return J_X(J_X(J_L(J_X(GDPlatformMotion_body(this, layer))->vy) > 0));
}


bool GDPlatformMotion_grounded(GDPlatformMotion* this, GDGameLayer* layer) {
        return J_X(J_L(J_X(GDPlatformMotion_body(this, layer))->grounded));
}


void GDPlatformMotion_markFootOrigin(GDPlatformMotion* this, GDGameLayer* layer) {
        J_S(J_SET(J_X(GDPlatformMotion_body(this, layer))->footOrigin, true));
}


bool GDPlatformMotion_canJump(GDPlatformMotion* this, GDGameLayer* layer) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        return J_X(J_X(J_X(!J_F(body->paused)) && (J_X(J_F(body->canJump) || J_X(J_F(body->remainingMillis) > 0)))));
}


void GDPlatformMotion_allowJump(GDPlatformMotion* this, GDGameLayer* layer) {
        J_S(J_SET(J_X(GDPlatformMotion_body(this, layer))->canJump, true));
}


double GDPlatformMotion_jumpSpeed2(GDPlatformMotion* this, GDGameLayer* layer) {
        return J_X(J_L(J_X(GDPlatformMotion_body(this, layer))->jumpSpeed));
}


// throws Exception
void GDPlatformMotion_configureEvaluator(GDPlatformMotion* this, BasicArrayList* characters, double gravity, double maxFall, double maxSpeed, double sustain, double height) {
        for (int32_t index = 0; J_X(index < J_X(({ void* c23_receiver = (void*) (characters); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); index++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (characters); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
            J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
            if (J_F(body->evaluator)) {
                continue;
            }
            J_S(J_SET(body->evaluator, true));
            J_S(J_SET(body->gravity, gravity));
            J_S(J_SET(body->maxFall, maxFall));
            J_S(J_SET(body->maxSpeed, maxSpeed));
            J_S(((typeof(&GDPlatformMotion_setJumpSustain)) java_virtual_method(this, "setJumpSustain", "setJumpSustain(GDGameLayer|double|)", (void*) &GDPlatformMotion_setJumpSustain))(this, layer, sustain));
            J_S(((typeof(&GDPlatformMotion_jumpHeight)) java_virtual_method(this, "jumpHeight", "jumpHeight(GDGameLayer|double|)", (void*) &GDPlatformMotion_jumpHeight))(this, layer, height));
        }
}


double GDPlatformMotion_gravity2(GDPlatformMotion* this, GDGameLayer* layer) {
        return J_X(J_L(J_X(GDPlatformMotion_body(this, layer))->gravity));
}


double GDPlatformMotion_maxFall2(GDPlatformMotion* this, GDGameLayer* layer) {
        return J_X(J_L(J_X(GDPlatformMotion_body(this, layer))->maxFall));
}


double GDPlatformMotion_sustain2(GDPlatformMotion* this, GDGameLayer* layer) {
        return J_X(J_L(J_X(GDPlatformMotion_body(this, layer))->sustainDuration));
}


// Java overloaded method: C needs a different name
void GDPlatformMotion_gravity3(GDPlatformMotion* this, GDGameLayer* layer, double value) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        J_S(J_SET(body->gravity, J_X(JAVA_MAX(0, value))));
        J_S(J_SET(body->customGravity, true));
}


// Java overloaded method: C needs a different name
void GDPlatformMotion_maxFall3(GDPlatformMotion* this, GDGameLayer* layer, double value) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        J_S(J_SET(body->maxFall, J_X(JAVA_MAX(0, value))));
        J_S(J_SET(body->customMaxFall, true));
}


// Java overloaded method: C needs a different name
void GDPlatformMotion_sustain3(GDPlatformMotion* this, GDGameLayer* layer, double value) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        J_S(J_SET(body->sustainDuration, J_X(JAVA_MAX(0, value))));
        J_S(J_SET(body->customSustain, true));
}


void GDPlatformMotion_jumpHeight(GDPlatformMotion* this, GDGameLayer* layer, double height) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        J_S(((typeof(&GDPlatformMotion_jumpSpeed3)) java_virtual_method(this, "jumpSpeed@3", "jumpSpeed(GDGameLayer|double|)", (void*) &GDPlatformMotion_jumpSpeed3))(this, layer, J_X(GDPlatformerTrajectory_speedForHeight(height, J_F(body->sustainDuration), J_F(body->gravity), J_F(body->maxFall)))));
}


void GDPlatformMotion_drawJump(GDPlatformMotion* this, GDGameLayer* layer, GDPrimitiveDrawing* painter) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        int32_t frequency = 30;
        int32_t samples = 3 * frequency;
        J_VAR(int32_t*, x, J_X(JAVA_ARRAY_NEW(int32_t, samples)));
        J_VAR(int32_t*, held, J_X(JAVA_ARRAY_NEW(int32_t, samples)));
        J_VAR(int32_t*, released, J_X(JAVA_ARRAY_NEW(int32_t, samples)));
        double speed = J_X(J_X(((typeof(&GDPlatformMotion_maximumSpeed)) java_virtual_method(this, "maximumSpeed", "maximumSpeed(GDGameLayer|)", (void*) &GDPlatformMotion_maximumSpeed))(this, layer)));
        for (int32_t index = 0; index < samples; index++) {
            double time = ((double) index) / ((double) frequency);
            J_S(J_SET((*JAVA_AT(x, index)), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(speed * time))))));
            J_S(J_SET((*JAVA_AT(held, index)), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(GDPlatformerTrajectory_jumpY(time, J_F(body->sustainDuration), J_F(body->jumpSpeed), J_F(body->gravity), J_F(body->maxFall)))))))));
            J_S(J_SET((*JAVA_AT(released, index)), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(GDPlatformerTrajectory_jumpY(time, 0, J_F(body->jumpSpeed), J_F(body->gravity), J_F(body->maxFall)))))))));
        }
        J_S(({ void* c23_receiver = (void*) (painter); ((typeof(&GDPrimitiveDrawing_drawBand)) java_virtual_method(c23_receiver, "drawBand", "drawBand(int[]|int[]|int[]|)", (void*) &GDPrimitiveDrawing_drawBand))(c23_receiver, x, held, released); }));
}


double GDPlatformMotion_evaluateJump(GDPlatformMotion* this, GDGameLayer* layer, const char* property, double value, double sustain) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        double speed = J_X(J_F(body->jumpSpeed));
        if (J_X(java_string_equals(property, "JumpY"))) {
            return J_X(J_X(GDPlatformerTrajectory_jumpY(value, sustain, speed, J_F(body->gravity), J_F(body->maxFall))));
        }
        if (J_X(J_X(java_string_equals(property, "JumpPeakTime")) || J_X(java_string_equals(property, "JumpPeakY")))) {
            double peak = J_X(J_X(GDPlatformerTrajectory_peakTime(sustain, speed, J_F(body->gravity), J_F(body->maxFall))));
            return J_X(J_X((J_X(java_string_equals(property, "JumpPeakTime")) ? peak : J_X(GDPlatformerTrajectory_jumpY(peak, sustain, speed, J_F(body->gravity), J_F(body->maxFall))))));
        }
        return J_X(J_X(GDPlatformerTrajectory_crossingTime(value, J_X(((bool) (java_string_equals(property, "JumpDownTime")))), sustain, speed, J_F(body->gravity), J_F(body->maxFall))));
}


// Java overloaded method: C needs a different name
void GDPlatformMotion_jumpSpeed3(GDPlatformMotion* this, GDGameLayer* layer, double value) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        J_S(J_SET(body->jumpSpeed, J_X(JAVA_MAX(0, value))));
        J_S(J_SET(body->customJumpSpeed, true));
}


void GDPlatformMotion_coyoteTime(GDPlatformMotion* this, GDGameLayer* layer, double seconds) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        if (J_F(body->initialStep)) {
            J_S(J_SET(body->canJump, false));
        }
        J_S(J_SET(body->graceMillis, J_X(JAVA_MAX(0LL, J_X(JAVA_ROUND(seconds * 1000.0))))));
}


bool GDPlatformMotion_canCoyoteJump(GDPlatformMotion* this, GDGameLayer* layer) {
        return J_X(J_X(J_L(J_X(GDPlatformMotion_body(this, layer))->remainingMillis) > 0));
}


bool GDPlatformMotion_jumping(GDPlatformMotion* this, GDGameLayer* layer) {
        return J_X(J_X(J_X(!J_X(((typeof(&GDPlatformMotion_onLadder)) java_virtual_method(this, "onLadder", "onLadder(GDGameLayer|)", (void*) &GDPlatformMotion_onLadder))(this, layer))) && J_X(J_L(J_X(GDPlatformMotion_body(this, layer))->vy) < 0)));
}


bool GDPlatformMotion_hasBodies(GDPlatformMotion* this) {
        return J_X(J_X(!J_X(WeakHashMap_isEmpty(J_F(this->bodies)))));
}


bool GDPlatformMotion_usesLayerBounds(GDPlatformMotion* this, GDGameLayer* layer) {
        return J_X(J_X(J_X(WeakHashMap_containsKey(J_F(this->bodies), layer)) && J_X(J_L(J_X(GDPlatformMotion_body(this, layer))->maxSpeed) > 0)));
}


double GDPlatformMotion_horizontalSpeed(GDPlatformMotion* this, GDGameLayer* layer) {
        return J_X(J_L(J_X(GDPlatformMotion_body(this, layer))->vx));
}


bool GDPlatformMotion_moving(GDPlatformMotion* this, GDGameLayer* layer) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        return J_X(J_X(J_X(J_X(J_F(body->vx) != 0) || J_X(J_F(body->vy) != 0)) || J_X(J_F(body->move) != 0)));
}


bool GDPlatformMotion_movingEvenALittle(GDPlatformMotion* this, GDGameLayer* layer) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        return J_X(J_X(J_X(J_F(body->vx) != 0) || J_X(J_F(body->vy) != 0)));
}


void GDPlatformMotion_setMaximumSpeed(GDPlatformMotion* this, GDGameLayer* layer, double value) {
        J_S(J_SET(J_X(GDPlatformMotion_body(this, layer))->speedLimit, J_X(JAVA_MAX(0, value))));
}


double GDPlatformMotion_maximumSpeed(GDPlatformMotion* this, GDGameLayer* layer) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        return J_X(J_X((J_X(J_F(body->speedLimit) >= 0) ? J_F(body->speedLimit) : J_F(body->maxSpeed))));
}


void GDPlatformMotion_ignoreControls(GDPlatformMotion* this, GDGameLayer* layer, bool ignore) {
        J_S(J_SET(J_X(GDPlatformMotion_body(this, layer))->ignoreControls, ignore));
}


void GDPlatformMotion_jumpThrough(GDPlatformMotion* this, GDGameLayer* layer, bool jumpThrough) {
        J_S(({ auto jo1 = J_X(J_X(GDPlatformMotion_body(this, layer))); J_SET(jo1->jumpThrough, jumpThrough); }));
}


void GDPlatformMotion_active(GDPlatformMotion* this, GDGameLayer* layer, bool active) {
        J_S(J_SET(J_X(GDPlatformMotion_body(this, layer))->paused, !active));
}


void GDPlatformMotion_configureDive(GDPlatformMotion* this, GDGameLayer* layer, double speed, double gravity, double limit) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        J_S(J_SET(body->diveSpeed, speed));
        J_S(J_SET(body->diveGravity, gravity));
        J_S(J_SET(body->diveLimit, limit));
}


void GDPlatformMotion_configureDash(GDPlatformMotion* this, GDGameLayer* layer, double initial, double acceleration, double maximum, double gravity, double minimumTime, double maximumTime) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        J_S(J_SET(body->dashInitial, initial));
        J_S(J_SET(body->dashAcceleration, acceleration));
        J_S(J_SET(body->dashMax, maximum));
        J_S(J_SET(body->dashGravity, gravity));
        J_S(J_SET(body->minDuration, minimumTime));
        J_S(J_SET(body->maxDuration, maximumTime));
}


void GDPlatformMotion_dash(GDPlatformMotion* this, GDGameLayer* layer) {
        J_S(J_SET(J_X(GDPlatformMotion_body(this, layer))->dashHeld, true));
}


void GDPlatformMotion_dive(GDPlatformMotion* this, GDGameLayer* layer) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        if (J_X(J_X(J_X(J_X(!J_F(body->paused)) && J_X(!J_F(body->grounded))) && J_X(!J_F(body->diving))) && J_X(J_F(body->vy) != 0))) {
            J_S(J_SET(body->requestDive, true));
        }
}


void GDPlatformMotion_setJumpSustain(GDPlatformMotion* this, GDGameLayer* layer, double seconds) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        if (J_X(!J_F(body->customSustain))) {
            J_S(J_SET(body->sustainDuration, J_X(JAVA_MAX(0, seconds))));
        }
}


void GDPlatformMotion_mapControls(GDPlatformMotion* this, GDGameLayer* layer, const char* up, const char* left, const char* down, const char* right, const char* jump) {
        J_S(({ auto jo1 = J_X(J_X(GDPlatformMotion_body(this, layer))); J_SET(jo1->controls, J_X(((const char**) JAVA_ARRAY_FROM(const char*, 5, (const char*[]){ up, left, down, right, jump })))); }));
}


void GDPlatformMotion_remappedControls(GDPlatformMotion* this, GDGameLayer* layer, GDInstructionState* state, bool defaults) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        if (J_X(J_X(java_array_length(J_F(body->controls))) == 0)) {
            if (defaults) {
                J_S(((typeof(&GDPlatformMotion_defaultControls)) java_virtual_method(this, "defaultControls", "defaultControls(GDGameLayer|GDInstructionState|)", (void*) &GDPlatformMotion_defaultControls))(this, layer, state));
            }
            return;
        }
        if (J_X(J_F(body->ignoreControls) || J_F(body->paused))) {
            return;
        }
        if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, J_L((*JAVA_AT(J_F(body->controls), 0)))); }))) {
            J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Up"));
        }
        if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, J_L((*JAVA_AT(J_F(body->controls), 1)))); }))) {
            J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Left"));
        }
        if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, J_L((*JAVA_AT(J_F(body->controls), 2)))); }))) {
            J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Down"));
        }
        if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, J_L((*JAVA_AT(J_F(body->controls), 3)))); }))) {
            J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Right"));
        }
        J_S(J_SET(body->jumpHeld, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, J_L((*JAVA_AT(J_F(body->controls), 4)))); }))));
        if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, J_L((*JAVA_AT(J_F(body->controls), 4)))); }))) {
            J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Jump"));
        }
}


void GDPlatformMotion_defaultControls(GDPlatformMotion* this, GDGameLayer* layer, GDInstructionState* state) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        if (J_X(J_F(body->ignoreControls) || J_F(body->paused))) {
            return;
        }
        if (J_X(!J_X(ArrayList_isEmpty(J_F(this->ladders))))) {
            if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Up"); }))) {
                J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Up"));
            }
            if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Down"); }))) {
                J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Down"));
            }
        }
        if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Left"); }))) {
            J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Left"));
        }
        if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Right"); }))) {
            J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Right"));
        }
        J_S(J_SET(body->jumpHeld, J_X(J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Space"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Up"); }))) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "LShift"); })))));
        if (J_X(J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Space"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Up"); }))) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "LShift"); })))) {
            J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Jump"));
        }
}


void GDPlatformMotion_touchControls(GDPlatformMotion* this, GDGameLayer* layer, GDInstructionState* state, const char* mapper, BasicArrayList* sticks, BasicArrayList* buttons) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        if (J_X(J_F(body->paused) || J_X(!J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_enabled)) java_virtual_method(c23_receiver, "enabled", "enabled(GDGameLayer|String|)", (void*) &GDInstructionState_enabled))(c23_receiver, layer, mapper); }))))) {
            J_S(J_SET(body->touchJumpHeld, false));
            return;
        }
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (sticks); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, stick, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (sticks); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_joystick)) java_virtual_method(c23_receiver, "joystick", "joystick(GDGameLayer|boolean|)", (void*) &GDInstructionState_joystick))(c23_receiver, stick, false); })) <= 0.2)) {
                continue;
            }
            double direction = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_joystick)) java_virtual_method(c23_receiver, "joystick", "joystick(GDGameLayer|boolean|)", (void*) &GDInstructionState_joystick))(c23_receiver, stick, true); })));
            double angle = J_X(J_X(JAVA_ABS(direction)));
            if (angle < 67.5) {
                J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Right"));
            }
            if (angle > 112.5) {
                J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Left"));
            }
            if (J_X(J_X(J_X(!J_X(ArrayList_isEmpty(J_F(this->ladders)))) && angle > 22.5) && angle < 157.5)) {
                J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, (direction < 0.0 ? "Up" : "Down")));
            }
            break;
        }
        bool pressed = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_pressingAny)) java_virtual_method(c23_receiver, "pressingAny", "pressingAny(BasicArrayList|)", (void*) &GDInstructionState_pressingAny))(c23_receiver, buttons); })));
        if (J_X(pressed && J_X(!J_F(body->touchJumpHeld)))) {
            J_S(((typeof(&GDPlatformMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDPlatformMotion_control))(this, layer, "Jump"));
        }
        J_S(J_SET(body->touchJumpHeld, pressed));
        body->jumpHeld |= pressed;
}


void GDPlatformMotion_control(GDPlatformMotion* this, GDGameLayer* layer, const char* command) {
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        if (J_X(java_string_equalsIgnoreCase("Jump", command))) {
            J_S(J_SET(body->jump, true));
            J_S(J_SET(body->jumpHeld, true));
        }
        if (J_X(java_string_equalsIgnoreCase("Ladder", command))) {
            J_S(J_SET(body->grabLadder, true));
        }
        if (J_X(java_string_equalsIgnoreCase("Up", command))) {
            J_S(J_SET(body->climb, -1));
        }
        if (J_X(java_string_equalsIgnoreCase("Down", command))) {
            J_S(J_SET(body->climb, 1));
        }
        if (J_X(java_string_equalsIgnoreCase("Right", command))) {
            body->move++;
        }
        if (J_X(java_string_equalsIgnoreCase("Left", command))) {
            body->move--;
        }
}


// throws Exception
void GDPlatformMotion_step(GDPlatformMotion* this, GDGameLayer* layer, int64_t elapsed, double gravity, double maxFall, double jump, double maxSpeed, double acceleration, double deceleration) {
        if (J_X(elapsed <= 0LL || J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
            return;
        }
        J_VAR(GDPlatformMotion_Body*, body, J_X(GDPlatformMotion_body(this, layer)));
        if (J_X(!J_F(body->customJumpSpeed))) {
            J_S(J_SET(body->jumpSpeed, jump));
        }
        if (J_X(!J_F(body->customGravity))) {
            J_S(J_SET(body->gravity, gravity));
        }
        if (J_X(!J_F(body->customMaxFall))) {
            J_S(J_SET(body->maxFall, maxFall));
        }
        if (J_F(body->paused)) {
            return;
        }
        J_S(J_SET(body->maxSpeed, maxSpeed));
        double limit = J_X(J_X(((typeof(&GDPlatformMotion_maximumSpeed)) java_virtual_method(this, "maximumSpeed", "maximumSpeed(GDGameLayer|)", (void*) &GDPlatformMotion_maximumSpeed))(this, layer)));
        double seconds = J_X(J_X(J_X(JAVA_MIN(elapsed, 100LL)) / 1000.0));
        if (J_X(J_F(body->remainingMillis) > 0)) {
            J_S(J_SET(body->remainingMillis, J_X(JAVA_MAX(0LL, J_X(J_F(body->remainingMillis) - elapsed)))));
        }
        bool ladder = J_X(J_X((J_X(J_X(!J_X(ArrayList_isEmpty(J_F(this->ladders)))) && (J_X(J_X(J_F(body->climbing) || J_F(body->grabLadder)) || J_X(J_F(body->climb) != 0))))) && J_X(GDPlatformMotion_nearLadder(this, layer))));
        J_S(J_SET(body->climbing, J_X(ladder && (J_X(J_X(!J_F(body->jump)) || J_X(J_F(body->climb) != 0))))));
        J_S(J_SET(body->grabLadder, false));
        if (J_F(body->climbing)) {
            J_S(J_SET(body->jump, false));
            J_S(J_SET(body->canJump, true));
            J_S(J_SET(body->sustainLeft, 0));
        }
        bool takingOff = J_X(J_X((J_X(J_F(body->canJump) || J_X(J_F(body->remainingMillis) > 0))) && J_F(body->jump)));
        if (takingOff) {
            J_S(J_SET(body->remainingMillis, 0));
            J_S(J_SET(body->vy, J_X(-J_F(body->jumpSpeed))));
            if (J_F(body->evaluator)) {
                J_S(J_SET(body->flightTime, 0));
                J_S(J_SET(body->flightSpeed, J_F(body->jumpSpeed)));
                J_S(J_SET(body->flightSustain, J_F(body->sustainDuration)));
            }
            J_S(J_SET(body->sustainLeft, J_F(body->sustainDuration)));
            J_S(J_SET(body->canJump, false));
        }
        J_S(J_SET(body->jump, false));
        if (J_X(J_X(!J_F(body->dashing)) && J_X(J_F(body->move) != 0))) {
            J_S(J_SET(body->facing, J_X((J_X(J_F(body->move) < 0) ? -1 : 1))));
        }
        if (J_X(J_X(J_F(body->dashHeld) && J_F(body->dashReady)) && J_X(J_F(body->maxDuration) > 0))) {
            J_S(J_SET(body->dashReady, false));
            J_S(J_SET(body->dashing, true));
            J_S(J_SET(body->dashTime, 0));
            J_S(J_SET(body->vx, J_X(J_F(body->facing) * J_F(body->dashInitial))));
            J_S(J_SET(body->vy, 0));
            J_S(J_SET(body->remainderY, 0));
        }
        if (J_X(J_F(body->dashing) && (J_X(J_X(J_F(body->requestDive) || J_X(J_F(body->dashTime) >= J_F(body->maxDuration))) || (J_X(J_X(!J_F(body->dashHeld)) && J_X(J_F(body->dashTime) >= J_F(body->minDuration)))))))) {
            J_S(J_SET(body->dashing, false));
        }
        if (J_X(J_X(J_X(!J_F(body->dashHeld)) && J_F(body->grounded)) && J_X(!J_F(body->dashing)))) {
            J_S(J_SET(body->dashReady, true));
        }
        J_S(J_SET(body->dashHeld, false));
        if (J_F(body->dashing)) {
            J_S(body->dashTime = JAVA_NARROW(body->dashTime, body->dashTime + (seconds)));
            J_S(J_SET(body->vx, J_X(J_F(body->facing) * J_X(JAVA_MIN(J_F(body->dashMax), J_X(J_X(JAVA_ABS(J_F(body->vx))) + J_X(J_F(body->dashAcceleration) * seconds)))))));
        } else if (J_X(J_F(body->move) != 0)) {
            J_S(J_SET(body->vx, J_X(JAVA_MAX(-limit, J_X(JAVA_MIN(limit, J_X(J_F(body->vx) + J_X(J_X(J_X(java_math_signum(J_F(body->move))) * acceleration) * seconds))))))));
        } else {
            J_S(J_SET(body->vx, J_X(J_X(java_math_signum(J_F(body->vx))) * J_X(JAVA_MAX(0, J_X(J_X(JAVA_ABS(J_F(body->vx))) - deceleration * seconds))))));
        }
        J_S(J_SET(body->move, 0));
        if (J_X(J_F(body->requestDive) && J_X(J_F(body->diveLimit) > 0))) {
            J_S(J_SET(body->diving, true));
            J_S(J_SET(body->remainingMillis, 0));
            J_S(J_SET(body->canJump, false));
            J_S(J_SET(body->vy, J_F(body->diveSpeed)));
            J_S(J_SET(body->remainderY, 0));
        }
        J_S(J_SET(body->requestDive, false));
        if (J_X(J_X(!J_F(body->jumpHeld)) && J_F(body->evaluator))) {
            J_S(J_SET(body->flightSustain, J_X(JAVA_MIN(J_F(body->flightTime), J_F(body->flightSustain)))));
        }
        if (J_X(J_X(J_X(J_X(!J_F(body->jumpHeld)) || J_X(J_F(body->vy) >= 0)) || J_F(body->dashing)) || J_F(body->diving))) {
            J_S(J_SET(body->sustainLeft, 0));
        }
        J_S(J_SET(body->jumpHeld, false));
        double sustained = J_X(J_X(JAVA_MIN(seconds, J_F(body->sustainLeft))));
        J_S(body->sustainLeft = JAVA_NARROW(body->sustainLeft, body->sustainLeft - (sustained)));
        J_S(body->remainderX = JAVA_NARROW(body->remainderX, body->remainderX + (J_X(J_F(body->vx) * seconds))));
        if (J_X(J_X(J_X(J_X(J_F(body->evaluator) && J_X(J_F(body->flightSpeed) > 0)) && J_X(!J_F(body->diving))) && J_X(!J_F(body->dashing))) && J_X(!J_F(body->climbing)))) {
            double before = J_X(J_X(GDPlatformerTrajectory_jumpY(J_F(body->flightTime), J_F(body->flightSustain), J_F(body->flightSpeed), J_F(body->gravity), J_F(body->maxFall))));
            J_S(body->flightTime = JAVA_NARROW(body->flightTime, body->flightTime + (seconds)));
            double after = J_X(J_X(GDPlatformerTrajectory_jumpY(J_F(body->flightTime), J_F(body->flightSustain), J_F(body->flightSpeed), J_F(body->gravity), J_F(body->maxFall))));
            J_S(J_SET(body->vy, (after - before) / seconds));
            J_S(body->remainderY = JAVA_NARROW(body->remainderY, body->remainderY + (after - before)));
        } else {
            J_S(J_SET(body->flightSpeed, 0));
            J_S(J_SET(body->vy, J_X((J_F(body->diving) ? J_X(JAVA_MIN(J_F(body->diveLimit), J_X(J_F(body->vy) + J_X(J_F(body->diveGravity) * seconds)))) : J_X(JAVA_MIN(J_F(body->maxFall), J_X(J_F(body->vy) + J_X((J_X((J_F(body->dashing) ? J_F(body->dashGravity) : J_F(body->gravity)))) * (seconds - sustained)))))))));
            if (J_F(body->climbing)) {
                J_S(J_SET(body->vy, J_X(J_F(body->climb) * limit)));
            }
            J_S(body->remainderY = JAVA_NARROW(body->remainderY, body->remainderY + (J_X(J_F(body->vy) * seconds))));
        }
        J_S(J_SET(body->climb, 0));
        int32_t dx = J_X(J_X(JAVA_TO_INT32(J_F(body->remainderX))));
        int32_t dy = J_X(J_X(JAVA_TO_INT32(J_F(body->remainderY))));
        body->remainderX -= dx;
        body->remainderY -= dy;
        int32_t x = J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })) + dx));
        int32_t y = J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })) + dy));
        int32_t height = J_X(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); }))); jo1 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); })));
        bool wasGrounded = J_X(J_F(body->grounded));
        J_S(J_SET(body->grounded, false));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->surfaces)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(BasicArrayList*, platforms, java_iterator_7 == nullptr ? J_F(((BasicArrayList**) java_iterable_7)[java_index_7]) : (BasicArrayList*) java_iterator_next(java_iterator_7));
            J_VAR(int32_t*, fixed, J_X(Map_getOrDefault(J_F(this->bounds), platforms, J_LS(GDPlatformMotion_staticInit(), GDPlatformMotion_WHOLE_OBJECT))));
            for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (platforms); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
                J_VAR(GDGameLayer*, platform, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (platforms); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
                if (J_X(platform == layer || J_X(({ void* c23_receiver = (void*) (platform); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                    continue;
                }
                bool field = J_X(J_X(J_F(platform->field) != J_LS(GDMarchingField_staticInit(), GDMarchingField_EMPTY)));
                bool grid = J_X(J_X(J_F(platform->grid) != J_LS(GDMutableGrid_staticInit(), GDMutableGrid_EMPTY)));
                J_VAR(int32_t*, rectangles, J_X((field ? J_X(({ void* c23_receiver = (void*) (J_F(platform->field)); ((typeof(&GDMarchingField_hitboxes)) java_virtual_method(c23_receiver, "hitboxes", "hitboxes()", (void*) &GDMarchingField_hitboxes))(c23_receiver); })) : J_X((grid ? J_L(J_F(platform->grid)->bounds) : fixed)))));
                bool whole = J_X(J_X(J_X(java_array_length(rectangles)) == 0));
                if ((field || grid) && whole) {
                    continue;
                }
                for (int32_t r = 0; J_X(r < J_X(JAVA_MAX(4, J_X(java_array_length(rectangles))))); r += 4) {
                    int32_t left = J_X(J_X(({ auto jo2 = J_X((J_X((field ? 0 : J_X(({ void* c23_receiver = (void*) (platform); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })))))); jo2 + (J_X((whole ? 0 : J_F((*JAVA_AT(rectangles, r)))))); })));
                    int32_t right = J_X(J_X((whole ? J_X(({ void* c23_receiver = (void*) (platform); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); })) : J_X(left + J_F((*JAVA_AT(rectangles, r + 2)))))));
                    if (J_X(x >= right || J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); })) + dx) <= left))) {
                        continue;
                    }
                    int32_t top = J_X(J_X(({ auto jo3 = J_X((J_X((field ? 0 : J_X(({ void* c23_receiver = (void*) (platform); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })))))); jo3 + (J_X((whole ? 0 : J_F((*JAVA_AT(rectangles, r + 1)))))); })));
                    int32_t bottom = J_X(J_X((whole ? J_X(({ void* c23_receiver = (void*) (platform); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); })) : J_X(top + J_F((*JAVA_AT(rectangles, r + 3)))))));
                    bool footAtTop = J_X(J_X(J_X(J_F(body->initialStep) && J_F(body->footOrigin)) && J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })) == top)));
                    bool startsOnFloor = J_X(J_X(J_X(J_X((J_X(J_F(body->initialStep) || grid)) && J_X(!J_L(J_X(GDPlatformMotion_body(this, platform))->jumpThrough))) && (J_X(footAtTop || J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })) + height / 2) <= top)))) && J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); })) > top)));
                    if (J_X(J_X(J_X(J_F(body->vy) >= 0) && (J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getY2)) java_virtual_method(c23_receiver, "getY2", "getY2()", (void*) &AllBinaryLayer_getY2))(c23_receiver); })) <= top) || startsOnFloor))) && y + height >= top)) {
                        y = top - height;
                        J_S(J_SET(body->flightSpeed, 0));
                        J_S(J_SET(body->grounded, true));
                        J_S(J_SET(body->diving, false));
                        J_S(J_SET(body->canJump, true));
                        J_S(J_SET(body->vy, 0));
                        J_S(J_SET(body->remainderY, 0));
                    } else if (J_X(J_X(J_X(J_X(!J_L(J_X(GDPlatformMotion_body(this, platform))->jumpThrough)) && J_X(J_F(body->vy) < 0)) && J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })) >= bottom)) && y <= bottom)) {
                        y = bottom;
                        J_S(J_SET(body->flightSpeed, 0));
                        J_S(J_SET(body->vy, 0));
                        J_S(J_SET(body->remainderY, 0));
                    }
                }
            }
            }
        }
        if (J_F(body->grounded)) {
            J_S(J_SET(body->remainingMillis, 0));
        } else if (J_X(wasGrounded && !takingOff && J_X(J_F(body->graceMillis) >= 0))) {
            J_S(J_SET(body->canJump, false));
            J_S(J_SET(body->remainingMillis, J_F(body->graceMillis)));
        }
        J_S(J_SET(body->initialStep, false));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, x, y, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, elapsed); }));
}


JAVA_REFS_OF(GDPlatformMotion_Body, nullptr, JAVA_FIELD_OFFSET(GDPlatformMotion_Body, controls), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, vx), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, vy), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, remainderX), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, remainderY), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, grounded), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, footOrigin), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, graceMillis), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, remainingMillis), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, initialStep), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, paused), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, canJump), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, jump), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, jumpHeld), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, touchJumpHeld), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, jumpSpeed), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, customJumpSpeed), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, evaluator), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, customSustain), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, gravity), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, maxFall), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, customGravity), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, customMaxFall), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, flightTime), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, flightSpeed), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, flightSustain), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, sustainLeft), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, sustainDuration), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, diving), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, requestDive), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, dashHeld), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, dashing), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, dashReady), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, facing), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, dashTime), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, dashInitial), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, dashAcceleration), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, dashMax), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, dashGravity), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, minDuration), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, maxDuration), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, diveSpeed), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, diveGravity), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, diveLimit), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, move), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, speedLimit), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, maxSpeed), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, ignoreControls), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, jumpThrough), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, climbing), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, grabLadder), JAVA_FIELD_OFFSET(GDPlatformMotion_Body, climb), -1);


static void GDPlatformMotion_Body_staticInitBody(void) {
}

void GDPlatformMotion_Body_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPlatformMotion$Body", GDPlatformMotion_Body_staticInitBody);
}

void GDPlatformMotion_Body_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPlatformMotion_Body", nullptr);
    java_register_class_name("GDPlatformMotion_Body", "org.allbinary.game.canvas.GDPlatformMotion$Body");
    java_register_method("GDPlatformMotion_Body", "<new>", (void*) GDPlatformMotion_Body_new);
    registered = true;
}

static void GDPlatformMotion_Body_initFields(GDPlatformMotion_Body* this) {
        J_S(J_SET(this->controls, J_X(JAVA_ARRAY_NEW(const char*, 0))));
        
        
        
        
        
        
        J_S(J_SET(this->graceMillis, ((int64_t) (-1))));
        
        J_S(J_SET(this->initialStep, true));
        
        J_S(J_SET(this->canJump, true));
        
        
        
        
        
        
        
        J_S(J_SET(this->gravity, 1000.0));
        J_S(J_SET(this->maxFall, 700.0));
        
        
        
        
        
        
        
        
        
        
        
        J_S(J_SET(this->dashReady, true));
        J_S(J_SET(this->facing, 1));
        
        
        
        
        
        
        
        
        
        
        
        J_S(J_SET(this->speedLimit, ((double) (-1))));
        
        
        
        
        
        
}

void GDPlatformMotion_Body_init(GDPlatformMotion_Body* this) {
    GDPlatformMotion_Body_register();
    GDPlatformMotion_Body_staticInit();
    GDPlatformMotion_Body_initFields(this);
}

GDPlatformMotion_Body* GDPlatformMotion_Body_new(void) {
    GDPlatformMotion_Body* this = JAVA_NEW(GDPlatformMotion_Body);
    GDPlatformMotion_Body_init(this);
    return this;
}

