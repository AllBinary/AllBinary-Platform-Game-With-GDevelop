// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDShadowClones.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif
#if __has_include("org/allbinary/game/canvas/IndexedAnimation.h")
#include "org/allbinary/game/canvas/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layer/IndexedAnimation.h")
#include "org/allbinary/game/layer/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/game/layout/IndexedAnimation.h")
#include "org/allbinary/game/layout/IndexedAnimation.h"
#endif
#if __has_include("org/allbinary/animation/IndexedAnimation.h")
#include "org/allbinary/animation/IndexedAnimation.h"
#endif


typedef struct GDShadowClones_Pose GDShadowClones_Pose;
struct GDShadowClones_Pose {
    int32_t x;
    int32_t y;
    int16_t angle;
    float scaleX;
    float scaleY;
    int32_t animation;
    int32_t frame;
};
extern const JavaRefs GDShadowClones_Pose_refs;


GDShadowClones_Pose* GDShadowClones_Pose_new(void);
void GDShadowClones_Pose_init(GDShadowClones_Pose* this);
#define GDShadowClones_Pose_new0 GDShadowClones_Pose_new
#define GDShadowClones_Pose_init0 GDShadowClones_Pose_init
    
void GDShadowClones_Pose_read(GDShadowClones_Pose* this, GDGameLayer* owner);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDShadowClones_Pose_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDShadowClones_Pose_register(void);

    
JAVA_REFS_OF(GDShadowClones, nullptr, JAVA_FIELD_OFFSET(GDShadowClones, owner), JAVA_FIELD_OFFSET(GDShadowClones, clones), JAVA_FIELD_OFFSET(GDShadowClones, history), JAVA_FIELD_OFFSET(GDShadowClones, head), -1);



static void GDShadowClones_trim(GDShadowClones* this, int32_t count);


static float GDShadowClones_scale(float value, double end, double ratio, bool copyScale, bool copyFlip);


static void GDShadowClones_staticInitBody(void) {
}

void GDShadowClones_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDShadowClones", GDShadowClones_staticInitBody);
}

void GDShadowClones_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDShadowClones", nullptr);
    java_register_class_name("GDShadowClones", "org.allbinary.game.canvas.GDShadowClones");
    java_register_method("GDShadowClones", "trim", (void*) GDShadowClones_trim);
    java_register_method("GDShadowClones", "trim(int|)", (void*) GDShadowClones_trim);
    java_register_method("GDShadowClones", "trim@2", (void*) GDShadowClones_trim);
    java_register_method("GDShadowClones", "expired", (void*) GDShadowClones_expired);
    java_register_method("GDShadowClones", "expired()", (void*) GDShadowClones_expired);
    java_register_method("GDShadowClones", "expired@1", (void*) GDShadowClones_expired);
    java_register_method("GDShadowClones", "animate", (void*) GDShadowClones_animate);
    java_register_method("GDShadowClones", "animate(GDInstructionState|GDExtensionObjectList|int|int|double|double|double|boolean|boolean|boolean|boolean|boolean|boolean|boolean|)", (void*) GDShadowClones_animate);
    java_register_method("GDShadowClones", "animate@15", (void*) GDShadowClones_animate);
    registered = true;
}

static void GDShadowClones_initFields(GDShadowClones* this) {
    
    J_S(J_SET(this->clones, J_X(ArrayList_new())));
    J_S(J_SET(this->history, J_X(ArrayList_new())));
    
}


void GDShadowClones_init(GDShadowClones* this, GDGameLayer* owner) {
    GDShadowClones_register();
    GDShadowClones_staticInit();
    GDShadowClones_initFields(this);
        J_S(J_SET(this->owner, owner));
}

GDShadowClones* GDShadowClones_new(GDGameLayer* owner) {
    GDShadowClones* this = JAVA_NEW(GDShadowClones);
    GDShadowClones_init(this, owner);
    return this;
}


