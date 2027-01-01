// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDPhysicsJoints.h"
#include "org/jbox2d/common/Vec2.h"
#include "org/jbox2d/dynamics/Body.h"
#include "org/jbox2d/dynamics/joints/DistanceJointDef.h"
#include "org/jbox2d/dynamics/joints/FrictionJointDef.h"
#include "org/jbox2d/dynamics/joints/JointDef.h"
#include "org/jbox2d/dynamics/joints/PrismaticJointDef.h"
#include "org/jbox2d/dynamics/joints/PulleyJointDef.h"
#include "org/jbox2d/dynamics/joints/RevoluteJointDef.h"
#include "org/jbox2d/dynamics/joints/RopeJointDef.h"
#include "org/jbox2d/dynamics/joints/WeldJointDef.h"
#include "org/jbox2d/dynamics/joints/WheelJointDef.h"
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif


JAVA_REFS_OF(GDPhysicsJoints, nullptr, -1);




static float GDPhysicsJoints_angle(double degrees);

static Vec2* GDPhysicsJoints_axis(Body* owner, double degrees);

static Vec2* GDPhysicsJoints_position(GDInstruction* action, int32_t index, float scale);


static void GDPhysicsJoints_staticInitBody(void) {
}

void GDPhysicsJoints_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPhysicsJoints", GDPhysicsJoints_staticInitBody);
}

void GDPhysicsJoints_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPhysicsJoints", nullptr);
    java_register_class_name("GDPhysicsJoints", "org.allbinary.game.canvas.GDPhysicsJoints");
    java_register_method("GDPhysicsJoints", "<new>", (void*) GDPhysicsJoints_new);
    registered = true;
}


void GDPhysicsJoints_init(GDPhysicsJoints* this) {
    GDPhysicsJoints_register();
    GDPhysicsJoints_staticInit();
}

GDPhysicsJoints* GDPhysicsJoints_new(void) {
    GDPhysicsJoints* this = JAVA_NEW(GDPhysicsJoints);
    GDPhysicsJoints_init(this);
    return this;
}


bool GDPhysicsJoints_enabled(const char* value) {
    GDPhysicsJoints_staticInit();
        return J_X(J_X(J_X(J_X(java_string_equalsIgnoreCase("yes", value)) || J_X(java_string_equals("1", value))) || J_X((strcmp(value, "true") == 0))));
}


static float GDPhysicsJoints_angle(double degrees) {
    GDPhysicsJoints_staticInit();
        return J_X(J_X(((float) J_X(((degrees) * 3.14159265358979323846 / 180.0)))));
}


static Vec2* GDPhysicsJoints_axis(Body* owner, double degrees) {
    GDPhysicsJoints_staticInit();
        double angle = J_X(J_X(J_X(((degrees) * 3.14159265358979323846 / 180.0)) - ((double) J_X(({ void* c23_receiver = (void*) (owner); ((typeof(&Body_getAngle)) java_virtual_method(c23_receiver, "getAngle", "getAngle()", (void*) &Body_getAngle))(c23_receiver); })))));
        return J_X(J_X(Vec2_of(J_X(((float) J_X(cos(angle)))), J_X(((float) J_X(sin(angle)))))));
}


// throws Exception
static Vec2* GDPhysicsJoints_position(GDInstruction* action, int32_t index, float scale) {
    GDPhysicsJoints_staticInit();
        return J_X(J_X(({ auto jo1 = J_X(J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (action); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, index); })))) / scale)); Vec2_of(jo1, J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (action); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, index + 1); })))) / scale)); })));
}


