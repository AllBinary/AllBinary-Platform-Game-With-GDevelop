// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDTopDownMotion.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


typedef struct GDTopDownMotion_Motion GDTopDownMotion_Motion;
struct GDTopDownMotion_Motion {
    double vx;
    double vy;
    double remainderX;
    double remainderY;
    double remainderAngle;
    double movementAngle;
    double speedSetting;
    double decelerationSetting;
    int32_t defaultControls;
    int32_t controls;
    int32_t cellSize;
    int32_t offsetX;
    int32_t offsetY;
    bool brakingX;
    bool brakingY;
    bool pixelIsometric;
    bool navigationCollision;
    int32_t targetX;
    int32_t targetY;
    ArrayList* barriers;
};
extern const JavaRefs GDTopDownMotion_Motion_refs;


GDTopDownMotion_Motion* GDTopDownMotion_Motion_new(void);
void GDTopDownMotion_Motion_init(GDTopDownMotion_Motion* this);
#define GDTopDownMotion_Motion_new0 GDTopDownMotion_Motion_new
#define GDTopDownMotion_Motion_init0 GDTopDownMotion_Motion_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTopDownMotion_Motion_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTopDownMotion_Motion_register(void);

JAVA_REFS_OF(GDTopDownMotion, nullptr, JAVA_FIELD_OFFSET(GDTopDownMotion, motions), JAVA_FIELD_OFFSET(GDTopDownMotion, bounds), -1);







static int32_t GDTopDownMotion_stoppingCell(int32_t position, double speed, double deceleration, int32_t cellSize, int32_t offset);

static double GDTopDownMotion_arrivalVelocity(int32_t distance, double limit, double deceleration, double dt);






static GDTopDownMotion_Motion* GDTopDownMotion_motion(GDTopDownMotion* this, GDGameLayer* layer);







static void GDTopDownMotion_pushOut(GDTopDownMotion* this, GDGameLayer* layer, GDGameLayer* obstacle, GDTopDownMotion_Motion* body);

static void GDTopDownMotion_separateRectangle(GDTopDownMotion* this, GDGameLayer* layer, GDTopDownMotion_Motion* body, int32_t minX, int32_t minY, int32_t maxX, int32_t maxY);

static void GDTopDownMotion_resolveOverlap(GDTopDownMotion* this, GDGameLayer* layer, GDTopDownMotion_Motion* body, int32_t left, int32_t right, int32_t top, int32_t bottom);





static void GDTopDownMotion_staticInitBody(void) {
}

void GDTopDownMotion_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDTopDownMotion", GDTopDownMotion_staticInitBody);
}

