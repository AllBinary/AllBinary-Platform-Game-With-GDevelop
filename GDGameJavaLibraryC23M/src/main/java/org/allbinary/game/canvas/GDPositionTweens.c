// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDPositionTweens.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#endif


typedef struct GDPositionTweens_CameraTransition GDPositionTweens_CameraTransition;
struct GDPositionTweens_CameraTransition {
    GDInstructionState* state;
    const char* name;
    const char* layer;
    const char* easing;
    int32_t fromX;
    int32_t fromY;
    double toX;
    double toY;
    int64_t start;
    int64_t duration;
};
extern const JavaRefs GDPositionTweens_CameraTransition_refs;


GDPositionTweens_CameraTransition* GDPositionTweens_CameraTransition_new(GDInstructionState* state, const char* name, const char* layer, double x, double y, const char* easing, int64_t duration);
    
void GDPositionTweens_CameraTransition_init(GDPositionTweens_CameraTransition* this, GDInstructionState* state, const char* name, const char* layer, double x, double y, const char* easing, int64_t duration);
    
bool GDPositionTweens_CameraTransition_update(GDPositionTweens_CameraTransition* this, int64_t now);
#define GDPositionTweens_CameraTransition_new7 GDPositionTweens_CameraTransition_new
#define GDPositionTweens_CameraTransition_init7 GDPositionTweens_CameraTransition_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPositionTweens_CameraTransition_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPositionTweens_CameraTransition_register(void);

    
    
typedef struct GDPositionTweens_SceneTransition GDPositionTweens_SceneTransition;
struct GDPositionTweens_SceneTransition {
    GDSceneGlobals* scene;
    GDInstructionVariables* variables;
    const char* name;
    const char* path;
    const char* easing;
    double initial;
    double target;
    int64_t start;
    int64_t duration;
};
extern const JavaRefs GDPositionTweens_SceneTransition_refs;


GDPositionTweens_SceneTransition* GDPositionTweens_SceneTransition_new(GDSceneGlobals* scene, GDInstructionVariables* variables, const char* name, const char* path, double target, const char* easing, int64_t start, int64_t duration);
    
void GDPositionTweens_SceneTransition_init(GDPositionTweens_SceneTransition* this, GDSceneGlobals* scene, GDInstructionVariables* variables, const char* name, const char* path, double target, const char* easing, int64_t start, int64_t duration);
    
bool GDPositionTweens_SceneTransition_update(GDPositionTweens_SceneTransition* this, int64_t now);
#define GDPositionTweens_SceneTransition_new8 GDPositionTweens_SceneTransition_new
#define GDPositionTweens_SceneTransition_init8 GDPositionTweens_SceneTransition_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPositionTweens_SceneTransition_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPositionTweens_SceneTransition_register(void);

    
    
typedef struct GDPositionTweens_Transition GDPositionTweens_Transition;
struct GDPositionTweens_Transition {
    GDGameLayer* layer;
    GDObject* owner;
    const char* name;
    bool horizontal;
    double distance;
    bool angular;
    bool resizing;
    bool scaling;
    float initialScaleX;
    float initialScaleY;
    int32_t initialSize;
    bool alpha;
    float initialOpacity;
    int32_t initialAngle;
    const char* easing;
    int64_t start;
    int64_t duration;
    bool destroy;
    int32_t advanced;
    double otherDistance;
    int32_t otherAdvanced;
};
extern const JavaRefs GDPositionTweens_Transition_refs;


GDPositionTweens_Transition* GDPositionTweens_Transition_new(GDGameLayer* layer, const char* name, bool horizontal, double target, const char* easing, int64_t start, int64_t duration, bool destroy);
    
void GDPositionTweens_Transition_init(GDPositionTweens_Transition* this, GDGameLayer* layer, const char* name, bool horizontal, double target, const char* easing, int64_t start, int64_t duration, bool destroy);
    
double GDPositionTweens_Transition_progress(GDPositionTweens_Transition* this, int64_t now);
    
bool GDPositionTweens_Transition_update(GDPositionTweens_Transition* this, int64_t now);
    
void GDPositionTweens_Transition_apply(GDPositionTweens_Transition* this, double progress);
#define GDPositionTweens_Transition_new8 GDPositionTweens_Transition_new
#define GDPositionTweens_Transition_init8 GDPositionTweens_Transition_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPositionTweens_Transition_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPositionTweens_Transition_register(void);

    
    
    
    
typedef struct GDPositionTweens_VariableTransition GDPositionTweens_VariableTransition;
struct GDPositionTweens_VariableTransition {
    GDPositionTweens_Transition base;
    GDInstructionVariables* variables;
    const char* path;
    double initial;
    double target;
};
extern const JavaRefs GDPositionTweens_VariableTransition_refs;


GDPositionTweens_VariableTransition* GDPositionTweens_VariableTransition_new(GDGameLayer* layer, const char* name, const char* path, GDInstructionVariables* variables, double target, const char* easing, int64_t start, int64_t duration, bool destroy);
    
void GDPositionTweens_VariableTransition_init(GDPositionTweens_VariableTransition* this, GDGameLayer* layer, const char* name, const char* path, GDInstructionVariables* variables, double target, const char* easing, int64_t start, int64_t duration, bool destroy);
    
void GDPositionTweens_VariableTransition_apply(GDPositionTweens_VariableTransition* this, double progress);
#define GDPositionTweens_VariableTransition_new9 GDPositionTweens_VariableTransition_new
#define GDPositionTweens_VariableTransition_init9 GDPositionTweens_VariableTransition_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPositionTweens_VariableTransition_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPositionTweens_VariableTransition_register(void);

    
    
JAVA_REFS_OF(GDPositionTweens, nullptr, JAVA_FIELD_OFFSET(GDPositionTweens, lockObject), JAVA_FIELD_OFFSET(GDPositionTweens, active), JAVA_FIELD_OFFSET(GDPositionTweens, sceneTransitions), JAVA_FIELD_OFFSET(GDPositionTweens, cameraTransitions), JAVA_FIELD_OFFSET(GDPositionTweens, completed), -1);


static double GDPositionTweens_eased(double t, const char* easing);







static void GDPositionTweens_complete(GDPositionTweens* this, GDPositionTweens_Transition* transition);









static void GDPositionTweens_schedule(GDPositionTweens* this, GDPositionTweens_Transition* next);


