// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDEventForces.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/util/BasicArrayList.h"


typedef struct GDEventForces_Motion GDEventForces_Motion;
struct GDEventForces_Motion {
    double vx;
    double vy;
    double xFraction;
    double yFraction;
    double angleFraction;
    int64_t impulseFrame;
    double frameX;
    double frameY;
};
extern const JavaRefs GDEventForces_Motion_refs;


GDEventForces_Motion* GDEventForces_Motion_new(void);
void GDEventForces_Motion_init(GDEventForces_Motion* this);
#define GDEventForces_Motion_new0 GDEventForces_Motion_new
#define GDEventForces_Motion_init0 GDEventForces_Motion_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDEventForces_Motion_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDEventForces_Motion_register(void);

JAVA_REFS_OF(GDEventForces, nullptr, JAVA_FIELD_OFFSET(GDEventForces, motions), -1);















static void GDEventForces_advance(GDEventForces* this, GDGameLayer* layer, GDEventForces_Motion* motion, double x, double y, int64_t elapsed);



static void GDEventForces_staticInitBody(void) {
}

void GDEventForces_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDEventForces", GDEventForces_staticInitBody);
}

void GDEventForces_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDEventForces", nullptr);
    java_register_class_name("GDEventForces", "org.allbinary.game.canvas.GDEventForces");
    java_register_method("GDEventForces", "<new>", (void*) GDEventForces_new);
    java_register_method("GDEventForces", "setVelocity", (void*) GDEventForces_setVelocity);
    java_register_method("GDEventForces", "setVelocity(GDGameLayer|double|double|)", (void*) GDEventForces_setVelocity);
    java_register_method("GDEventForces", "setVelocity@4", (void*) GDEventForces_setVelocity);
    java_register_method("GDEventForces", "add", (void*) GDEventForces_add);
    java_register_method("GDEventForces", "add(GDGameLayer|double|double|)", (void*) GDEventForces_add);
    java_register_method("GDEventForces", "add@4", (void*) GDEventForces_add);
    java_register_method("GDEventForces", "speed", (void*) GDEventForces_speed);
    java_register_method("GDEventForces", "speed(GDGameLayer|)", (void*) GDEventForces_speed);
    java_register_method("GDEventForces", "speed@2", (void*) GDEventForces_speed);
    java_register_method("GDEventForces", "angle", (void*) GDEventForces_angle);
    java_register_method("GDEventForces", "angle(GDGameLayer|)", (void*) GDEventForces_angle);
    java_register_method("GDEventForces", "angle@2", (void*) GDEventForces_angle);
    java_register_method("GDEventForces", "reflectNormal", (void*) GDEventForces_reflectNormal);
    java_register_method("GDEventForces", "reflectNormal(GDGameLayer|double|double|)", (void*) GDEventForces_reflectNormal);
    java_register_method("GDEventForces", "reflectNormal@4", (void*) GDEventForces_reflectNormal);
    java_register_method("GDEventForces", "reflect", (void*) GDEventForces_reflect);
    java_register_method("GDEventForces", "reflect(GDGameLayer|boolean|int|)", (void*) GDEventForces_reflect);
    java_register_method("GDEventForces", "reflect@4", (void*) GDEventForces_reflect);
    java_register_method("GDEventForces", "stop", (void*) GDEventForces_stop);
    java_register_method("GDEventForces", "stop(GDGameLayer|)", (void*) GDEventForces_stop);
    java_register_method("GDEventForces", "stop@2", (void*) GDEventForces_stop);
    java_register_method("GDEventForces", "impulse", (void*) GDEventForces_impulse);
    java_register_method("GDEventForces", "impulse(GDGameLayer|double|double|long|)", (void*) GDEventForces_impulse);
    java_register_method("GDEventForces", "impulse@5", (void*) GDEventForces_impulse);
    java_register_method("GDEventForces", "component", (void*) GDEventForces_component);
    java_register_method("GDEventForces", "component(GDGameLayer|boolean|long|)", (void*) GDEventForces_component);
    java_register_method("GDEventForces", "component@4", (void*) GDEventForces_component);
    java_register_method("GDEventForces", "impulseXY", (void*) GDEventForces_impulseXY5);
    java_register_method("GDEventForces", "impulseXY(GDGameLayer|double|double|long|)", (void*) GDEventForces_impulseXY5);
    java_register_method("GDEventForces", "impulseXY@5", (void*) GDEventForces_impulseXY5);
    java_register_method("GDEventForces", "impulseXY(GDGameLayer|double|double|long|long|)", (void*) GDEventForces_impulseXY6);
    java_register_method("GDEventForces", "impulseXY@6", (void*) GDEventForces_impulseXY6);
    java_register_method("GDEventForces", "moveBy", (void*) GDEventForces_moveBy);
    java_register_method("GDEventForces", "moveBy(GDGameLayer|double|double|long|)", (void*) GDEventForces_moveBy);
    java_register_method("GDEventForces", "moveBy@5", (void*) GDEventForces_moveBy);
    java_register_method("GDEventForces", "rotate", (void*) GDEventForces_rotate);
    java_register_method("GDEventForces", "rotate(GDGameLayer|double|)", (void*) GDEventForces_rotate);
    java_register_method("GDEventForces", "rotate@3", (void*) GDEventForces_rotate);
    java_register_method("GDEventForces", "advance", (void*) GDEventForces_advance);
    java_register_method("GDEventForces", "advance(GDGameLayer|GDEventForces_Motion|double|double|long|)", (void*) GDEventForces_advance);
    java_register_method("GDEventForces", "advance@6", (void*) GDEventForces_advance);
    java_register_method("GDEventForces", "step", (void*) GDEventForces_step);
    java_register_method("GDEventForces", "step(BasicArrayList|long|)", (void*) GDEventForces_step);
    java_register_method("GDEventForces", "step@3", (void*) GDEventForces_step);
    java_register_method("GDEventForces", "reset", (void*) GDEventForces_reset);
    java_register_method("GDEventForces", "reset()", (void*) GDEventForces_reset);
    java_register_method("GDEventForces", "reset@1", (void*) GDEventForces_reset);
    registered = true;
}