void GDTopDownMotion_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDTopDownMotion", nullptr);
    java_register_class_name("GDTopDownMotion", "org.allbinary.game.canvas.GDTopDownMotion");
    java_register_method("GDTopDownMotion", "<new>", (void*) GDTopDownMotion_new);
    java_register_method("GDTopDownMotion", "reset", (void*) GDTopDownMotion_reset);
    java_register_method("GDTopDownMotion", "reset()", (void*) GDTopDownMotion_reset);
    java_register_method("GDTopDownMotion", "reset@1", (void*) GDTopDownMotion_reset);
    java_register_method("GDTopDownMotion", "grid", (void*) GDTopDownMotion_grid);
    java_register_method("GDTopDownMotion", "grid(GDGameLayer|int|int|int|)", (void*) GDTopDownMotion_grid);
    java_register_method("GDTopDownMotion", "grid@5", (void*) GDTopDownMotion_grid);
    java_register_method("GDTopDownMotion", "usesGrid", (void*) GDTopDownMotion_usesGrid);
    java_register_method("GDTopDownMotion", "usesGrid(GDGameLayer|)", (void*) GDTopDownMotion_usesGrid);
    java_register_method("GDTopDownMotion", "usesGrid@2", (void*) GDTopDownMotion_usesGrid);
    java_register_method("GDTopDownMotion", "velocity", (void*) GDTopDownMotion_velocity);
    java_register_method("GDTopDownMotion", "velocity(GDGameLayer|boolean|)", (void*) GDTopDownMotion_velocity);
    java_register_method("GDTopDownMotion", "velocity@3", (void*) GDTopDownMotion_velocity);
    java_register_method("GDTopDownMotion", "angle", (void*) GDTopDownMotion_angle);
    java_register_method("GDTopDownMotion", "angle(GDGameLayer|)", (void*) GDTopDownMotion_angle);
    java_register_method("GDTopDownMotion", "angle@2", (void*) GDTopDownMotion_angle);
    java_register_method("GDTopDownMotion", "animateDirection", (void*) GDTopDownMotion_animateDirection);
    java_register_method("GDTopDownMotion", "animateDirection(GDGameLayer|String|int|double|)", (void*) GDTopDownMotion_animateDirection);
    java_register_method("GDTopDownMotion", "animateDirection@5", (void*) GDTopDownMotion_animateDirection);
    java_register_method("GDTopDownMotion", "active", (void*) GDTopDownMotion_active);
    java_register_method("GDTopDownMotion", "active(GDGameLayer|GDInstructionState|String|)", (void*) GDTopDownMotion_active);
    java_register_method("GDTopDownMotion", "active@4", (void*) GDTopDownMotion_active);
    java_register_method("GDTopDownMotion", "usePixelIsometry", (void*) GDTopDownMotion_usePixelIsometry);
    java_register_method("GDTopDownMotion", "usePixelIsometry(GDGameLayer|)", (void*) GDTopDownMotion_usePixelIsometry);
    java_register_method("GDTopDownMotion", "usePixelIsometry@2", (void*) GDTopDownMotion_usePixelIsometry);
    java_register_method("GDTopDownMotion", "needsBounds", (void*) GDTopDownMotion_needsBounds);
    java_register_method("GDTopDownMotion", "needsBounds()", (void*) GDTopDownMotion_needsBounds);
    java_register_method("GDTopDownMotion", "needsBounds@1", (void*) GDTopDownMotion_needsBounds);
    java_register_method("GDTopDownMotion", "registerBounds", (void*) GDTopDownMotion_registerBounds);
    java_register_method("GDTopDownMotion", "registerBounds(String|int|double|double|double[][]|)", (void*) GDTopDownMotion_registerBounds);
    java_register_method("GDTopDownMotion", "registerBounds@6", (void*) GDTopDownMotion_registerBounds);
    java_register_method("GDTopDownMotion", "motion", (void*) GDTopDownMotion_motion);
    java_register_method("GDTopDownMotion", "motion(GDGameLayer|)", (void*) GDTopDownMotion_motion);
    java_register_method("GDTopDownMotion", "motion@2", (void*) GDTopDownMotion_motion);
    java_register_method("GDTopDownMotion", "movingAround", (void*) GDTopDownMotion_movingAround);
    java_register_method("GDTopDownMotion", "movingAround(GDGameLayer|double|double|)", (void*) GDTopDownMotion_movingAround);
    java_register_method("GDTopDownMotion", "movingAround@4", (void*) GDTopDownMotion_movingAround);
    java_register_method("GDTopDownMotion", "moving", (void*) GDTopDownMotion_moving);
    java_register_method("GDTopDownMotion", "moving(GDGameLayer|)", (void*) GDTopDownMotion_moving);
    java_register_method("GDTopDownMotion", "moving@2", (void*) GDTopDownMotion_moving);
    java_register_method("GDTopDownMotion", "remappedControls", (void*) GDTopDownMotion_remappedControls);
    java_register_method("GDTopDownMotion", "remappedControls(GDGameLayer|GDInstructionState|String|String|String|String|String|)", (void*) GDTopDownMotion_remappedControls);
    java_register_method("GDTopDownMotion", "remappedControls@8", (void*) GDTopDownMotion_remappedControls);
    java_register_method("GDTopDownMotion", "control", (void*) GDTopDownMotion_control);
    java_register_method("GDTopDownMotion", "control(GDGameLayer|String|)", (void*) GDTopDownMotion_control);
    java_register_method("GDTopDownMotion", "control@3", (void*) GDTopDownMotion_control);
    java_register_method("GDTopDownMotion", "useNavigationCollision", (void*) GDTopDownMotion_useNavigationCollision);
    java_register_method("GDTopDownMotion", "useNavigationCollision(GDGameLayer|)", (void*) GDTopDownMotion_useNavigationCollision);
    java_register_method("GDTopDownMotion", "useNavigationCollision@2", (void*) GDTopDownMotion_useNavigationCollision);
    java_register_method("GDTopDownMotion", "separate", (void*) GDTopDownMotion_separate);
    java_register_method("GDTopDownMotion", "separate(GDGameLayer|GDGameLayer|)", (void*) GDTopDownMotion_separate);
    java_register_method("GDTopDownMotion", "separate@3", (void*) GDTopDownMotion_separate);
    java_register_method("GDTopDownMotion", "pushOut", (void*) GDTopDownMotion_pushOut);
    java_register_method("GDTopDownMotion", "pushOut(GDGameLayer|GDGameLayer|GDTopDownMotion_Motion|)", (void*) GDTopDownMotion_pushOut);
    java_register_method("GDTopDownMotion", "pushOut@4", (void*) GDTopDownMotion_pushOut);
    java_register_method("GDTopDownMotion", "separateRectangle", (void*) GDTopDownMotion_separateRectangle);
    java_register_method("GDTopDownMotion", "separateRectangle(GDGameLayer|GDTopDownMotion_Motion|int|int|int|int|)", (void*) GDTopDownMotion_separateRectangle);
    java_register_method("GDTopDownMotion", "separateRectangle@7", (void*) GDTopDownMotion_separateRectangle);
    java_register_method("GDTopDownMotion", "resolveOverlap", (void*) GDTopDownMotion_resolveOverlap);
    java_register_method("GDTopDownMotion", "resolveOverlap(GDGameLayer|GDTopDownMotion_Motion|int|int|int|int|)", (void*) GDTopDownMotion_resolveOverlap);
    java_register_method("GDTopDownMotion", "resolveOverlap@7", (void*) GDTopDownMotion_resolveOverlap);
    java_register_method("GDTopDownMotion", "ignoreDefaultControls", (void*) GDTopDownMotion_ignoreDefaultControls);
    java_register_method("GDTopDownMotion", "ignoreDefaultControls(GDGameLayer|boolean|)", (void*) GDTopDownMotion_ignoreDefaultControls);
    java_register_method("GDTopDownMotion", "ignoreDefaultControls@3", (void*) GDTopDownMotion_ignoreDefaultControls);
    java_register_method("GDTopDownMotion", "setting", (void*) GDTopDownMotion_setting);
    java_register_method("GDTopDownMotion", "setting(GDGameLayer|boolean|double|)", (void*) GDTopDownMotion_setting);
    java_register_method("GDTopDownMotion", "setting@4", (void*) GDTopDownMotion_setting);
    java_register_method("GDTopDownMotion", "configure", (void*) GDTopDownMotion_configure);
    java_register_method("GDTopDownMotion", "configure(GDGameLayer|boolean|double|)", (void*) GDTopDownMotion_configure);
    java_register_method("GDTopDownMotion", "configure@4", (void*) GDTopDownMotion_configure);
    java_register_method("GDTopDownMotion", "step", (void*) GDTopDownMotion_step);
    java_register_method("GDTopDownMotion", "step(GDGameLayer|GDInstructionState|long|boolean|boolean|double|double|double|boolean|double|double|double|)", (void*) GDTopDownMotion_step);
    java_register_method("GDTopDownMotion", "step@13", (void*) GDTopDownMotion_step);
    registered = true;
}