static void GDPositionTweens_staticInitBody(void) {
}

void GDPositionTweens_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPositionTweens", GDPositionTweens_staticInitBody);
}

void GDPositionTweens_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPositionTweens", nullptr);
    java_register_class_name("GDPositionTweens", "org.allbinary.game.canvas.GDPositionTweens");
    java_register_method("GDPositionTweens", "<new>", (void*) GDPositionTweens_new);
    java_register_method("GDPositionTweens", "startCamera", (void*) GDPositionTweens_startCamera);
    java_register_method("GDPositionTweens", "startCamera(GDInstructionState|String|String|double|double|String|long|)", (void*) GDPositionTweens_startCamera);
    java_register_method("GDPositionTweens", "startCamera@8", (void*) GDPositionTweens_startCamera);
    java_register_method("GDPositionTweens", "startSceneVariable", (void*) GDPositionTweens_startSceneVariable);
    java_register_method("GDPositionTweens", "startSceneVariable(GDSceneGlobals|GDInstructionVariables|String|String|double|String|long|long|)", (void*) GDPositionTweens_startSceneVariable);
    java_register_method("GDPositionTweens", "startSceneVariable@9", (void*) GDPositionTweens_startSceneVariable);
    java_register_method("GDPositionTweens", "startVariable", (void*) GDPositionTweens_startVariable);
    java_register_method("GDPositionTweens", "startVariable(GDGameLayer|String|String|GDInstructionVariables|double|String|long|long|boolean|)", (void*) GDPositionTweens_startVariable);
    java_register_method("GDPositionTweens", "startVariable@10", (void*) GDPositionTweens_startVariable);
    java_register_method("GDPositionTweens", "stop", (void*) GDPositionTweens_stop);
    java_register_method("GDPositionTweens", "stop(GDGameLayer|String|boolean|)", (void*) GDPositionTweens_stop);
    java_register_method("GDPositionTweens", "stop@4", (void*) GDPositionTweens_stop);
    java_register_method("GDPositionTweens", "clear", (void*) GDPositionTweens_clear);
    java_register_method("GDPositionTweens", "clear()", (void*) GDPositionTweens_clear);
    java_register_method("GDPositionTweens", "clear@1", (void*) GDPositionTweens_clear);
    java_register_method("GDPositionTweens", "finished", (void*) GDPositionTweens_finished);
    java_register_method("GDPositionTweens", "finished(GDGameLayer|String|)", (void*) GDPositionTweens_finished);
    java_register_method("GDPositionTweens", "finished@3", (void*) GDPositionTweens_finished);
    java_register_method("GDPositionTweens", "complete", (void*) GDPositionTweens_complete);
    java_register_method("GDPositionTweens", "complete(GDPositionTweens_Transition|)", (void*) GDPositionTweens_complete);
    java_register_method("GDPositionTweens", "complete@2", (void*) GDPositionTweens_complete);
    java_register_method("GDPositionTweens", "progress", (void*) GDPositionTweens_progress);
    java_register_method("GDPositionTweens", "progress(GDGameLayer|String|long|)", (void*) GDPositionTweens_progress);
    java_register_method("GDPositionTweens", "progress@4", (void*) GDPositionTweens_progress);
    java_register_method("GDPositionTweens", "playing", (void*) GDPositionTweens_playing);
    java_register_method("GDPositionTweens", "playing(GDGameLayer|String|)", (void*) GDPositionTweens_playing);
    java_register_method("GDPositionTweens", "playing@3", (void*) GDPositionTweens_playing);
    java_register_method("GDPositionTweens", "start", (void*) GDPositionTweens_start);
    java_register_method("GDPositionTweens", "start(GDGameLayer|String|boolean|double|String|long|long|boolean|)", (void*) GDPositionTweens_start);
    java_register_method("GDPositionTweens", "start@9", (void*) GDPositionTweens_start);
    java_register_method("GDPositionTweens", "startSize", (void*) GDPositionTweens_startSize);
    java_register_method("GDPositionTweens", "startSize(GDGameLayer|String|boolean|double|String|long|long|boolean|)", (void*) GDPositionTweens_startSize);
    java_register_method("GDPositionTweens", "startSize@9", (void*) GDPositionTweens_startSize);
    java_register_method("GDPositionTweens", "startOpacity", (void*) GDPositionTweens_startOpacity);
    java_register_method("GDPositionTweens", "startOpacity(GDGameLayer|String|double|String|long|long|boolean|)", (void*) GDPositionTweens_startOpacity);
    java_register_method("GDPositionTweens", "startOpacity@8", (void*) GDPositionTweens_startOpacity);
    java_register_method("GDPositionTweens", "startScale", (void*) GDPositionTweens_startScale);
    java_register_method("GDPositionTweens", "startScale(GDGameLayer|String|double|double|String|long|long|boolean|)", (void*) GDPositionTweens_startScale);
    java_register_method("GDPositionTweens", "startScale@9", (void*) GDPositionTweens_startScale);
    java_register_method("GDPositionTweens", "startAngle", (void*) GDPositionTweens_startAngle);
    java_register_method("GDPositionTweens", "startAngle(GDGameLayer|String|double|String|long|long|boolean|)", (void*) GDPositionTweens_startAngle);
    java_register_method("GDPositionTweens", "startAngle@8", (void*) GDPositionTweens_startAngle);
    java_register_method("GDPositionTweens", "startPosition", (void*) GDPositionTweens_startPosition);
    java_register_method("GDPositionTweens", "startPosition(GDGameLayer|String|double|double|String|long|long|boolean|)", (void*) GDPositionTweens_startPosition);
    java_register_method("GDPositionTweens", "startPosition@9", (void*) GDPositionTweens_startPosition);
    java_register_method("GDPositionTweens", "schedule", (void*) GDPositionTweens_schedule);
    java_register_method("GDPositionTweens", "schedule(GDPositionTweens_Transition|)", (void*) GDPositionTweens_schedule);
    java_register_method("GDPositionTweens", "schedule@2", (void*) GDPositionTweens_schedule);
    java_register_method("GDPositionTweens", "update", (void*) GDPositionTweens_update);
    java_register_method("GDPositionTweens", "update(long|)", (void*) GDPositionTweens_update);
    java_register_method("GDPositionTweens", "update@2", (void*) GDPositionTweens_update);
    registered = true;
}