static void GDEventForces_initFields(GDEventForces* this) {
    J_S(J_SET(this->motions, J_X(WeakHashMap_new())));
}

void GDEventForces_init(GDEventForces* this) {
    GDEventForces_register();
    GDEventForces_staticInit();
    GDEventForces_initFields(this);
}

GDEventForces* GDEventForces_new(void) {
    GDEventForces* this = JAVA_NEW(GDEventForces);
    GDEventForces_init(this);
    return this;
}


void GDEventForces_setVelocity(GDEventForces* this, GDGameLayer* layer, double x, double y) {
        J_VAR(GDEventForces_Motion*, motion, J_X(GDEventForces_Motion_new()));
        J_S(J_SET(motion->vx, x));
        J_S(J_SET(motion->vy, y));
        J_S(WeakHashMap_put(J_F(this->motions), J_F(layer->gdObject), motion));
}


void GDEventForces_add(GDEventForces* this, GDGameLayer* layer, double degrees, double speed) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), J_F(layer->gdObject))))) {
            J_S(({ auto jo1 = J_X(J_F(layer->gdObject)); WeakHashMap_put(J_F(this->motions), jo1, J_X(GDEventForces_Motion_new())); }));
        }
        J_VAR(GDEventForces_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), J_F(layer->gdObject))));
        J_S(motion->vx = JAVA_NARROW(motion->vx, motion->vx + (J_X(J_X(cos(J_X(((degrees) * 3.14159265358979323846 / 180.0)))) * speed))));
        J_S(motion->vy = JAVA_NARROW(motion->vy, motion->vy + (J_X(J_X(sin(J_X(((degrees) * 3.14159265358979323846 / 180.0)))) * speed))));
}


double GDEventForces_speed(GDEventForces* this, GDGameLayer* layer) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), J_F(layer->gdObject))))) {
            return 0.0;
        }
        J_VAR(GDEventForces_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), J_F(layer->gdObject))));
        return J_X(J_X(hypot(J_F(motion->vx), J_F(motion->vy))));
}


double GDEventForces_angle(GDEventForces* this, GDGameLayer* layer) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), J_F(layer->gdObject))))) {
            return J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_ForceAngle)) java_virtual_method(c23_receiver, "ForceAngle", "ForceAngle()", (void*) &GDObject_ForceAngle))(c23_receiver); }))));
        }
        J_VAR(GDEventForces_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), J_F(layer->gdObject))));
        return J_X(J_X(__builtin_fmod((J_X(360.0 + J_X(((J_X(atan2(J_F(motion->vy), J_F(motion->vx)))) * 180.0 / 3.14159265358979323846)))), 360.0)));
}