// throws Exception
static void GDShadowClones_trim(GDShadowClones* this, int32_t count) {
        while (J_X(J_X(ArrayList_size(J_F(this->clones))) > count)) {
            J_VAR(GDGameLayer*, clone, J_X(ArrayList_remove(J_F(this->clones), J_X(J_X(ArrayList_size(J_F(this->clones))) - 1))));
            J_S(({ void* c23_receiver = (void*) (J_L(J_F(this->owner)->linkedGDGameLayerList)); ((typeof(&BasicArrayList_remove)) java_virtual_method(c23_receiver, "remove", "remove(Any|)", (void*) &BasicArrayList_remove))(c23_receiver, clone); }));
            J_S(({ void* c23_receiver = (void*) (J_F(clone->linkedGDGameLayerList)); ((typeof(&BasicArrayList_remove)) java_virtual_method(c23_receiver, "remove", "remove(Any|)", (void*) &BasicArrayList_remove))(c23_receiver, J_F(this->owner)); }));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (clone); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                J_S(({ void* c23_receiver = (void*) (clone); ((typeof(&GDGameLayer_setDestroyed)) java_virtual_method(c23_receiver, "setDestroyed", "setDestroyed(boolean|)", (void*) &GDGameLayer_setDestroyed))(c23_receiver, true); }));
            }
        }
}