static void GDPositionTweens_initFields(GDPositionTweens* this) {
    J_S(J_SET(this->lockObject, J_X(java_object_new())));
    J_S(J_SET(this->active, J_X(ArrayList_new())));
    J_S(J_SET(this->sceneTransitions, J_X(ArrayList_new())));
    J_S(J_SET(this->cameraTransitions, J_X(ArrayList_new())));
    J_S(J_SET(this->completed, J_X(WeakHashMap_new())));
}

void GDPositionTweens_init(GDPositionTweens* this) {
    GDPositionTweens_register();
    GDPositionTweens_staticInit();
    GDPositionTweens_initFields(this);
}

GDPositionTweens* GDPositionTweens_new(void) {
    GDPositionTweens* this = JAVA_NEW(GDPositionTweens);
    GDPositionTweens_init(this);
    return this;
}


static double GDPositionTweens_eased(double t, const char* easing) {
    GDPositionTweens_staticInit();
        double progress = 0.0;
        if (J_X(J_X(java_string_equals("swingFrom", easing)) || J_X(java_string_equals("easeInBack", easing)))) {
            progress = t * t * (2.70158 * t - 1.70158);
        } else if (J_X(J_X(java_string_equals("swingTo", easing)) || J_X(java_string_equals("easeOutBack", easing)))) {
            double u = t - 1.0;
            progress = u * u * (2.70158 * u + 1.70158) + 1.0;
        } else if (J_X(java_string_equals("bouncePast", easing))) {
            double center = (t < 1.0 / 2.75 ? 0 : (t < 2.0 / 2.75 ? 1.5 : (t < 2.5 / 2.75 ? 2.25 : 2.625)));
            double distance = 2.75 * t - center;
            progress = (center == 0.0 ? distance * distance : ((center == 1.5 ? 1.25 : (center == 2.25 ? 1.0625 : 1.015625))) - distance * distance);
        } else if (J_X(java_string_equals("easeOutQuad", easing))) {
            progress = t * (2.0 - t);
        } else if (J_X(java_string_equals("easeInOutQuad", easing))) {
            progress = (t < 0.5 ? 2.0 * t * t : 1.0 - 2.0 * (1.0 - t) * (1.0 - t));
        } else if (J_X(java_string_equals("easeInOutCubic", easing))) {
            progress = (t < 0.5 ? 4.0 * t * t * t : 1.0 - 4.0 * (1.0 - t) * (1.0 - t) * (1.0 - t));
        } else if (J_X(java_string_equals("easeInOutSine", easing))) {
            J_S(progress = J_X((J_X(1.0 - J_X(cos(J_X(t * J_X((Math_staticInit(), Math_PI))))))) / 2.0));
        } else if (J_X(java_string_equals("easeOutSine", easing))) {
            J_S(progress = J_X(sin(J_X(J_X(t * J_X((Math_staticInit(), Math_PI))) / 2.0))));
        } else if (J_X(java_string_equals("easeOutExpo", easing))) {
            J_S(progress = J_X((t >= 1.0 ? 1 : J_X(1.0 - J_X(pow(2, ((double) (-10)) * t))))));
        } else if (J_X(java_string_equals("easeOutCubic", easing))) {
            double inverse = 1.0 - t;
            progress = 1.0 - inverse * inverse * inverse;
        } else if (J_X(java_string_equals("easeInCirc", easing))) {
            J_S(progress = J_X(1.0 - J_X(sqrt(J_X(JAVA_MAX(0, 1.0 - t * t))))));
        } else if (J_X(java_string_equals("easeInCubic", easing))) {
            progress = t * t * t;
        } else {
            progress = t;
        }
        return progress;
}


void GDPositionTweens_startCamera(GDPositionTweens* this, GDInstructionState* state, const char* name, const char* layer, double x, double y, const char* easing, int64_t duration) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            for (int32_t i = J_X(J_X(J_X(ArrayList_size(J_F(this->cameraTransitions))) - 1)); i >= 0; i--) {
                J_VAR(GDPositionTweens_CameraTransition*, prior, J_X(ArrayList_get(J_F(this->cameraTransitions), i)));
                if (J_X(J_X(java_object_equals(J_F(prior->name), JAVA_BOX(name))) || J_X(java_object_equals(J_F(prior->layer), JAVA_BOX(layer))))) {
                    J_S(ArrayList_remove(J_F(this->cameraTransitions), i));
                }
            }
            J_VAR(GDPositionTweens_CameraTransition*, camera, J_X(GDPositionTweens_CameraTransition_new(state, name, layer, x, y, easing, duration)));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (camera); ((typeof(&GDPositionTweens_CameraTransition_update)) java_virtual_method(c23_receiver, "update", "update(long|)", (void*) &GDPositionTweens_CameraTransition_update))(c23_receiver, J_F(camera->start)); })))) {
                J_S(ArrayList_add(J_F(this->cameraTransitions), camera));
            }
        }
}


// throws Exception
void GDPositionTweens_startSceneVariable(GDPositionTweens* this, GDSceneGlobals* scene, GDInstructionVariables* variables, const char* name, const char* path, double target, const char* easing, int64_t start, int64_t duration) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            for (int32_t index = J_X(J_X(J_X(ArrayList_size(J_F(this->sceneTransitions))) - 1)); index >= 0; index--) {
                if (J_X(java_object_equals(J_L((J_X(((GDPositionTweens_SceneTransition*) J_X(ArrayList_get(J_F(this->sceneTransitions), index)))))->name), JAVA_BOX(name)))) {
                    J_S(ArrayList_remove(J_F(this->sceneTransitions), index));
                }
            }
            J_VAR(GDPositionTweens_SceneTransition*, transition, J_X(GDPositionTweens_SceneTransition_new(scene, variables, name, path, target, easing, start, duration)));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (transition); ((typeof(&GDPositionTweens_SceneTransition_update)) java_virtual_method(c23_receiver, "update", "update(long|)", (void*) &GDPositionTweens_SceneTransition_update))(c23_receiver, start); })))) {
                J_S(ArrayList_add(J_F(this->sceneTransitions), transition));
            }
        }
}


// throws Exception
void GDPositionTweens_startVariable(GDPositionTweens* this, GDGameLayer* layer, const char* name, const char* path, GDInstructionVariables* variables, double target, const char* easing, int64_t start, int64_t duration, bool destroy) {
        J_S(GDPositionTweens_schedule(this, J_X(GDPositionTweens_VariableTransition_new(layer, name, path, variables, target, easing, start, duration, destroy))));
}