static void GDTopDownMotion_initFields(GDTopDownMotion* this) {
    J_S(J_SET(this->motions, J_X(WeakHashMap_new())));
    J_S(J_SET(this->bounds, J_X(HashMap_new())));
}

void GDTopDownMotion_init(GDTopDownMotion* this) {
    GDTopDownMotion_register();
    GDTopDownMotion_staticInit();
    GDTopDownMotion_initFields(this);
}

GDTopDownMotion* GDTopDownMotion_new(void) {
    GDTopDownMotion* this = JAVA_NEW(GDTopDownMotion);
    GDTopDownMotion_init(this);
    return this;
}


void GDTopDownMotion_reset(GDTopDownMotion* this) {
        J_S(WeakHashMap_clear(J_F(this->motions)));
        J_S(HashMap_clear(J_F(this->bounds)));
}


void GDTopDownMotion_grid(GDTopDownMotion* this, GDGameLayer* layer, int32_t cellSize, int32_t offsetX, int32_t offsetY) {
        J_VAR(GDTopDownMotion_Motion*, motion, J_X(GDTopDownMotion_motion(this, layer)));
        J_S(J_SET(motion->cellSize, cellSize));
        J_S(J_SET(motion->offsetX, offsetX));
        J_S(J_SET(motion->offsetY, offsetY));
}


bool GDTopDownMotion_usesGrid(GDTopDownMotion* this, GDGameLayer* layer) {
        return J_X(J_X(J_X(WeakHashMap_containsKey(J_F(this->motions), layer)) && J_X(J_L((J_X(((GDTopDownMotion_Motion*) J_X(WeakHashMap_get(J_F(this->motions), layer)))))->cellSize) > 0)));
}


double GDTopDownMotion_velocity(GDTopDownMotion* this, GDGameLayer* layer, bool horizontal) {
        J_VAR(GDTopDownMotion_Motion*, motion, J_X(GDTopDownMotion_motion(this, layer)));
        return J_X(J_X((horizontal ? J_F(motion->vx) : J_F(motion->vy))));
}


double GDTopDownMotion_angle(GDTopDownMotion* this, GDGameLayer* layer) {
        return J_X(J_L(J_X(GDTopDownMotion_motion(this, layer))->movementAngle));
}


static int32_t GDTopDownMotion_stoppingCell(int32_t position, double speed, double deceleration, int32_t cellSize, int32_t offset) {
    GDTopDownMotion_staticInit();
        double distance = J_X(J_X((deceleration > 0.0 ? J_X(J_X(speed * J_X(JAVA_ABS(speed))) / (2.0 * deceleration)) : 0)));
        double index = (((double) (position - offset)) + distance) / ((double) cellSize);
        return J_X(J_X(offset + J_X(cellSize * J_X(java_double_to_int32((J_X((speed < 0.0 ? J_X(floor(index)) : J_X(ceil(index))))))))));
}


static double GDTopDownMotion_arrivalVelocity(int32_t distance, double limit, double deceleration, double dt) {
    GDTopDownMotion_staticInit();
        if (dt <= 0.0) {
            return 0.0;
        }
        double speed = J_X(J_X((deceleration > 0.0 ? J_X(JAVA_MIN(limit, J_X(sqrt(J_X(2.0 * deceleration * J_X(JAVA_ABS(distance))))))) : limit)));
        return J_X(J_X(java_math_copySign(J_X(JAVA_MIN(speed, J_X(J_X(JAVA_ABS(distance)) / dt))), distance)));
}


