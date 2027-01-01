// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDTurret.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif


JAVA_REFS_OF(GDTurret, nullptr, JAVA_FIELD_OFFSET(GDTurret, name), JAVA_FIELD_OFFSET(GDTurret, minimum), JAVA_FIELD_OFFSET(GDTurret, maximum), JAVA_FIELD_OFFSET(GDTurret, speedMax), JAVA_FIELD_OFFSET(GDTurret, acceleration), JAVA_FIELD_OFFSET(GDTurret, deceleration), JAVA_FIELD_OFFSET(GDTurret, rotate), JAVA_FIELD_OFFSET(GDTurret, origin), JAVA_FIELD_OFFSET(GDTurret, angle), JAVA_FIELD_OFFSET(GDTurret, speed), JAVA_FIELD_OFFSET(GDTurret, clockwise), JAVA_FIELD_OFFSET(GDTurret, counterClockwise), JAVA_FIELD_OFFSET(GDTurret, moved), -1);



static double GDTurret_degrees(double value);

static double GDTurret_limit(GDTurret* this, double value);

static double GDTurret_target(GDTurret* this, GDObject* anyType, double x, double y);









static void GDTurret_staticInitBody(void) {
}

void GDTurret_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDTurret", GDTurret_staticInitBody);
}

void GDTurret_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDTurret", nullptr);
    java_register_class_name("GDTurret", "org.allbinary.game.layout.GDTurret");
    java_register_method("GDTurret", "limit", (void*) GDTurret_limit);
    java_register_method("GDTurret", "limit(double|)", (void*) GDTurret_limit);
    java_register_method("GDTurret", "limit@2", (void*) GDTurret_limit);
    java_register_method("GDTurret", "target", (void*) GDTurret_target);
    java_register_method("GDTurret", "target(GDObject|double|double|)", (void*) GDTurret_target);
    java_register_method("GDTurret", "target@4", (void*) GDTurret_target);
    java_register_method("GDTurret", "angle", (void*) GDTurret_angle);
    java_register_method("GDTurret", "angle()", (void*) GDTurret_angle);
    java_register_method("GDTurret", "angle@1", (void*) GDTurret_angle);
    java_register_method("GDTurret", "moving", (void*) GDTurret_moving);
    java_register_method("GDTurret", "moving()", (void*) GDTurret_moving);
    java_register_method("GDTurret", "moving@1", (void*) GDTurret_moving);
    java_register_method("GDTurret", "moveClockwise", (void*) GDTurret_moveClockwise);
    java_register_method("GDTurret", "moveClockwise()", (void*) GDTurret_moveClockwise);
    java_register_method("GDTurret", "moveClockwise@1", (void*) GDTurret_moveClockwise);
    java_register_method("GDTurret", "moveCounterClockwise", (void*) GDTurret_moveCounterClockwise);
    java_register_method("GDTurret", "moveCounterClockwise()", (void*) GDTurret_moveCounterClockwise);
    java_register_method("GDTurret", "moveCounterClockwise@1", (void*) GDTurret_moveCounterClockwise);
    java_register_method("GDTurret", "moveToward", (void*) GDTurret_moveToward);
    java_register_method("GDTurret", "moveToward(GDObject|double|double|double|)", (void*) GDTurret_moveToward);
    java_register_method("GDTurret", "moveToward@5", (void*) GDTurret_moveToward);
    java_register_method("GDTurret", "aimToward", (void*) GDTurret_aimToward);
    java_register_method("GDTurret", "aimToward(GDGameLayer|double|double|)", (void*) GDTurret_aimToward);
    java_register_method("GDTurret", "aimToward@4", (void*) GDTurret_aimToward);
    java_register_method("GDTurret", "aim", (void*) GDTurret_aim);
    java_register_method("GDTurret", "aim(GDGameLayer|double|)", (void*) GDTurret_aim);
    java_register_method("GDTurret", "aim@3", (void*) GDTurret_aim);
    java_register_method("GDTurret", "step", (void*) GDTurret_step);
    java_register_method("GDTurret", "step(GDGameLayer|long|)", (void*) GDTurret_step);
    java_register_method("GDTurret", "step@3", (void*) GDTurret_step);
    registered = true;
}

static void GDTurret_initFields(GDTurret* this) {
    
    
    
    
    
    
    
    
    
    
    
    
    
}


void GDTurret_init(GDTurret* this, const char* name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate) {
    GDTurret_register();
    GDTurret_staticInit();
    GDTurret_initFields(this);
        J_S(J_SET(this->name, name));
        J_S(J_SET(this->minimum, minimum));
        J_S(J_SET(this->maximum, maximum));
        J_S(J_SET(this->speedMax, speedMax));
        J_S(J_SET(this->acceleration, acceleration));
        J_S(J_SET(this->deceleration, deceleration));
        J_S(J_SET(this->rotate, rotate));
        J_S(J_SET(this->angle, J_X(GDTurret_limit(this, (minimum + maximum) / 2.0))));
        J_S(J_SET(this->origin, (minimum + maximum) / 2.0 - 180.0));
}

GDTurret* GDTurret_new(const char* name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate) {
    GDTurret* this = JAVA_NEW(GDTurret);
    GDTurret_init(this, name, minimum, maximum, speedMax, acceleration, deceleration, rotate);
    return this;
}