void GDEventForces_reflectNormal(GDEventForces* this, GDGameLayer* layer, double nx, double ny) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), J_F(layer->gdObject))))) {
            return;
        }
        J_VAR(GDEventForces_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), J_F(layer->gdObject))));
        double dot = J_X(J_X(J_X(J_F(motion->vx) * nx) + J_X(J_F(motion->vy) * ny)));
        if (dot >= 0.0) {
            return;
        }
        J_S(motion->vx = JAVA_NARROW(motion->vx, motion->vx - (2.0 * dot * nx)));
        J_S(motion->vy = JAVA_NARROW(motion->vy, motion->vy - (2.0 * dot * ny)));
        J_S(J_SET(motion->xFraction, 0));
        J_S(J_SET(motion->yFraction, 0));
}


void GDEventForces_reflect(GDEventForces* this, GDGameLayer* layer, bool horizontal, int32_t sign) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), J_F(layer->gdObject))))) {
            return;
        }
        J_VAR(GDEventForces_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), J_F(layer->gdObject))));
        if (horizontal) {
            J_S(J_SET(motion->vx, J_X(sign * J_X(JAVA_ABS(J_F(motion->vx))))));
            J_S(J_SET(motion->xFraction, 0));
        } else {
            J_S(J_SET(motion->vy, J_X(sign * J_X(JAVA_ABS(J_F(motion->vy))))));
            J_S(J_SET(motion->yFraction, 0));
        }
}


void GDEventForces_stop(GDEventForces* this, GDGameLayer* layer) {
        J_S(WeakHashMap_remove(J_F(this->motions), J_F(layer->gdObject)));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_StopForce)) java_virtual_method(c23_receiver, "StopForce", "StopForce()", (void*) &GDGameLayer_StopForce))(c23_receiver); }));
}


// throws Exception
void GDEventForces_impulse(GDEventForces* this, GDGameLayer* layer, double degrees, double speed, int64_t elapsed) {
        if (J_X(elapsed <= 0LL || J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
            return;
        }
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), J_F(layer->gdObject))))) {
            J_S(({ auto jo1 = J_X(J_F(layer->gdObject)); WeakHashMap_put(J_F(this->motions), jo1, J_X(GDEventForces_Motion_new())); }));
        }
        J_VAR(GDEventForces_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), J_F(layer->gdObject))));
        double distance = speed * ((double) elapsed) / 1000.0;
        J_S(GDEventForces_advance(this, layer, motion, J_X(J_X(cos(J_X(((degrees) * 3.14159265358979323846 / 180.0)))) * distance), J_X(J_X(sin(J_X(((degrees) * 3.14159265358979323846 / 180.0)))) * distance), elapsed));
}


double GDEventForces_component(GDEventForces* this, GDGameLayer* layer, bool horizontal, int64_t frame) {
        J_VAR(GDEventForces_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), J_F(layer->gdObject))));
        if (motion == nullptr) {
            return 0.0;
        }
        double base = J_X(J_X((horizontal ? J_F(motion->vx) : J_F(motion->vy))));
        if (J_X(J_F(motion->impulseFrame) != frame)) {
            return base;
        }
        return J_X(J_X(base + (J_X((horizontal ? J_F(motion->frameX) : J_F(motion->frameY))))));
}


void GDEventForces_impulseXY5(GDEventForces* this, GDGameLayer* layer, double vx, double vy, int64_t elapsed) {
        J_S(((typeof(&GDEventForces_moveBy)) java_virtual_method(this, "moveBy", "moveBy(GDGameLayer|double|double|long|)", (void*) &GDEventForces_moveBy))(this, layer, vx * ((double) elapsed) / 1000.0, vy * ((double) elapsed) / 1000.0, elapsed));
}


// Java overloaded method: C needs a different name
void GDEventForces_impulseXY6(GDEventForces* this, GDGameLayer* layer, double vx, double vy, int64_t elapsed, int64_t frame) {
        J_S(((typeof(&GDEventForces_impulseXY5)) java_virtual_method(this, "impulseXY@5", "impulseXY(GDGameLayer|double|double|long|)", (void*) &GDEventForces_impulseXY5))(this, layer, vx, vy, elapsed));
        J_VAR(GDEventForces_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), J_F(layer->gdObject))));
        if (J_X(J_F(motion->impulseFrame) != frame)) {
            J_S(J_SET(motion->frameX, 0));
            J_S(J_SET(motion->frameY, 0));
            J_S(J_SET(motion->impulseFrame, frame));
        }
        J_S(motion->frameX = JAVA_NARROW(motion->frameX, motion->frameX + (vx)));
        J_S(motion->frameY = JAVA_NARROW(motion->frameY, motion->frameY + (vy)));
}