// throws Exception
void GDTopDownMotion_animateDirection(GDTopDownMotion* this, GDGameLayer* layer, const char* prefix, int32_t directions, double offset) {
        J_VAR(GDTopDownMotion_Motion*, body, J_X(GDTopDownMotion_motion(this, layer)));
        if (J_X(directions < 1 || J_X(!J_X(((typeof(&GDTopDownMotion_moving)) java_virtual_method(this, "moving", "moving(GDGameLayer|)", (void*) &GDTopDownMotion_moving))(this, layer))))) {
            return;
        }
        double degrees = J_X(J_X(J_X(((J_X(atan2(J_F(body->vy), J_F(body->vx)))) * 180.0 / 3.14159265358979323846)) - offset));
        int32_t heading = J_X(J_X(java_math_floorMod(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(degrees * ((double) directions) / 360.0)))), directions)));
        J_VAR(const char*, animation, J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_getAnimation)) java_virtual_method(c23_receiver, "getAnimation", "getAnimation(String|)", (void*) &GDObject_getAnimation))(c23_receiver, J_X(java_concat(prefix, java_string_of(heading)))); })));
        if (J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_setAnimation)) java_virtual_method(c23_receiver, "setAnimation", "setAnimation(String|)", (void*) &GDObject_setAnimation))(c23_receiver, animation); }))) {
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_resetAnimation)) java_virtual_method(c23_receiver, "resetAnimation", "resetAnimation()", (void*) &GDGameLayer_resetAnimation))(c23_receiver); }));
        }
}


bool GDTopDownMotion_active(GDTopDownMotion* this, GDGameLayer* layer, GDInstructionState* state, const char* behavior) {
        if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_enabled)) java_virtual_method(c23_receiver, "enabled", "enabled(GDGameLayer|String|)", (void*) &GDInstructionState_enabled))(c23_receiver, layer, behavior); }))) {
            return true;
        }
        J_VAR(GDTopDownMotion_Motion*, body, J_X(GDTopDownMotion_motion(this, layer)));
        J_S(J_SET(body->controls, 0));
        J_S(J_SET(body->vx, 0));
        J_S(J_SET(body->vy, 0));
        J_S(J_SET(body->remainderX, 0));
        J_S(J_SET(body->remainderY, 0));
        J_S(J_SET(body->brakingX, false));
        J_S(J_SET(body->brakingY, false));
        J_S(ArrayList_clear(J_F(body->barriers)));
        return false;
}


void GDTopDownMotion_usePixelIsometry(GDTopDownMotion* this, GDGameLayer* layer) {
        J_S(J_SET(J_X(GDTopDownMotion_motion(this, layer))->pixelIsometric, true));
}


bool GDTopDownMotion_needsBounds(GDTopDownMotion* this) {
        return J_X(J_X(HashMap_isEmpty(J_F(this->bounds))));
}


void GDTopDownMotion_registerBounds(GDTopDownMotion* this, const char* name, int32_t animation, double originX, double originY, double** polygons) {
        J_VAR(ArrayList*, rectangles, J_X(ArrayList_new()));
        {
            J_VAR(void*, java_iterable_7, (void*) (polygons));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(double*, points, java_iterator_7 == nullptr ? J_F(((double**) java_iterable_7)[java_index_7]) : (double*) java_iterator_next(java_iterator_7));
            if (J_X(J_X(java_array_length(points)) < 6)) {
                continue;
            }
            double left = J_X(J_F((*JAVA_AT(points, 0))));
            double right = left;
            double top = J_X(J_F((*JAVA_AT(points, 1))));
            double bottom = top;
            for (int32_t i = 2; J_X(i < J_X(java_array_length(points))); i += 2) {
                J_S(left = J_X(JAVA_MIN(left, J_F((*JAVA_AT(points, i))))));
                J_S(right = J_X(JAVA_MAX(right, J_F((*JAVA_AT(points, i))))));
                J_S(top = J_X(JAVA_MIN(top, J_F((*JAVA_AT(points, i + 1))))));
                J_S(bottom = J_X(JAVA_MAX(bottom, J_F((*JAVA_AT(points, i + 1))))));
            }
            if (right > left && bottom > top) {
                J_S(ArrayList_add(rectangles, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 4, (int32_t[]){ J_X(java_double_to_int32(J_X(floor(left - originX)))), J_X(java_double_to_int32(J_X(floor(top - originY)))), J_X(java_double_to_int32(J_X(ceil(right - originX)))), J_X(java_double_to_int32(J_X(ceil(bottom - originY)))) })))));
            }
            }
        }
        J_S(HashMap_put(J_F(this->bounds), J_X(java_concat(J_X(java_concat(name, "/")), java_string_of(animation))), J_X(ArrayList_toArray(rectangles, J_X(JAVA_ARRAY_NEW(int32_t*, 0))))));
}


static GDTopDownMotion_Motion* GDTopDownMotion_motion(GDTopDownMotion* this, GDGameLayer* layer) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), layer)))) {
            J_S(WeakHashMap_put(J_F(this->motions), layer, J_X(GDTopDownMotion_Motion_new())));
        }
        return J_X(J_X(WeakHashMap_get(J_F(this->motions), layer)));
}


bool GDTopDownMotion_movingAround(GDTopDownMotion* this, GDGameLayer* layer, double center, double tolerance) {
        if (J_X(!J_X(((typeof(&GDTopDownMotion_moving)) java_virtual_method(this, "moving", "moving(GDGameLayer|)", (void*) &GDTopDownMotion_moving))(this, layer)))) {
            return false;
        }
        J_VAR(GDTopDownMotion_Motion*, body, J_X(GDTopDownMotion_motion(this, layer)));
        double delta = J_X(J_X(J_X(((J_X(atan2(J_F(body->vy), J_F(body->vx)))) * 180.0 / 3.14159265358979323846)) - center));
        return J_X(J_X(J_X(JAVA_ABS(J_X(java_math_IEEEremainder(delta, 360.0)))) <= tolerance));
}