static double GDTurret_degrees(double value) {
    GDTurret_staticInit();
        return J_X(J_X(value - J_X(360.0 * J_X(floor(value / 360.0)))));
}


static double GDTurret_limit(GDTurret* this, double value) {
        if (J_X(J_F(this->minimum) == J_F(this->maximum))) {
            return J_X(J_X(GDTurret_degrees(value)));
        }
        if (J_X(J_F(this->minimum) < J_F(this->maximum))) {
            return J_X(J_X(JAVA_MAX(J_F(this->minimum), J_X(JAVA_MIN(J_F(this->maximum), value)))));
        }
        return value;
}


static double GDTurret_target(GDTurret* this, GDObject* anyType, double x, double y) {
        double direction = J_X(J_X(((J_X(atan2(J_X(y - ((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })))), J_X(x - ((double) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))))))) * 180.0 / 3.14159265358979323846)));
        return J_X(J_X(J_F(this->origin) + J_X(GDTurret_degrees(J_X(direction - J_F(this->origin))))));
}


double GDTurret_angle(GDTurret* this) {
        return J_X(J_F(this->angle));
}


bool GDTurret_moving(GDTurret* this) {
        return J_X(J_F(this->moved));
}


void GDTurret_moveClockwise(GDTurret* this) {
        J_S(J_SET(this->clockwise, true));
}


void GDTurret_moveCounterClockwise(GDTurret* this) {
        J_S(J_SET(this->counterClockwise, true));
}


void GDTurret_moveToward(GDTurret* this, GDObject* anyType, double x, double y, double margin) {
        double target = J_X(J_X(GDTurret_target(this, anyType, x, y)));
        if (J_X(J_F(this->minimum) < J_F(this->maximum))) {
            if (J_X(J_F(this->angle) > target + margin)) {
                J_S(((typeof(&GDTurret_moveCounterClockwise)) java_virtual_method(this, "moveCounterClockwise", "moveCounterClockwise()", (void*) &GDTurret_moveCounterClockwise))(this));
            }
            if (J_X(J_F(this->angle) < target - margin)) {
                J_S(((typeof(&GDTurret_moveClockwise)) java_virtual_method(this, "moveClockwise", "moveClockwise()", (void*) &GDTurret_moveClockwise))(this));
            }
        } else if (J_X(J_F(this->minimum) == J_F(this->maximum))) {
            if (J_X(J_X(GDTurret_degrees(J_X(180.0 + target - J_F(this->angle)))) < 180.0 - margin)) {
                J_S(((typeof(&GDTurret_moveCounterClockwise)) java_virtual_method(this, "moveCounterClockwise", "moveCounterClockwise()", (void*) &GDTurret_moveCounterClockwise))(this));
            }
            if (J_X(J_X(GDTurret_degrees(J_X(J_X(180.0 + J_F(this->angle)) - target))) < 180.0 - margin)) {
                J_S(((typeof(&GDTurret_moveClockwise)) java_virtual_method(this, "moveClockwise", "moveClockwise()", (void*) &GDTurret_moveClockwise))(this));
            }
        }
}


void GDTurret_aimToward(GDTurret* this, GDGameLayer* layer, double x, double y) {
        J_S(((typeof(&GDTurret_aim)) java_virtual_method(this, "aim", "aim(GDGameLayer|double|)", (void*) &GDTurret_aim))(this, layer, J_X(GDTurret_target(this, J_F(layer->gdObject), x, y))));
}


void GDTurret_aim(GDTurret* this, GDGameLayer* layer, double value) {
        J_S(J_SET(this->angle, J_X(GDTurret_limit(this, value))));
        if (J_F(this->rotate)) {
            J_S(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_X((int16_t) java_double_to_int32(J_F(this->angle))), layer); }));
        }
}


void GDTurret_step(GDTurret* this, GDGameLayer* layer, int64_t elapsedMillis) {
        double seconds = ((double) elapsedMillis) / 1000.0;
        if (J_X(J_F(this->clockwise) == J_F(this->counterClockwise))) {
            if (J_X(J_F(this->speed) > 0.0)) {
                J_S(J_SET(this->speed, J_X(JAVA_MAX(0, J_X(J_F(this->speed) - J_X(J_F(this->deceleration) * seconds))))));
            } else if (J_X(J_F(this->speed) < 0.0)) {
                J_S(J_SET(this->speed, J_X(JAVA_MIN(0, J_X(J_F(this->speed) + J_X(J_F(this->deceleration) * seconds))))));
            }
        } else {
            J_S(this->speed += J_X((J_X((J_F(this->clockwise) ? J_F(this->acceleration) : J_X(-J_F(this->acceleration))))) * seconds));
            J_S(J_SET(this->speed, J_X(JAVA_MAX(J_X(-J_F(this->speedMax)), J_X(JAVA_MIN(J_F(this->speedMax), J_F(this->speed)))))));
        }
        J_S(((typeof(&GDTurret_aim)) java_virtual_method(this, "aim", "aim(GDGameLayer|double|)", (void*) &GDTurret_aim))(this, layer, J_X(J_F(this->angle) + J_X(J_F(this->speed) * seconds))));
        J_S(J_SET(this->moved, J_X(J_F(this->speed) != 0.0)));
        J_S(J_SET(this->clockwise, false));
        J_S(J_SET(this->counterClockwise, false));
}