// throws Exception
void GDPositionTweens_stop(GDPositionTweens* this, GDGameLayer* layer, const char* name, bool finish) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            for (int32_t index = J_X(J_X(J_X(ArrayList_size(J_F(this->active))) - 1)); index >= 0; index--) {
                J_VAR(GDPositionTweens_Transition*, item, J_X(ArrayList_get(J_F(this->active), index)));
                if (J_X(J_X(J_F(item->layer) == layer) && J_X(java_object_equals(J_F(item->name), JAVA_BOX(name))))) {
                    J_S(ArrayList_remove(J_F(this->active), index));
                    if (J_X(finish && J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDPositionTweens_Transition_update)) java_virtual_method(c23_receiver, "update", "update(long|)", (void*) &GDPositionTweens_Transition_update))(c23_receiver, J_X(J_F(item->start) + J_F(item->duration))); })))) {
                        J_S(GDPositionTweens_complete(this, item));
                    }
                }
            }
        }
}


void GDPositionTweens_clear(GDPositionTweens* this) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            J_S(ArrayList_clear(J_F(this->active)));
            J_S(ArrayList_clear(J_F(this->sceneTransitions)));
            J_S(ArrayList_clear(J_F(this->cameraTransitions)));
            J_S(WeakHashMap_clear(J_F(this->completed)));
        }
}


bool GDPositionTweens_finished(GDPositionTweens* this, GDGameLayer* layer, const char* name) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            return J_X(J_X(J_X(WeakHashMap_containsKey(J_F(this->completed), J_F(layer->gdObject))) && J_X(HashSet_contains(J_X(WeakHashMap_get(J_F(this->completed), J_F(layer->gdObject))), name))));
        }
}


// throws Exception
static void GDPositionTweens_complete(GDPositionTweens* this, GDPositionTweens_Transition* transition) {
        if (J_X(J_X(J_L(J_F(transition->layer)->gdObject) != J_F(transition->owner)) || J_X(({ void* c23_receiver = (void*) (J_F(transition->layer)); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
            J_S(WeakHashMap_remove(J_F(this->completed), J_F(transition->owner)));
            return;
        }
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->completed), J_L(J_F(transition->layer)->gdObject))))) {
            J_S(({ auto jo1 = J_X(J_L(J_F(transition->layer)->gdObject)); WeakHashMap_put(J_F(this->completed), jo1, J_X(HashSet_new())); }));
        }
        J_S(({ auto jo2 = J_X(J_X(WeakHashMap_get(J_F(this->completed), J_L(J_F(transition->layer)->gdObject)))); HashSet_add(jo2, J_F(transition->name)); }));
}


double GDPositionTweens_progress(GDPositionTweens* this, GDGameLayer* layer, const char* name, int64_t now) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            {
                J_VAR(void*, java_iterable_10, (void*) (J_F(this->active)));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDPositionTweens_Transition*, item, java_iterator_10 == nullptr ? J_F(((GDPositionTweens_Transition**) java_iterable_10)[java_index_10]) : (GDPositionTweens_Transition*) java_iterator_next(java_iterator_10));
                if (J_X(J_X(J_X(J_F(item->layer) == layer) && J_X(J_F(item->owner) == J_F(layer->gdObject))) && J_X(java_object_equals(J_F(item->name), JAVA_BOX(name))))) {
                    return J_X(J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDPositionTweens_Transition_progress)) java_virtual_method(c23_receiver, "progress", "progress(long|)", (void*) &GDPositionTweens_Transition_progress))(c23_receiver, now); })));
                }
                }
            }
            return J_X(J_X((J_X(((typeof(&GDPositionTweens_finished)) java_virtual_method(this, "finished", "finished(GDGameLayer|String|)", (void*) &GDPositionTweens_finished))(this, layer, name)) ? 1.0 : 0.0)));
        }
}


bool GDPositionTweens_playing(GDPositionTweens* this, GDGameLayer* layer, const char* name) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            {
                J_VAR(void*, java_iterable_10, (void*) (J_F(this->active)));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDPositionTweens_Transition*, item, java_iterator_10 == nullptr ? J_F(((GDPositionTweens_Transition**) java_iterable_10)[java_index_10]) : (GDPositionTweens_Transition*) java_iterator_next(java_iterator_10));
                if (J_X(J_X(J_X(J_F(item->layer) == layer) && J_X(J_F(item->owner) == J_F(layer->gdObject))) && J_X(java_object_equals(J_F(item->name), JAVA_BOX(name))))) {
                    return true;
                }
                }
            }
            return false;
        }
}


// throws Exception
void GDPositionTweens_start(GDPositionTweens* this, GDGameLayer* layer, const char* name, bool horizontal, double target, const char* easing, int64_t now, int64_t duration, bool destroy) {
        J_S(GDPositionTweens_schedule(this, J_X(GDPositionTweens_Transition_new(layer, name, horizontal, target, easing, now, duration, destroy))));
}


// throws Exception
void GDPositionTweens_startSize(GDPositionTweens* this, GDGameLayer* layer, const char* name, bool width, double target, const char* easing, int64_t now, int64_t duration, bool destroy) {
        J_VAR(GDPositionTweens_Transition*, item, J_X(GDPositionTweens_Transition_new(layer, name, width, target, easing, now, duration, destroy)));
        J_S(J_SET(item->resizing, true));
        J_S(J_SET(item->initialSize, J_X((width ? J_L(J_F(layer->gdObject)->width) : J_L(J_F(layer->gdObject)->height)))));
        J_S(J_SET(item->distance, J_X(target - J_F(item->initialSize))));
        J_S(GDPositionTweens_schedule(this, item));
}


// throws Exception
void GDPositionTweens_startOpacity(GDPositionTweens* this, GDGameLayer* layer, const char* name, double target, const char* easing, int64_t now, int64_t duration, bool destroy) {
        J_VAR(GDPositionTweens_Transition*, transition, J_X(({ GDPositionTweens_Transition_staticInit(); GDPositionTweens_Transition_new(layer, name, true, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })), easing, now, duration, destroy); })));
        J_S(J_SET(transition->alpha, true));
        J_S(J_SET(transition->initialOpacity, J_L(J_F(layer->gdObject)->opacity)));
        J_S(J_SET(transition->distance, J_X(J_X(JAVA_MAX(0, J_X(JAVA_MIN(255, target)))) - J_F(transition->initialOpacity))));
        J_S(GDPositionTweens_schedule(this, transition));
}