bool GDTopDownMotion_moving(GDTopDownMotion* this, GDGameLayer* layer) {
        J_VAR(GDTopDownMotion_Motion*, body, J_X(WeakHashMap_get(J_F(this->motions), layer)));
        return J_X(J_X(body != nullptr && (J_X(J_X(J_F(body->vx) != 0) || J_X(J_F(body->vy) != 0)))));
}


void GDTopDownMotion_remappedControls(GDTopDownMotion* this, GDGameLayer* layer, GDInstructionState* state, const char* behavior, const char* up, const char* left, const char* down, const char* right) {
        if (J_X(!J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_enabled)) java_virtual_method(c23_receiver, "enabled", "enabled(GDGameLayer|String|)", (void*) &GDInstructionState_enabled))(c23_receiver, layer, behavior); })))) {
            return;
        }
        if (J_X(J_X(!J_X((up[0] == '\0'))) && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, up); })))) {
            J_S(((typeof(&GDTopDownMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDTopDownMotion_control))(this, layer, "Up"));
        }
        if (J_X(J_X(!J_X((left[0] == '\0'))) && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, left); })))) {
            J_S(((typeof(&GDTopDownMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDTopDownMotion_control))(this, layer, "Left"));
        }
        if (J_X(J_X(!J_X((down[0] == '\0'))) && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, down); })))) {
            J_S(((typeof(&GDTopDownMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDTopDownMotion_control))(this, layer, "Down"));
        }
        if (J_X(J_X(!J_X((right[0] == '\0'))) && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, right); })))) {
            J_S(((typeof(&GDTopDownMotion_control)) java_virtual_method(this, "control", "control(GDGameLayer|String|)", (void*) &GDTopDownMotion_control))(this, layer, "Right"));
        }
}


void GDTopDownMotion_control(GDTopDownMotion* this, GDGameLayer* layer, const char* name) {
        J_VAR(GDTopDownMotion_Motion*, body, J_X(GDTopDownMotion_motion(this, layer)));
        if (J_X(java_string_equalsIgnoreCase("Left", name))) {
            body->controls |= 1;
        }
        if (J_X(java_string_equalsIgnoreCase("Right", name))) {
            body->controls |= 2;
        }
        if (J_X(java_string_equalsIgnoreCase("Up", name))) {
            body->controls |= 4;
        }
        if (J_X(java_string_equalsIgnoreCase("Down", name))) {
            body->controls |= 8;
        }
}


void GDTopDownMotion_useNavigationCollision(GDTopDownMotion* this, GDGameLayer* layer) {
        J_S(J_SET(J_X(GDTopDownMotion_motion(this, layer))->navigationCollision, true));
}


void GDTopDownMotion_separate(GDTopDownMotion* this, GDGameLayer* layer, GDGameLayer* obstacle) {
        J_VAR(GDTopDownMotion_Motion*, body, J_X(GDTopDownMotion_motion(this, layer)));
        if (J_X(!J_X(ArrayList_contains(J_F(body->barriers), obstacle)))) {
            J_S(ArrayList_add(J_F(body->barriers), obstacle));
        }
        J_S(GDTopDownMotion_pushOut(this, layer, obstacle, body));
}