// throws Exception
bool GDShadowClones_expired(GDShadowClones* this) {
        if (J_X(!J_X(({ void* c23_receiver = (void*) (J_F(this->owner)); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
            return false;
        }
        J_S(GDShadowClones_trim(this, 0));
        return true;
}


static float GDShadowClones_scale(float value, double end, double ratio, bool copyScale, bool copyFlip) {
    GDShadowClones_staticInit();
        double magnitude = J_X(J_X((end != 1.0 ? J_X(J_X(J_X(JAVA_ABS(value)) * (1.0 - ratio)) + end * ratio) : J_X((copyScale ? J_X(JAVA_ABS(value)) : 1)))));
        return ((float) ((copyFlip && value < 0.0f ? -magnitude : magnitude)));
}


// throws Exception
void GDShadowClones_animate(GDShadowClones* this, GDInstructionState* state, GDExtensionObjectList* factory, int32_t count, int32_t gap, double start, double end, double targetScale, bool scaleX, bool scaleY, bool angle, bool animation, bool frame, bool horizontal, bool vertical) {
        if (J_X(count < 0 || gap < 0 || J_X(J_X(((int64_t) count) * J_X(JAVA_MAX(gap, 1))) >= J_X((Integer_staticInit(), Integer_MAX_VALUE))))) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Invalid shadow history size")));
        }
        J_VAR(GDObject*, source, J_L(J_F(this->owner)->gdObject));
        int32_t size = count * gap + 1;
        if (J_X(J_X(ArrayList_size(J_F(this->history))) != size)) {
            J_S(ArrayList_clear(J_F(this->history)));
            J_S(J_SET(this->head, 0));
            for (int32_t i = 0; i < size; i++) {
                J_VAR(GDShadowClones_Pose*, initial, J_X(GDShadowClones_Pose_new()));
                J_S(({ void* c23_receiver = (void*) (initial); ((typeof(&GDShadowClones_Pose_read)) java_virtual_method(c23_receiver, "read", "read(GDGameLayer|)", (void*) &GDShadowClones_Pose_read))(c23_receiver, J_F(this->owner)); }));
                J_S(ArrayList_add(J_F(this->history), initial));
            }
        }
        J_S(JAVA_CALL(J_X(ArrayList_get(J_F(this->history), J_F(this->head))), read, J_F(this->owner)));
        J_S(GDShadowClones_trim(this, count));
        double lastOpacity = J_X(J_X(JAVA_MAX(end, (start - end) / ((double) (count + 1)))));
        double lastScale = J_X(J_X(JAVA_MAX(targetScale, 1.0 / ((double) (count + 1)))));
        for (int32_t i = 0; i < count; i++) {
            J_VAR(GDShadowClones_Pose*, pose, J_X(ArrayList_get(J_F(this->history), J_X(java_int32_remainder((J_X(J_X(J_F(this->head) + size) - (i + 1) * gap)), size)))));
            if (J_X(J_X(J_X(ArrayList_size(J_F(this->clones))) == i) || J_X(JAVA_CALL_AS(bool, J_X(ArrayList_get(J_F(this->clones), i)), "isDestroyed")))) {
                J_VAR(GDGameLayer*, next, J_X(({ void* c23_receiver = (void*) (factory); ((typeof(&GDExtensionObjectList_create)) java_virtual_method(c23_receiver, "create", "create(GDInstructionState|int|int|String|)", (void*) &GDExtensionObjectList_create))(c23_receiver, state, J_F(pose->x), J_F(pose->y), J_F(source->gdLayerName)); })));
                if (J_X(J_X(ArrayList_size(J_F(this->clones))) == i)) {
                    J_S(ArrayList_add(J_F(this->clones), next));
                } else {
                    J_S(({ auto jo1 = J_X(J_L(J_F(this->owner)->linkedGDGameLayerList)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&BasicArrayList_remove)) java_virtual_method(c23_receiver, "remove", "remove(Any|)", (void*) &BasicArrayList_remove))(c23_receiver, J_X(ArrayList_set(J_F(this->clones), i, next))); }); }));
                }
                J_S(({ void* c23_receiver = (void*) (J_L(J_F(this->owner)->linkedGDGameLayerList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, next); }));
                J_S(({ void* c23_receiver = (void*) (J_F(next->linkedGDGameLayerList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_F(this->owner)); }));
                J_S(J_SET(J_F(next->gdObject)->zOrder, J_X(J_F(source->zOrder) - 1)));
                J_S(({ void* c23_receiver = (void*) (next); ((typeof(&AllBinaryLayer_moveDXYZ)) java_virtual_method(c23_receiver, "moveDXYZ", "moveDXYZ(int|int|int|)", (void*) &AllBinaryLayer_moveDXYZ))(c23_receiver, 0, 0, J_X(({ auto jo2 = J_X(J_L(J_F(next->gdObject)->zOrder)); jo2 - J_X(({ void* c23_receiver = (void*) (next); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); })); }))); }));
                J_S(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_updateDepth)) java_virtual_method(c23_receiver, "updateDepth", "updateDepth(GDGameLayer|)", (void*) &GDInstructionState_updateDepth))(c23_receiver, next); }));
            }
            J_VAR(GDGameLayer*, clone, J_X(ArrayList_get(J_F(this->clones), i)));
            J_VAR(GDObject*, anyType, J_F(clone->gdObject));
            double ratio = (((double) i) + 1.0) / ((double) count);
            J_S(({ void* c23_receiver = (void*) (clone); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, J_F(pose->x), J_F(pose->y), J_F(anyType->zOrder)); }));
            J_S(J_SET(anyType->opacity, J_X(((float) (J_X(((double) J_F(source->opacity)) * (start * (1.0 - ratio) + lastOpacity * ratio)))))));
            J_S(J_SET(anyType->scaleX, J_X(GDShadowClones_scale(J_F(pose->scaleX), lastScale, ratio, scaleX, horizontal))));
            J_S(J_SET(anyType->scaleY, J_X(GDShadowClones_scale(J_F(pose->scaleY), lastScale, ratio, scaleY, vertical))));
            if (angle) {
                J_S(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_F(pose->angle), clone); }));
            }
            if (J_X(animation && J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_setAnimationByIndex)) java_virtual_method(c23_receiver, "setAnimationByIndex", "setAnimationByIndex(int|)", (void*) &GDObject_setAnimationByIndex))(c23_receiver, J_F(pose->animation)); })))) {
                J_S(({ void* c23_receiver = (void*) (clone); ((typeof(&GDGameLayer_resetAnimation)) java_virtual_method(c23_receiver, "resetAnimation", "resetAnimation()", (void*) &GDGameLayer_resetAnimation))(c23_receiver); }));
            }
            if (frame) {
                J_S(({ void* c23_receiver = (void*) (clone); ((typeof(&GDGameLayer_pauseAnimation)) java_virtual_method(c23_receiver, "pauseAnimation", "pauseAnimation()", (void*) &GDGameLayer_pauseAnimation))(c23_receiver); }));
                J_S(({ void* c23_receiver = (void*) (clone); ((typeof(&GDGameLayer_changeFrame)) java_virtual_method(c23_receiver, "changeFrame", "changeFrame(int|)", (void*) &GDGameLayer_changeFrame))(c23_receiver, J_F(pose->frame)); }));
            }
            J_S(({ void* c23_receiver = (void*) (clone); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
        }
        J_S(J_SET(this->head, J_X(java_int32_remainder((J_X(J_F(this->head) + 1)), size))));
}


JAVA_REFS_OF(GDShadowClones_Pose, nullptr, JAVA_FIELD_OFFSET(GDShadowClones_Pose, x), JAVA_FIELD_OFFSET(GDShadowClones_Pose, y), JAVA_FIELD_OFFSET(GDShadowClones_Pose, angle), JAVA_FIELD_OFFSET(GDShadowClones_Pose, scaleX), JAVA_FIELD_OFFSET(GDShadowClones_Pose, scaleY), JAVA_FIELD_OFFSET(GDShadowClones_Pose, animation), JAVA_FIELD_OFFSET(GDShadowClones_Pose, frame), -1);

    

static void GDShadowClones_Pose_staticInitBody(void) {
}

void GDShadowClones_Pose_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDShadowClones$Pose", GDShadowClones_Pose_staticInitBody);
}