// throws Exception
void GDPositionTweens_startScale(GDPositionTweens* this, GDGameLayer* layer, const char* name, double x, double y, const char* easing, int64_t now, int64_t duration, bool destroy) {
        J_VAR(GDPositionTweens_Transition*, transition, J_X(({ GDPositionTweens_Transition_staticInit(); GDPositionTweens_Transition_new(layer, name, true, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })), easing, now, duration, destroy); })));
        J_S(J_SET(transition->scaling, true));
        J_S(J_SET(transition->initialScaleX, J_L(J_F(layer->gdObject)->scaleX)));
        J_S(J_SET(transition->initialScaleY, J_L(J_F(layer->gdObject)->scaleY)));
        J_S(J_SET(transition->distance, J_X(x - J_F(transition->initialScaleX))));
        J_S(J_SET(transition->otherDistance, J_X(y - J_F(transition->initialScaleY))));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setScalable)) java_virtual_method(c23_receiver, "setScalable", "setScalable()", (void*) &GDGameLayer_setScalable))(c23_receiver); }));
        J_S(GDPositionTweens_schedule(this, transition));
}


// throws Exception
void GDPositionTweens_startAngle(GDPositionTweens* this, GDGameLayer* layer, const char* name, double target, const char* easing, int64_t now, int64_t duration, bool destroy) {
        J_VAR(GDPositionTweens_Transition*, transition, J_X(({ GDPositionTweens_Transition_staticInit(); GDPositionTweens_Transition_new(layer, name, true, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })), easing, now, duration, destroy); })));
        J_S(J_SET(transition->angular, true));
        J_S(J_SET(transition->initialAngle, J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))));
        J_S(J_SET(transition->distance, J_X(target - J_F(transition->initialAngle))));
        J_S(GDPositionTweens_schedule(this, transition));
}


// throws Exception
void GDPositionTweens_startPosition(GDPositionTweens* this, GDGameLayer* layer, const char* name, double x, double y, const char* easing, int64_t now, int64_t duration, bool destroy) {
        J_VAR(GDPositionTweens_Transition*, transition, J_X(GDPositionTweens_Transition_new(layer, name, true, x, easing, now, duration, destroy)));
        J_S(J_SET(transition->otherDistance, J_X(y - ((double) J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))))));
        J_S(GDPositionTweens_schedule(this, transition));
}


// throws Exception
static void GDPositionTweens_schedule(GDPositionTweens* this, GDPositionTweens_Transition* next) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            for (int32_t index = J_X(J_X(J_X(ArrayList_size(J_F(this->active))) - 1)); index >= 0; index--) {
                J_VAR(GDPositionTweens_Transition*, item, J_X(ArrayList_get(J_F(this->active), index)));
                if (J_X(J_X(J_F(item->layer) == J_F(next->layer)) && J_X(java_object_equals(J_F(item->name), JAVA_BOX(J_F(next->name)))))) {
                    J_S(ArrayList_remove(J_F(this->active), index));
                }
            }
            if (J_X(WeakHashMap_containsKey(J_F(this->completed), J_L(J_F(next->layer)->gdObject)))) {
                J_S(({ auto jo1 = J_X(J_X(WeakHashMap_get(J_F(this->completed), J_L(J_F(next->layer)->gdObject)))); HashSet_remove(jo1, J_F(next->name)); }));
            }
            if (J_X(({ void* c23_receiver = (void*) (next); ((typeof(&GDPositionTweens_Transition_update)) java_virtual_method(c23_receiver, "update", "update(long|)", (void*) &GDPositionTweens_Transition_update))(c23_receiver, J_F(next->start)); }))) {
                J_S(GDPositionTweens_complete(this, next));
            } else {
                J_S(ArrayList_add(J_F(this->active), next));
            }
        }
}


// throws Exception
void GDPositionTweens_update(GDPositionTweens* this, int64_t now) {
        { J_VAR(const void*, c23_held, J_F(this->lockObject)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            for (int32_t index = J_X(J_X(J_X(ArrayList_size(J_F(this->cameraTransitions))) - 1)); index >= 0; index--) {
                if (J_X(JAVA_CALL(J_X(ArrayList_get(J_F(this->cameraTransitions), index)), update, now))) {
                    J_S(ArrayList_remove(J_F(this->cameraTransitions), index));
                }
            }
            for (int32_t index = J_X(J_X(J_X(ArrayList_size(J_F(this->sceneTransitions))) - 1)); index >= 0; index--) {
                if (J_X(JAVA_CALL(J_X(ArrayList_get(J_F(this->sceneTransitions), index)), update, now))) {
                    J_S(ArrayList_remove(J_F(this->sceneTransitions), index));
                }
            }
            for (int32_t index = J_X(J_X(J_X(ArrayList_size(J_F(this->active))) - 1)); index >= 0; index--) {
                J_VAR(GDPositionTweens_Transition*, transition, J_X(ArrayList_get(J_F(this->active), index)));
                if (J_X(({ void* c23_receiver = (void*) (transition); ((typeof(&GDPositionTweens_Transition_update)) java_virtual_method(c23_receiver, "update", "update(long|)", (void*) &GDPositionTweens_Transition_update))(c23_receiver, now); }))) {
                    J_S(ArrayList_remove(J_F(this->active), index));
                    J_S(GDPositionTweens_complete(this, transition));
                }
            }
        }
}


JAVA_REFS_OF(GDPositionTweens_CameraTransition, nullptr, JAVA_FIELD_OFFSET(GDPositionTweens_CameraTransition, state), JAVA_FIELD_OFFSET(GDPositionTweens_CameraTransition, name), JAVA_FIELD_OFFSET(GDPositionTweens_CameraTransition, layer), JAVA_FIELD_OFFSET(GDPositionTweens_CameraTransition, easing), JAVA_FIELD_OFFSET(GDPositionTweens_CameraTransition, fromX), JAVA_FIELD_OFFSET(GDPositionTweens_CameraTransition, fromY), JAVA_FIELD_OFFSET(GDPositionTweens_CameraTransition, toX), JAVA_FIELD_OFFSET(GDPositionTweens_CameraTransition, toY), JAVA_FIELD_OFFSET(GDPositionTweens_CameraTransition, start), JAVA_FIELD_OFFSET(GDPositionTweens_CameraTransition, duration), -1);

    
    

static void GDPositionTweens_CameraTransition_staticInitBody(void) {
}

void GDPositionTweens_CameraTransition_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPositionTweens$CameraTransition", GDPositionTweens_CameraTransition_staticInitBody);
}