static void GDTopDownMotion_pushOut(GDTopDownMotion* this, GDGameLayer* layer, GDGameLayer* obstacle, GDTopDownMotion_Motion* body) {
        J_VAR(int32_t*, surfaces, J_F(obstacle->tileSurfaces));
        if (J_X(surfaces != J_LS(GDGameLayer_staticInit(), GDGameLayer_NO_TILE_SURFACES))) {
            for (int32_t i = 0; J_X(i < J_X(java_array_length(surfaces))); i += 4) {
                J_S(({ auto jo1 = J_X(J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo4 + J_F((*JAVA_AT(surfaces, i))); }))); auto jo2 = J_X(J_X(({ auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo5 + J_F((*JAVA_AT(surfaces, i + 1))); }))); auto jo3 = J_X(J_X(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo6 + J_F((*JAVA_AT(surfaces, i + 2))); }))); GDTopDownMotion_separateRectangle(this, layer, body, jo1, jo2, jo3, J_X(({ auto jo7 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo7 + J_F((*JAVA_AT(surfaces, i + 3))); }))); }));
            }
            return;
        }
        J_VAR(const char*, key, J_X(java_concat(J_X(java_concat(J_L(J_F(obstacle->gdObject)->name), "/")), java_string_of(J_L(J_F(obstacle->gdObject)->animation)))));
        if (J_X(HashMap_containsKey(J_F(this->bounds), key))) {
            {
                J_VAR(void*, java_iterable_10, (void*) (J_X(HashMap_get(J_F(this->bounds), key))));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(int32_t*, rectangle, java_iterator_10 == nullptr ? J_F(((int32_t**) java_iterable_10)[java_index_10]) : (int32_t*) java_iterator_next(java_iterator_10));
                J_S(({ auto jo13 = J_X(J_X(({ auto jo16 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo16 + J_F((*JAVA_AT(rectangle, 0))); }))); auto jo14 = J_X(J_X(({ auto jo17 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo17 + J_F((*JAVA_AT(rectangle, 1))); }))); auto jo15 = J_X(J_X(({ auto jo18 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo18 + J_F((*JAVA_AT(rectangle, 2))); }))); GDTopDownMotion_separateRectangle(this, layer, body, jo13, jo14, jo15, J_X(({ auto jo19 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo19 + J_F((*JAVA_AT(rectangle, 3))); }))); }));
                }
            }
        } else {
            J_S(({ auto jo8 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); auto jo9 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); auto jo10 = J_X(J_X(({ auto jo11 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo11 + J_L(J_F(obstacle->gdObject)->width); }))); GDTopDownMotion_separateRectangle(this, layer, body, jo8, jo9, jo10, J_X(({ auto jo12 = J_X(J_X(({ void* c23_receiver = (void*) (obstacle); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo12 + J_L(J_F(obstacle->gdObject)->height); }))); }));
        }
}


static void GDTopDownMotion_separateRectangle(GDTopDownMotion* this, GDGameLayer* layer, GDTopDownMotion_Motion* body, int32_t minX, int32_t minY, int32_t maxX, int32_t maxY) {
        int32_t x = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })));
        int32_t y = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })));
        J_VAR(const char*, key, J_X(java_concat(J_X(java_concat(J_L(J_F(layer->gdObject)->name), "/")), java_string_of(J_L(J_F(layer->gdObject)->animation)))));
        J_VAR(int32_t**, shapes, J_X(HashMap_get(J_F(this->bounds), key)));
        if (shapes != nullptr) {
            {
                J_VAR(void*, java_iterable_10, (void*) (shapes));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(int32_t*, shape, java_iterator_10 == nullptr ? J_F(((int32_t**) java_iterable_10)[java_index_10]) : (int32_t*) java_iterator_next(java_iterator_10));
                J_S(({ auto jo1 = J_X(J_X(J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); jo4 + J_F((*JAVA_AT(shape, 2))); })) - minX)); auto jo2 = J_X(J_X(({ auto jo5 = J_X(J_X(maxX - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })))); jo5 - J_F((*JAVA_AT(shape, 0))); }))); auto jo3 = J_X(J_X(J_X(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); jo6 + J_F((*JAVA_AT(shape, 3))); })) - minY)); GDTopDownMotion_resolveOverlap(this, layer, body, jo1, jo2, jo3, J_X(({ auto jo7 = J_X(J_X(maxY - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })))); jo7 - J_F((*JAVA_AT(shape, 1))); }))); }));
                }
            }
        } else {
            J_S(GDTopDownMotion_resolveOverlap(this, layer, body, J_X(J_X(x + J_L(J_F(layer->gdObject)->width)) - minX), maxX - x, J_X(J_X(y + J_L(J_F(layer->gdObject)->height)) - minY), maxY - y));
        }
}


static void GDTopDownMotion_resolveOverlap(GDTopDownMotion* this, GDGameLayer* layer, GDTopDownMotion_Motion* body, int32_t left, int32_t right, int32_t top, int32_t bottom) {
        int32_t x = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })));
        int32_t y = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })));
        if (left <= 0 || right <= 0 || top <= 0 || bottom <= 0) {
            return;
        }
        if (J_X(J_X(JAVA_MIN(left, right)) < J_X(JAVA_MIN(top, bottom)))) {
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, x + ((left < right ? -left : right)), y, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }));
            J_S(J_SET(body->vx, 0));
            J_S(J_SET(body->remainderX, 0));
        } else {
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, x, y + ((top < bottom ? -top : bottom)), J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }));
            J_S(J_SET(body->vy, 0));
            J_S(J_SET(body->remainderY, 0));
        }
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
}


void GDTopDownMotion_ignoreDefaultControls(GDTopDownMotion* this, GDGameLayer* layer, bool ignore) {
        J_S(J_SET(J_X(GDTopDownMotion_motion(this, layer))->defaultControls, (ignore ? 0 : 1)));
}


double GDTopDownMotion_setting(GDTopDownMotion* this, GDGameLayer* layer, bool speed, double initial) {
        J_VAR(GDTopDownMotion_Motion*, motion, J_X(GDTopDownMotion_motion(this, layer)));
        double setting = J_X(J_X((speed ? J_F(motion->speedSetting) : J_F(motion->decelerationSetting))));
        return (setting < 0.0 ? initial : setting);
}


void GDTopDownMotion_configure(GDTopDownMotion* this, GDGameLayer* layer, bool speed, double value) {
        if (speed) {
            J_S(J_SET(J_X(GDTopDownMotion_motion(this, layer))->speedSetting, J_X(JAVA_MAX(0, value))));
        } else {
            J_S(J_SET(J_X(GDTopDownMotion_motion(this, layer))->decelerationSetting, J_X(JAVA_MAX(0, value))));
        }
}