void GDShadowClones_Pose_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDShadowClones_Pose", nullptr);
    java_register_class_name("GDShadowClones_Pose", "org.allbinary.game.canvas.GDShadowClones$Pose");
    java_register_method("GDShadowClones_Pose", "<new>", (void*) GDShadowClones_Pose_new);
    java_register_method("GDShadowClones_Pose", "read", (void*) GDShadowClones_Pose_read);
    java_register_method("GDShadowClones_Pose", "read(GDGameLayer|)", (void*) GDShadowClones_Pose_read);
    java_register_method("GDShadowClones_Pose", "read@2", (void*) GDShadowClones_Pose_read);
    registered = true;
}

static void GDShadowClones_Pose_initFields(GDShadowClones_Pose* this) {
        
        
        
        
        
        
        
}

void GDShadowClones_Pose_init(GDShadowClones_Pose* this) {
    GDShadowClones_Pose_register();
    GDShadowClones_Pose_staticInit();
    GDShadowClones_Pose_initFields(this);
}

GDShadowClones_Pose* GDShadowClones_Pose_new(void) {
    GDShadowClones_Pose* this = JAVA_NEW(GDShadowClones_Pose);
    GDShadowClones_Pose_init(this);
    return this;
}
    

    void GDShadowClones_Pose_read(GDShadowClones_Pose* this, GDGameLayer* owner) {
            J_VAR(GDObject*, anyType, J_F(owner->gdObject));
            J_S(J_SET(this->x, J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))));
            J_S(J_SET(this->y, J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))));
            J_S(J_SET(this->angle, J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })))));
            J_S(J_SET(this->scaleX, J_F(anyType->scaleX)));
            J_S(J_SET(this->scaleY, J_F(anyType->scaleY)));
            J_S(J_SET(this->animation, J_F(anyType->animation)));
            J_S(J_SET(this->frame, J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (owner); ((typeof(&GDGameLayer_getIndexedAnimationInterface)) java_virtual_method(c23_receiver, "getIndexedAnimationInterface", "getIndexedAnimationInterface()", (void*) &GDGameLayer_getIndexedAnimationInterface))(c23_receiver); }))); ((typeof(&IndexedAnimation_getFrame)) java_virtual_method(c23_receiver, "getFrame", "getFrame()", (void*) &IndexedAnimation_getFrame))(c23_receiver); }))));
    }