void GDPositionTweens_CameraTransition_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPositionTweens_CameraTransition", nullptr);
    java_register_class_name("GDPositionTweens_CameraTransition", "org.allbinary.game.canvas.GDPositionTweens$CameraTransition");
    java_register_method("GDPositionTweens_CameraTransition", "update", (void*) GDPositionTweens_CameraTransition_update);
    java_register_method("GDPositionTweens_CameraTransition", "update(long|)", (void*) GDPositionTweens_CameraTransition_update);
    java_register_method("GDPositionTweens_CameraTransition", "update@2", (void*) GDPositionTweens_CameraTransition_update);
    registered = true;
}

static void GDPositionTweens_CameraTransition_initFields(GDPositionTweens_CameraTransition* this) {
        
        
        
        
        
        
        
        
        
        
}
    

    void GDPositionTweens_CameraTransition_init(GDPositionTweens_CameraTransition* this, GDInstructionState* state, const char* name, const char* layer, double x, double y, const char* easing, int64_t duration) {
    GDPositionTweens_CameraTransition_register();
    GDPositionTweens_CameraTransition_staticInit();
        GDPositionTweens_CameraTransition_initFields(this);
            J_S(J_SET(this->state, state));
            J_S(J_SET(this->name, name));
            J_S(J_SET(this->layer, layer));
            J_S(J_SET(this->easing, easing));
            J_S(J_SET(this->fromX, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(c23_receiver, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(c23_receiver, layer); }))));
            J_S(J_SET(this->fromY, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_cameraTop)) java_virtual_method(c23_receiver, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(c23_receiver, layer); }))));
            J_S(J_SET(this->toX, x));
            J_S(J_SET(this->toY, y));
            J_S(J_SET(this->start, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); }))));
            J_S(J_SET(this->duration, duration));
    }

    GDPositionTweens_CameraTransition* GDPositionTweens_CameraTransition_new(GDInstructionState* state, const char* name, const char* layer, double x, double y, const char* easing, int64_t duration) {
        GDPositionTweens_CameraTransition* this = JAVA_NEW(GDPositionTweens_CameraTransition);
        GDPositionTweens_CameraTransition_init(this, state, name, layer, x, y, easing, duration);
        return this;
    }
    

    bool GDPositionTweens_CameraTransition_update(GDPositionTweens_CameraTransition* this, int64_t now) {
            double t = J_X(J_X((J_X(J_F(this->duration) <= 0LL) ? 1 : J_X(JAVA_MAX(0, J_X(JAVA_MIN(1, J_X(((double) (J_X(now - J_F(this->start)))) / J_X(((double) J_F(this->duration)))))))))));
            double progress = J_X(J_X((t >= 1.0 ? 1 : J_X(GDPositionTweens_eased(t, J_F(this->easing))))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->state)); ((typeof(&GDInstructionState_centerWorldView)) java_virtual_method(c23_receiver, "centerWorldView", "centerWorldView(String|int|int|)", (void*) &GDInstructionState_centerWorldView))(c23_receiver, J_F(this->layer), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) J_F(this->fromX)) + J_X((J_X(J_F(this->toX) - ((double) J_F(this->fromX)))) * progress)))))), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) J_F(this->fromY)) + J_X((J_X(J_F(this->toY) - ((double) J_F(this->fromY)))) * progress))))))); }));
            return t >= 1.0;
    }


JAVA_REFS_OF(GDPositionTweens_SceneTransition, nullptr, JAVA_FIELD_OFFSET(GDPositionTweens_SceneTransition, scene), JAVA_FIELD_OFFSET(GDPositionTweens_SceneTransition, variables), JAVA_FIELD_OFFSET(GDPositionTweens_SceneTransition, name), JAVA_FIELD_OFFSET(GDPositionTweens_SceneTransition, path), JAVA_FIELD_OFFSET(GDPositionTweens_SceneTransition, easing), JAVA_FIELD_OFFSET(GDPositionTweens_SceneTransition, initial), JAVA_FIELD_OFFSET(GDPositionTweens_SceneTransition, target), JAVA_FIELD_OFFSET(GDPositionTweens_SceneTransition, start), JAVA_FIELD_OFFSET(GDPositionTweens_SceneTransition, duration), -1);

    
    

static void GDPositionTweens_SceneTransition_staticInitBody(void) {
}

void GDPositionTweens_SceneTransition_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPositionTweens$SceneTransition", GDPositionTweens_SceneTransition_staticInitBody);
}

void GDPositionTweens_SceneTransition_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPositionTweens_SceneTransition", nullptr);
    java_register_class_name("GDPositionTweens_SceneTransition", "org.allbinary.game.canvas.GDPositionTweens$SceneTransition");
    java_register_method("GDPositionTweens_SceneTransition", "update", (void*) GDPositionTweens_SceneTransition_update);
    java_register_method("GDPositionTweens_SceneTransition", "update(long|)", (void*) GDPositionTweens_SceneTransition_update);
    java_register_method("GDPositionTweens_SceneTransition", "update@2", (void*) GDPositionTweens_SceneTransition_update);
    registered = true;
}