// throws Exception
void GDTopDownMotion_step(GDTopDownMotion* this, GDGameLayer* layer, GDInstructionState* state, int64_t elapsed, bool initialControls, bool diagonals, double defaultSpeed, double acceleration, double defaultDeceleration, bool rotate, double turnRate, double offset, double movementOffset) {
        J_VAR(GDTopDownMotion_Motion*, body, J_X(GDTopDownMotion_motion(this, layer)));
        double speed = J_X(J_X((J_X(J_F(body->speedSetting) < 0) ? defaultSpeed : J_F(body->speedSetting))));
        bool defaults = J_X(J_X(((bool) (J_X(J_F(body->defaultControls) < 0) ? initialControls : J_X(J_F(body->defaultControls) == 1)))));
        double deceleration = J_X(J_X((J_X(J_F(body->decelerationSetting) < 0) ? defaultDeceleration : J_F(body->decelerationSetting))));
        double dt = J_X(J_X(J_X(JAVA_MAX(0, elapsed)) * 0.001));
        int32_t keys = J_X(J_F(body->controls));
        J_S(J_SET(body->controls, 0));
        int32_t x = J_X(J_X(({ auto jo1 = J_X((J_X((J_X((keys & 2) != 0 || J_X(defaults && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Right"); })))) ? 1 : 0)))); jo1 - (J_X((J_X((keys & 1) != 0 || J_X(defaults && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Left"); })))) ? 1 : 0))); })));
        int32_t y = J_X(J_X((!diagonals && x != 0 ? 0 : J_X(({ auto jo2 = J_X((J_X((J_X((keys & 8) != 0 || J_X(defaults && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Down"); })))) ? 1 : 0)))); jo2 - (J_X((J_X((keys & 4) != 0 || J_X(defaults && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Up"); })))) ? 1 : 0))); })))));
        bool grid = J_X(J_X(J_X(J_F(body->cellSize) > 0) && movementOffset == 0.0));
        bool brakeX = J_X(J_X(grid && x == 0 && J_X(J_X(JAVA_ABS(J_F(body->vx))) > 0.00001)));
        bool brakeY = J_X(J_X(grid && y == 0 && J_X(J_X(JAVA_ABS(J_F(body->vy))) > 0.00001)));
        if (J_X(brakeX && J_X(!J_F(body->brakingX)))) {
            J_S(J_SET(body->targetX, J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); GDTopDownMotion_stoppingCell(jo3, J_F(body->vx), deceleration, J_F(body->cellSize), J_F(body->offsetX)); }))));
        }
        if (J_X(brakeY && J_X(!J_F(body->brakingY)))) {
            J_S(J_SET(body->targetY, J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); GDTopDownMotion_stoppingCell(jo4, J_F(body->vy), deceleration, J_F(body->cellSize), J_F(body->offsetY)); }))));
        }
        J_S(J_SET(body->brakingX, brakeX));
        J_S(J_SET(body->brakingY, brakeY));
        bool active = x != 0 || y != 0;
        double heading = J_X(J_X(J_X(atan2(y, x)) + J_X(((movementOffset) * 3.14159265358979323846 / 180.0))));
        double goalX = J_X(J_X((active ? J_X(speed * J_X(cos(heading))) : 0)));
        double goalY = J_X(J_X((active ? J_X(speed * J_X(sin(heading))) : 0)));
        double difference = J_X(J_X(hypot(J_X(goalX - J_F(body->vx)), J_X(goalY - J_F(body->vy)))));
        double limit = dt * ((active ? acceleration : deceleration));
        if (difference <= limit) {
            J_S(J_SET(body->vx, goalX));
            J_S(J_SET(body->vy, goalY));
        } else {
            J_S(body->vx = JAVA_NARROW(body->vx, body->vx + (J_X(J_X((J_X(goalX - J_F(body->vx))) * limit) / difference))));
            J_S(body->vy = JAVA_NARROW(body->vy, body->vy + (J_X(J_X((J_X(goalY - J_F(body->vy))) * limit) / difference))));
        }
        if (brakeX) {
            J_S(J_SET(body->vx, J_X(GDTopDownMotion_arrivalVelocity(J_X(({ auto jo5 = J_X(J_F(body->targetX)); jo5 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); })), speed, deceleration, dt))));
            if (!diagonals) {
                J_S(J_SET(body->vy, 0));
            }
        }
        if (brakeY) {
            J_S(J_SET(body->vy, J_X(GDTopDownMotion_arrivalVelocity(J_X(({ auto jo6 = J_X(J_F(body->targetY)); jo6 - J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })); })), speed, deceleration, dt))));
            if (!diagonals) {
                J_S(J_SET(body->vx, 0));
            }
        }
        if (J_X(!J_X(((typeof(&GDTopDownMotion_moving)) java_virtual_method(this, "moving", "moving(GDGameLayer|)", (void*) &GDTopDownMotion_moving))(this, layer)))) {
            J_S(ArrayList_clear(J_F(body->barriers)));
            return;
        }
        J_S(J_SET(body->movementAngle, J_X(((J_X(atan2(J_F(body->vy), J_F(body->vx)))) * 180.0 / 3.14159265358979323846))));
        if (J_F(body->pixelIsometric)) {
            double projected = J_X(J_X(J_X(sqrt(0.5)) * dt));
            J_S(body->remainderX = JAVA_NARROW(body->remainderX, body->remainderX + (J_X((J_X(J_F(body->vx) - J_F(body->vy))) * projected))));
            J_S(body->remainderY = JAVA_NARROW(body->remainderY, body->remainderY + (J_X(J_X((J_X(J_F(body->vx) + J_F(body->vy))) * projected) * 0.5))));
        } else {
            J_S(body->remainderX = JAVA_NARROW(body->remainderX, body->remainderX + (J_X(J_F(body->vx) * dt))));
            J_S(body->remainderY = JAVA_NARROW(body->remainderY, body->remainderY + (J_X(J_F(body->vy) * dt))));
        }
        int32_t dx = J_X(J_X(JAVA_TO_INT32(J_F(body->remainderX))));
        int32_t dy = J_X(J_X(JAVA_TO_INT32(J_F(body->remainderY))));
        body->remainderX -= dx;
        body->remainderY -= dy;
        if (rotate) {
            double diff = J_X(J_X(java_math_IEEEremainder(J_X(J_X(J_X(((J_X(atan2(J_F(body->vy), J_F(body->vx)))) * 180.0 / 3.14159265358979323846)) + offset) - ((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })))), 360)));
            J_S(body->remainderAngle = JAVA_NARROW(body->remainderAngle, body->remainderAngle + (J_X(JAVA_MAX(-turnRate * dt, J_X(JAVA_MIN(diff, turnRate * dt)))))));
            int32_t change = J_X(J_X(JAVA_TO_INT32(J_F(body->remainderAngle))));
            body->remainderAngle -= change;
            if (change != 0) {
                J_S(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_X(((int16_t) (J_X(((int32_t) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) + change)))), layer); }));
            }
        }
        if (J_X(brakeX && J_X(({ auto jo7 = J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })) + dx)); (bool) (jo7 == J_F(body->targetX)); })))) {
            J_S(J_SET(body->vx, 0));
            J_S(J_SET(body->remainderX, 0));
        }
        if (J_X(brakeY && J_X(({ auto jo8 = J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })) + dy)); (bool) (jo8 == J_F(body->targetY)); })))) {
            J_S(J_SET(body->vy, 0));
            J_S(J_SET(body->remainderY, 0));
        }
        int32_t nextX = J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })) + dx));
        int32_t nextY = J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })) + dy));
        if (J_X(J_F(body->navigationCollision) && J_X(!J_X(({ void* c23_receiver = (void*) (J_F(state->navigation)); ((typeof(&GDPathMotion_traversable)) java_virtual_method(c23_receiver, "traversable", "traversable(int|int|)", (void*) &GDPathMotion_traversable))(c23_receiver, nextX, nextY); }))))) {
            if (J_X(({ auto jo9 = J_X(J_F(state->navigation)); ({ void* c23_receiver = (void*) (jo9); ((typeof(&GDPathMotion_traversable)) java_virtual_method(c23_receiver, "traversable", "traversable(int|int|)", (void*) &GDPathMotion_traversable))(c23_receiver, nextX, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); }); }))) {
                J_S(nextY = J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })));
            } else if (J_X(({ auto jo10 = J_X(J_F(state->navigation)); ({ void* c23_receiver = (void*) (jo10); ((typeof(&GDPathMotion_traversable)) java_virtual_method(c23_receiver, "traversable", "traversable(int|int|)", (void*) &GDPathMotion_traversable))(c23_receiver, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })), nextY); }); }))) {
                J_S(nextX = J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })));
            } else {
                J_S(nextX = J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })));
                J_S(nextY = J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })));
            }
        }
        J_S(J_SET(body->navigationCollision, false));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, nextX, nextY, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, elapsed); }));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(body->barriers)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, barrier, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (barrier); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                J_S(GDTopDownMotion_pushOut(this, layer, barrier, body));
            }
            }
        }
        J_S(ArrayList_clear(J_F(body->barriers)));
}