void GDEventForces_moveBy(GDEventForces* this, GDGameLayer* layer, double dx, double dy, int64_t elapsed) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), J_F(layer->gdObject))))) {
            J_S(({ auto jo1 = J_X(J_F(layer->gdObject)); WeakHashMap_put(J_F(this->motions), jo1, J_X(GDEventForces_Motion_new())); }));
        }
        J_S(GDEventForces_advance(this, layer, J_X(WeakHashMap_get(J_F(this->motions), J_F(layer->gdObject))), dx, dy, elapsed));
}


// throws Exception
void GDEventForces_rotate(GDEventForces* this, GDGameLayer* layer, double degrees) {
        if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), J_F(layer->gdObject))))) {
            J_S(({ auto jo1 = J_X(J_F(layer->gdObject)); WeakHashMap_put(J_F(this->motions), jo1, J_X(GDEventForces_Motion_new())); }));
        }
        J_VAR(GDEventForces_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), J_F(layer->gdObject))));
        J_S(motion->angleFraction = JAVA_NARROW(motion->angleFraction, motion->angleFraction + (degrees)));
        int32_t turn = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(motion->angleFraction))))));
        motion->angleFraction -= turn;
        if (turn != 0) {
            J_S(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_X(((int16_t) (J_X(((int32_t) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) + turn)))), layer); }));
        }
}


static void GDEventForces_advance(GDEventForces* this, GDGameLayer* layer, GDEventForces_Motion* motion, double x, double y, int64_t elapsed) {
        J_S(motion->xFraction = JAVA_NARROW(motion->xFraction, motion->xFraction + (x)));
        J_S(motion->yFraction = JAVA_NARROW(motion->yFraction, motion->yFraction + (y)));
        int32_t dx = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(motion->xFraction))))));
        int32_t dy = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(motion->yFraction))))));
        motion->xFraction -= dx;
        motion->yFraction -= dy;
        J_S(({ auto jo1 = J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })) + dx)); auto jo2 = J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })) + dy)); ({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, jo1, jo2, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }); }));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, elapsed); }));
}


// throws Exception
void GDEventForces_step(GDEventForces* this, BasicArrayList* layers, int64_t elapsed) {
        if (elapsed <= 0LL) {
            return;
        }
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(J_X(!J_X(WeakHashMap_containsKey(J_F(this->motions), J_F(layer->gdObject)))) || J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                continue;
            }
            J_VAR(GDEventForces_Motion*, motion, J_X(WeakHashMap_get(J_F(this->motions), J_F(layer->gdObject))));
            J_S(GDEventForces_advance(this, layer, motion, J_X(J_X(J_F(motion->vx) * elapsed) / 1000.0), J_X(J_X(J_F(motion->vy) * elapsed) / 1000.0), elapsed));
        }
}


void GDEventForces_reset(GDEventForces* this) {
        J_S(WeakHashMap_clear(J_F(this->motions)));
}


JAVA_REFS_OF(GDEventForces_Motion, nullptr, JAVA_FIELD_OFFSET(GDEventForces_Motion, vx), JAVA_FIELD_OFFSET(GDEventForces_Motion, vy), JAVA_FIELD_OFFSET(GDEventForces_Motion, xFraction), JAVA_FIELD_OFFSET(GDEventForces_Motion, yFraction), JAVA_FIELD_OFFSET(GDEventForces_Motion, angleFraction), JAVA_FIELD_OFFSET(GDEventForces_Motion, impulseFrame), JAVA_FIELD_OFFSET(GDEventForces_Motion, frameX), JAVA_FIELD_OFFSET(GDEventForces_Motion, frameY), -1);


static void GDEventForces_Motion_staticInitBody(void) {
}

void GDEventForces_Motion_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDEventForces$Motion", GDEventForces_Motion_staticInitBody);
}

void GDEventForces_Motion_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDEventForces_Motion", nullptr);
    java_register_class_name("GDEventForces_Motion", "org.allbinary.game.canvas.GDEventForces$Motion");
    java_register_method("GDEventForces_Motion", "<new>", (void*) GDEventForces_Motion_new);
    registered = true;
}

static void GDEventForces_Motion_initFields(GDEventForces_Motion* this) {
        
        
        
        
        
        J_S(J_SET(this->impulseFrame, ((int64_t) (-1))));
        
        
}

void GDEventForces_Motion_init(GDEventForces_Motion* this) {
    GDEventForces_Motion_register();
    GDEventForces_Motion_staticInit();
    GDEventForces_Motion_initFields(this);
}

GDEventForces_Motion* GDEventForces_Motion_new(void) {
    GDEventForces_Motion* this = JAVA_NEW(GDEventForces_Motion);
    GDEventForces_Motion_init(this);
    return this;
}