static void GDPositionTweens_SceneTransition_initFields(GDPositionTweens_SceneTransition* this) {
        
        
        
        
        
        
        
        
        
}
    

    void GDPositionTweens_SceneTransition_init(GDPositionTweens_SceneTransition* this, GDSceneGlobals* scene, GDInstructionVariables* variables, const char* name, const char* path, double target, const char* easing, int64_t start, int64_t duration) {
    GDPositionTweens_SceneTransition_register();
    GDPositionTweens_SceneTransition_staticInit();
        GDPositionTweens_SceneTransition_initFields(this);
            J_S(J_SET(this->scene, scene));
            J_S(J_SET(this->variables, variables));
            J_S(J_SET(this->name, name));
            J_S(J_SET(this->path, path));
            J_S(J_SET(this->target, target));
            J_S(J_SET(this->easing, easing));
            J_S(J_SET(this->start, start));
            J_S(J_SET(this->duration, duration));
            J_VAR(void*, value, J_X(({ void* c23_receiver = (void*) (variables); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, scene, path); })));
            J_S(J_SET(this->initial, J_X((J_X(java_instanceof(value, "Number")) ? J_X(Number_doubleValue((((Number*) value)))) : 0))));
    }

    GDPositionTweens_SceneTransition* GDPositionTweens_SceneTransition_new(GDSceneGlobals* scene, GDInstructionVariables* variables, const char* name, const char* path, double target, const char* easing, int64_t start, int64_t duration) {
        GDPositionTweens_SceneTransition* this = JAVA_NEW(GDPositionTweens_SceneTransition);
        GDPositionTweens_SceneTransition_init(this, scene, variables, name, path, target, easing, start, duration);
        return this;
    }
    

    // throws Exception
    bool GDPositionTweens_SceneTransition_update(GDPositionTweens_SceneTransition* this, int64_t now) {
            double t = J_X(J_X((J_X(J_F(this->duration) <= 0LL) ? 1 : J_X(JAVA_MIN(1, J_X(JAVA_MAX(0, J_X(((double) (J_X(now - J_F(this->start)))) / J_X(((double) J_F(this->duration)))))))))));
            double value = J_X(J_X((t >= 1.0 ? J_F(this->target) : J_X(J_F(this->initial) + J_X((J_X(J_F(this->target) - J_F(this->initial))) * J_X(GDPositionTweens_eased(t, J_F(this->easing))))))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(this->scene), J_F(this->path), J_X(JAVA_BOX(value))); }));
            return t >= 1.0;
    }


JAVA_REFS_OF(GDPositionTweens_Transition, nullptr, JAVA_FIELD_OFFSET(GDPositionTweens_Transition, layer), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, owner), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, name), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, horizontal), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, distance), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, angular), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, resizing), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, scaling), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, initialScaleX), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, initialScaleY), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, initialSize), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, alpha), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, initialOpacity), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, initialAngle), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, easing), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, start), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, duration), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, destroy), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, advanced), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, otherDistance), JAVA_FIELD_OFFSET(GDPositionTweens_Transition, otherAdvanced), -1);

    
    
    
    

static void GDPositionTweens_Transition_staticInitBody(void) {
}

void GDPositionTweens_Transition_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPositionTweens$Transition", GDPositionTweens_Transition_staticInitBody);
}

void GDPositionTweens_Transition_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPositionTweens_Transition", nullptr);
    java_register_class_name("GDPositionTweens_Transition", "org.allbinary.game.canvas.GDPositionTweens$Transition");
    java_register_method("GDPositionTweens_Transition", "progress", (void*) GDPositionTweens_Transition_progress);
    java_register_method("GDPositionTweens_Transition", "progress(long|)", (void*) GDPositionTweens_Transition_progress);
    java_register_method("GDPositionTweens_Transition", "progress@2", (void*) GDPositionTweens_Transition_progress);
    java_register_method("GDPositionTweens_Transition", "update", (void*) GDPositionTweens_Transition_update);
    java_register_method("GDPositionTweens_Transition", "update(long|)", (void*) GDPositionTweens_Transition_update);
    java_register_method("GDPositionTweens_Transition", "update@2", (void*) GDPositionTweens_Transition_update);
    java_register_method("GDPositionTweens_Transition", "apply", (void*) GDPositionTweens_Transition_apply);
    java_register_method("GDPositionTweens_Transition", "apply(double|)", (void*) GDPositionTweens_Transition_apply);
    java_register_method("GDPositionTweens_Transition", "apply@2", (void*) GDPositionTweens_Transition_apply);
    registered = true;
}