JAVA_REFS_OF(GDTopDownMotion_Motion, nullptr, JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, vx), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, vy), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, remainderX), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, remainderY), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, remainderAngle), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, movementAngle), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, speedSetting), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, decelerationSetting), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, defaultControls), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, controls), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, cellSize), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, offsetX), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, offsetY), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, brakingX), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, brakingY), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, pixelIsometric), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, navigationCollision), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, targetX), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, targetY), JAVA_FIELD_OFFSET(GDTopDownMotion_Motion, barriers), -1);


static void GDTopDownMotion_Motion_staticInitBody(void) {
}

void GDTopDownMotion_Motion_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDTopDownMotion$Motion", GDTopDownMotion_Motion_staticInitBody);
}

void GDTopDownMotion_Motion_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDTopDownMotion_Motion", nullptr);
    java_register_class_name("GDTopDownMotion_Motion", "org.allbinary.game.canvas.GDTopDownMotion$Motion");
    java_register_method("GDTopDownMotion_Motion", "<new>", (void*) GDTopDownMotion_Motion_new);
    registered = true;
}

static void GDTopDownMotion_Motion_initFields(GDTopDownMotion_Motion* this) {
        
        
        
        
        
        
        J_S(J_SET(this->speedSetting, ((double) (-1))));
        J_S(J_SET(this->decelerationSetting, ((double) (-1))));
        J_S(J_SET(this->defaultControls, -1));
        
        
        
        
        
        
        
        
        
        
        J_S(J_SET(this->barriers, J_X(ArrayList_new())));
}

void GDTopDownMotion_Motion_init(GDTopDownMotion_Motion* this) {
    GDTopDownMotion_Motion_register();
    GDTopDownMotion_Motion_staticInit();
    GDTopDownMotion_Motion_initFields(this);
}

GDTopDownMotion_Motion* GDTopDownMotion_Motion_new(void) {
    GDTopDownMotion_Motion* this = JAVA_NEW(GDTopDownMotion_Motion);
    GDTopDownMotion_Motion_init(this);
    return this;
}