// throws Exception
JointDef* GDPhysicsJoints_create(const char* type, Body* a, Body* b, GDInstruction* data, float scale) {
    GDPhysicsJoints_staticInit();
        J_VAR(Vec2*, first, J_X(GDPhysicsJoints_position(data, 2, scale)));
        J_VAR(Vec2*, second, J_X(GDPhysicsJoints_position(data, 5, scale)));
        J_VAR(Vec2*, localA, J_X(({ void* c23_receiver = (void*) (a); ((typeof(&Body_getLocalPoint)) java_virtual_method(c23_receiver, "getLocalPoint", "getLocalPoint(Vec2|)", (void*) &Body_getLocalPoint))(c23_receiver, first); })));
        J_VAR(Vec2*, localB, J_X(({ void* c23_receiver = (void*) (b); ((typeof(&Body_getLocalPoint)) java_virtual_method(c23_receiver, "getLocalPoint", "getLocalPoint(Vec2|)", (void*) &Body_getLocalPoint))(c23_receiver, second); })));
        J_VAR0(JointDef*, result);
        if (J_X(java_string_equals("Physics2::AddDistanceJoint", type))) {
            J_VAR(DistanceJointDef*, distance, J_X(DistanceJointDef_new()));
            J_S(({ void* c23_receiver = (void*) (distance); ((typeof(&DistanceJointDef_initialize)) java_virtual_method(c23_receiver, "initialize", "initialize(Body|Body|Vec2|Vec2|)", (void*) &DistanceJointDef_initialize))(c23_receiver, a, b, first, second); }));
            if (J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 7); })) > 0.0)) {
                J_S(J_SET(distance->length, java_double_to_int32(J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 7); })))) / scale))));
            }
            J_S(J_SET(distance->frequencyHz, J_X(((float) J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 8); }))))))));
            J_S(J_SET(distance->dampingRatio, J_X((J_X(J_X(((int32_t) strlen(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 9); }))))) == 0) ? 1 : J_X(((float) J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 9); }))))))))));
            J_S(J_SETV(result, distance));
        } else if (J_X(java_string_equals("Physics2::AddRevoluteJointBetweenTwoBodies", type))) {
            J_VAR(RevoluteJointDef*, pivot, J_X(RevoluteJointDef_new()));
            J_S(({ void* c23_receiver = (void*) (J_F(pivot->localAnchorA)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localA); }));
            J_S(({ void* c23_receiver = (void*) (J_F(pivot->localAnchorB)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localB); }));
            J_S(J_SET(pivot->enableLimit, J_X(GDPhysicsJoints_enabled(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 7); }))))));
            J_S(J_SET(pivot->referenceAngle, J_X(GDPhysicsJoints_angle(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 8); }))))));
            J_S(J_SET(pivot->lowerAngle, J_X(GDPhysicsJoints_angle(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 9); }))))));
            J_S(J_SET(pivot->upperAngle, J_X(GDPhysicsJoints_angle(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 10); }))))));
            J_S(J_SET(pivot->enableMotor, J_X(GDPhysicsJoints_enabled(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 11); }))))));
            J_S(J_SET(pivot->motorSpeed, J_X(GDPhysicsJoints_angle(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 12); }))))));
            J_S(J_SET(pivot->maxMotorTorque, J_X(((float) J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 13); }))))))));
            J_S(J_SETV(result, pivot));
        } else if (J_X(java_string_equals("Physics2::AddPrismaticJoint", type))) {
            J_VAR(PrismaticJointDef*, slider, J_X(PrismaticJointDef_new()));
            J_S(({ void* c23_receiver = (void*) (J_F(slider->localAnchorA)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localA); }));
            J_S(({ void* c23_receiver = (void*) (J_F(slider->localAnchorB)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localB); }));
            J_S(({ auto jo3 = J_X(J_F(slider->localAxisA)); ({ void* c23_receiver = (void*) (jo3); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, J_X(GDPhysicsJoints_axis(a, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 7); }))))); }); }));
            J_S(J_SET(slider->referenceAngle, J_X(GDPhysicsJoints_angle(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 8); }))))));
            J_S(J_SET(slider->enableLimit, J_X(GDPhysicsJoints_enabled(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 9); }))))));
            J_S(J_SET(slider->lowerTranslation, J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 10); })))) / scale)));
            J_S(J_SET(slider->upperTranslation, J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 11); })))) / scale)));
            J_S(J_SET(slider->enableMotor, J_X(GDPhysicsJoints_enabled(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 12); }))))));
            J_S(J_SET(slider->motorSpeed, J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 13); })))) / scale)));
            J_S(J_SET(slider->maxMotorForce, J_X(((float) J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 14); }))))))));
            J_S(J_SETV(result, slider));
        } else if (J_X(java_string_equals("Physics2::AddPulleyJoint", type))) {
            J_VAR(PulleyJointDef*, pulley, J_X(PulleyJointDef_new()));
            float ratio = J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 13); })))));
            J_S(({ auto jo2 = J_X(J_X(GDPhysicsJoints_position(data, 7, scale))); ({ void* c23_receiver = (void*) (pulley); ((typeof(&PulleyJointDef_initialize)) java_virtual_method(c23_receiver, "initialize", "initialize(Body|Body|Vec2|Vec2|Vec2|Vec2|float|)", (void*) &PulleyJointDef_initialize))(c23_receiver, a, b, jo2, J_X(GDPhysicsJoints_position(data, 9, scale)), first, second, (ratio > 0.0f ? ratio : 1)); }); }));
            if (J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 11); })) > 0.0)) {
                J_S(J_SET(pulley->lengthA, J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 11); })))) / scale)));
            }
            if (J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 12); })) > 0.0)) {
                J_S(J_SET(pulley->lengthB, J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 12); })))) / scale)));
            }
            J_S(J_SETV(result, pulley));
        } else if (J_X(java_string_equals("Physics2::AddWheelJoint", type))) {
            J_VAR(WheelJointDef*, wheel, J_X(WheelJointDef_new()));
            J_S(({ void* c23_receiver = (void*) (J_F(wheel->localAnchorA)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localA); }));
            J_S(({ void* c23_receiver = (void*) (J_F(wheel->localAnchorB)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localB); }));
            J_S(({ auto jo1 = J_X(J_F(wheel->localAxisA)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, J_X(GDPhysicsJoints_axis(a, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 7); }))))); }); }));
            J_S(J_SET(wheel->frequencyHz, J_X((J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 8); })) > 0.0) ? J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 8); })))) : 1))));
            J_S(J_SET(wheel->dampingRatio, J_X(((float) J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 9); }))))))));
            J_S(J_SET(wheel->enableMotor, J_X(GDPhysicsJoints_enabled(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 10); }))))));
            J_S(J_SET(wheel->motorSpeed, J_X(GDPhysicsJoints_angle(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 11); }))))));
            J_S(J_SET(wheel->maxMotorTorque, J_X(((float) J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 12); }))))))));
            J_S(J_SETV(result, wheel));
        } else if (J_X(java_string_equals("Physics2::AddWeldJoint", type))) {
            J_VAR(WeldJointDef*, weld, J_X(WeldJointDef_new()));
            J_S(({ void* c23_receiver = (void*) (J_F(weld->localAnchorA)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localA); }));
            J_S(({ void* c23_receiver = (void*) (J_F(weld->localAnchorB)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localB); }));
            J_S(J_SET(weld->referenceAngle, J_X(GDPhysicsJoints_angle(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 7); }))))));
            J_S(J_SET(weld->frequencyHz, J_X((J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 8); })) > 0.0) ? J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 8); })))) : 1))));
            J_S(J_SET(weld->dampingRatio, J_X(((float) J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 9); }))))))));
            J_S(J_SETV(result, weld));
        } else if (J_X(java_string_equals("Physics2::AddRopeJoint", type))) {
            J_VAR(RopeJointDef*, rope, J_X(RopeJointDef_new()));
            J_S(({ void* c23_receiver = (void*) (J_F(rope->localAnchorA)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localA); }));
            J_S(({ void* c23_receiver = (void*) (J_F(rope->localAnchorB)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localB); }));
            J_S(J_SET(rope->maxLength, J_X((J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 7); })) > 0.0) ? J_X(J_X(((float) J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 7); })))) / scale) : J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (second); ((typeof(&Vec2_sub)) java_virtual_method(c23_receiver, "sub", "sub(Vec2|)", (void*) &Vec2_sub))(c23_receiver, first); }))); ((typeof(&Vec2_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &Vec2_length))(c23_receiver); }))))));
            J_S(J_SETV(result, rope));
        } else if (J_X(java_string_equals("Physics2::AddFrictionJoint", type))) {
            J_VAR(FrictionJointDef*, friction, J_X(FrictionJointDef_new()));
            J_S(({ void* c23_receiver = (void*) (J_F(friction->localAnchorA)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localA); }));
            J_S(({ void* c23_receiver = (void*) (J_F(friction->localAnchorB)); ((typeof(&Vec2_set)) java_virtual_method(c23_receiver, "set", "set(Vec2|)", (void*) &Vec2_set))(c23_receiver, localB); }));
            J_S(J_SET(friction->maxForce, J_X(((float) J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 7); }))))))));
            J_S(J_SET(friction->maxTorque, J_X(((float) J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 8); }))))))));
            J_S(J_SETV(result, friction));
        } else {
            java_throw(J_X(java_exception_new("IllegalArgumentException", type)));
        }
        J_S(J_SET(result->bodyA, a));
        J_S(J_SET(result->bodyB, b));
        J_S(J_SET(result->collideConnected, J_X(GDPhysicsJoints_enabled(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_parameterCount)) java_virtual_method(c23_receiver, "parameterCount", "parameterCount()", (void*) &GDInstruction_parameterCount))(c23_receiver); })) - 2)); }))))));
        return J_X(result);
}