static void GDPositionTweens_Transition_initFields(GDPositionTweens_Transition* this) {
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
        
}
    

    void GDPositionTweens_Transition_init(GDPositionTweens_Transition* this, GDGameLayer* layer, const char* name, bool horizontal, double target, const char* easing, int64_t start, int64_t duration, bool destroy) {
    GDPositionTweens_Transition_register();
    GDPositionTweens_Transition_staticInit();
        GDPositionTweens_Transition_initFields(this);
            J_S(J_SET(this->layer, layer));
            J_S(J_SET(this->owner, J_F(layer->gdObject)));
            J_S(J_SET(this->name, name));
            J_S(J_SET(this->horizontal, horizontal));
            J_S(J_SET(this->distance, J_X(target - ((double) (J_X((horizontal ? J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })) : J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })))))))));
            J_S(J_SET(this->easing, easing));
            J_S(J_SET(this->start, start));
            J_S(J_SET(this->duration, duration));
            J_S(J_SET(this->destroy, destroy));
    }

    GDPositionTweens_Transition* GDPositionTweens_Transition_new(GDGameLayer* layer, const char* name, bool horizontal, double target, const char* easing, int64_t start, int64_t duration, bool destroy) {
        GDPositionTweens_Transition* this = JAVA_NEW(GDPositionTweens_Transition);
        GDPositionTweens_Transition_init(this, layer, name, horizontal, target, easing, start, duration, destroy);
        return this;
    }
    

    double GDPositionTweens_Transition_progress(GDPositionTweens_Transition* this, int64_t now) {
            return J_X(J_X((J_X(J_F(this->duration) <= 0LL) ? 1.0 : J_X(JAVA_MAX(0, J_X(JAVA_MIN(1, J_X(((double) (J_X(now - J_F(this->start)))) / J_X(((double) J_F(this->duration)))))))))));
    }
    

    // throws Exception
    bool GDPositionTweens_Transition_update(GDPositionTweens_Transition* this, int64_t now) {
            if (J_X(J_X(J_L(J_F(this->layer)->gdObject) != J_F(this->owner)) || J_X(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                return true;
            }
            double t = J_X(J_X(((typeof(&GDPositionTweens_Transition_progress)) java_virtual_method(this, "progress", "progress(long|)", (void*) &GDPositionTweens_Transition_progress))(this, now)));
            J_S(((typeof(&GDPositionTweens_Transition_apply)) java_virtual_method(this, "apply", "apply(double|)", (void*) &GDPositionTweens_Transition_apply))(this, J_X(GDPositionTweens_eased(t, J_F(this->easing)))));
            if (J_X(t >= 1.0 && J_F(this->destroy))) {
                J_S(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&GDGameLayer_setDestroyed)) java_virtual_method(c23_receiver, "setDestroyed", "setDestroyed(boolean|)", (void*) &GDGameLayer_setDestroyed))(c23_receiver, true); }));
            }
            return t >= 1.0;
    }
    

    // throws Exception
    void GDPositionTweens_Transition_apply(GDPositionTweens_Transition* this, double progress) {
            int32_t amount = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F(this->distance) * progress))))));
            int32_t delta = J_X(J_X(amount - J_F(this->advanced)));
            J_S(J_SET(this->advanced, amount));
            int32_t otherAmount = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_F(this->otherDistance) * progress))))));
            int32_t otherDelta = J_X(J_X(otherAmount - J_F(this->otherAdvanced)));
            J_S(J_SET(this->otherAdvanced, otherAmount));
            if (J_F(this->scaling)) {
                J_S(J_SET(J_F(this->owner)->scaleX, J_X(((float) (J_X(((double) J_F(this->initialScaleX)) + J_X(J_F(this->distance) * progress)))))));
                J_S(J_SET(J_F(this->owner)->scaleY, J_X(((float) (J_X(((double) J_F(this->initialScaleY)) + J_X(J_F(this->otherDistance) * progress)))))));
                J_S(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
            } else if (J_F(this->resizing)) {
                int32_t dimension = J_X(J_X(JAVA_MAX(0, J_X(J_F(this->initialSize) + amount))));
                J_S(({ void* c23_receiver = (void*) (J_L(J_F(this->layer)->gdObject)); ((typeof(&GDObject_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(c23_receiver, J_X((J_F(this->horizontal) ? dimension : J_L(J_L(J_F(this->layer)->gdObject)->width))), J_X((J_F(this->horizontal) ? J_L(J_L(J_F(this->layer)->gdObject)->height) : dimension))); }));
                J_S(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&GDGameLayer_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize()", (void*) &GDGameLayer_updateSize))(c23_receiver); }));
            } else if (J_F(this->alpha)) {
                J_S(J_SET(J_L(J_F(this->layer)->gdObject)->opacity, J_X(((float) (J_X(((double) J_F(this->initialOpacity)) + J_X(J_F(this->distance) * progress)))))));
                J_S(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
            } else if (J_F(this->angular)) {
                if (delta != 0) {
                    J_S(({ void* c23_receiver = (void*) (J_L(J_F(this->layer)->gdObject)); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_X(((int16_t) (J_X(J_F(this->initialAngle) + amount)))), J_F(this->layer)); }));
                }
            } else if (delta != 0 || otherDelta != 0) {
                J_S(({ auto jo1 = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })) + (J_X((J_F(this->horizontal) ? delta : otherDelta))))); auto jo2 = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })) + (J_X((J_F(this->horizontal) ? otherDelta : delta))))); ({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, jo1, jo2, J_X(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }); }));
                J_S(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
            }
    }


JAVA_REFS_OF(GDPositionTweens_VariableTransition, &GDPositionTweens_Transition_refs, JAVA_FIELD_OFFSET(GDPositionTweens_VariableTransition, variables), JAVA_FIELD_OFFSET(GDPositionTweens_VariableTransition, path), JAVA_FIELD_OFFSET(GDPositionTweens_VariableTransition, initial), JAVA_FIELD_OFFSET(GDPositionTweens_VariableTransition, target), -1);

    
    

static void GDPositionTweens_VariableTransition_staticInitBody(void) {
    GDPositionTweens_Transition_staticInit();
}

void GDPositionTweens_VariableTransition_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPositionTweens$VariableTransition", GDPositionTweens_VariableTransition_staticInitBody);
}

void GDPositionTweens_VariableTransition_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPositionTweens_VariableTransition", "GDPositionTweens_Transition");
    java_register_class_name("GDPositionTweens_VariableTransition", "org.allbinary.game.canvas.GDPositionTweens$VariableTransition");
    java_register_method("GDPositionTweens_VariableTransition", "apply", (void*) GDPositionTweens_VariableTransition_apply);
    java_register_method("GDPositionTweens_VariableTransition", "apply(double|)", (void*) GDPositionTweens_VariableTransition_apply);
    java_register_method("GDPositionTweens_VariableTransition", "apply@2", (void*) GDPositionTweens_VariableTransition_apply);
    registered = true;
}

static void GDPositionTweens_VariableTransition_initFields(GDPositionTweens_VariableTransition* this) {
        
        
        
        
}
    

    void GDPositionTweens_VariableTransition_init(GDPositionTweens_VariableTransition* this, GDGameLayer* layer, const char* name, const char* path, GDInstructionVariables* variables, double target, const char* easing, int64_t start, int64_t duration, bool destroy) {
    GDPositionTweens_VariableTransition_register();
    GDPositionTweens_VariableTransition_staticInit();
            J_S(GDPositionTweens_Transition_init(&this->base, layer, name, true, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })), easing, start, duration, destroy));
            GDPositionTweens_VariableTransition_initFields(this);
            J_S(J_SET(this->variables, variables));
            J_S(J_SET(this->path, path));
            J_S(J_SET(this->target, target));
            J_VAR(void*, value, J_X(({ void* c23_receiver = (void*) (variables); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, J_F(this->base.owner), path); })));
            J_S(J_SET(this->initial, J_X((J_X(java_instanceof(value, "Number")) ? J_X(Number_doubleValue((((Number*) value)))) : 0.0))));
    }

    GDPositionTweens_VariableTransition* GDPositionTweens_VariableTransition_new(GDGameLayer* layer, const char* name, const char* path, GDInstructionVariables* variables, double target, const char* easing, int64_t start, int64_t duration, bool destroy) {
        GDPositionTweens_VariableTransition* this = JAVA_NEW(GDPositionTweens_VariableTransition);
        GDPositionTweens_VariableTransition_init(this, layer, name, path, variables, target, easing, start, duration, destroy);
        return this;
    }
    

    // throws Exception
    void GDPositionTweens_VariableTransition_apply(GDPositionTweens_VariableTransition* this, double progress) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(this->base.owner), J_F(this->path), J_X(JAVA_BOX((J_X((progress == 1.0 ? J_F(this->target) : J_X(J_F(this->initial) + J_X((J_X(J_F(this->target) - J_F(this->initial))) * progress)))))))); }));
    }

