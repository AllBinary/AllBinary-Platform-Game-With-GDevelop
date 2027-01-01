// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDPhysicsJointSettings.h"
#include "org/jbox2d/common/Vec2.h"
#include "org/jbox2d/dynamics/joints/Joint.h"
#include "org/jbox2d/dynamics/joints/DistanceJoint.h"
#include "org/jbox2d/dynamics/joints/FrictionJoint.h"
#include "org/jbox2d/dynamics/joints/GearJoint.h"
#include "org/jbox2d/dynamics/joints/MouseJoint.h"
#include "org/jbox2d/dynamics/joints/PrismaticJoint.h"
#include "org/jbox2d/dynamics/joints/PulleyJoint.h"
#include "org/jbox2d/dynamics/joints/RevoluteJoint.h"
#include "org/jbox2d/dynamics/joints/RopeJoint.h"
#include "org/jbox2d/dynamics/joints/WeldJoint.h"
#include "org/jbox2d/dynamics/joints/WheelJoint.h"
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif
#if __has_include("org/jbox2d/common/Vec2.h")
#include "org/jbox2d/common/Vec2.h"
#endif


JAVA_REFS_OF(GDPhysicsJointSettings, nullptr, -1);


static double GDPhysicsJointSettings_axisAngle(Vec2* axis);

static int32_t GDPhysicsJointSettings_id(HashMap* joints, Joint* joint);



static void GDPhysicsJointSettings_staticInitBody(void) {
}

void GDPhysicsJointSettings_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPhysicsJointSettings", GDPhysicsJointSettings_staticInitBody);
}

void GDPhysicsJointSettings_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPhysicsJointSettings", nullptr);
    java_register_class_name("GDPhysicsJointSettings", "org.allbinary.game.canvas.GDPhysicsJointSettings");
    java_register_method("GDPhysicsJointSettings", "<new>", (void*) GDPhysicsJointSettings_new);
    registered = true;
}

void GDPhysicsJointSettings_init(GDPhysicsJointSettings* this) {
    GDPhysicsJointSettings_register();
    GDPhysicsJointSettings_staticInit();
}

GDPhysicsJointSettings* GDPhysicsJointSettings_new(void) {
    GDPhysicsJointSettings* this = JAVA_NEW(GDPhysicsJointSettings);
    GDPhysicsJointSettings_init(this);
    return this;
}


static double GDPhysicsJointSettings_axisAngle(Vec2* axis) {
    GDPhysicsJointSettings_staticInit();
        return J_X(J_X(((J_X(atan2(J_F(axis->y), J_F(axis->x)))) * 180.0 / 3.14159265358979323846)));
}


static int32_t GDPhysicsJointSettings_id(HashMap* joints, Joint* joint) {
    GDPhysicsJointSettings_staticInit();
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_keySet(joints))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                int32_t key = J_X(java_iterator_7 == nullptr ? J_F(((int32_t*) java_iterable_7)[java_index_7]) : (int32_t) java_unbox_int64_nullable(java_iterator_next(java_iterator_7)));
            if (J_X(joint == J_X(HashMap_get(joints, JAVA_BOX(key))))) {
                return key;
            }
            }
        }
        return 0;
}


double GDPhysicsJointSettings_read(HashMap* joints, Joint* joint, const char* property, float scale, float inverseDt) {
    GDPhysicsJointSettings_staticInit();
        if (J_X(java_instanceof(joint, "DistanceJoint"))) {
            J_VAR(DistanceJoint*, current, ((DistanceJoint*) joint));
            if (J_X(java_string_equals("DistanceJointDampingRatio", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&DistanceJoint_getDampingRatio)) java_virtual_method(c23_receiver, "getDampingRatio", "getDampingRatio()", (void*) &DistanceJoint_getDampingRatio))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("DistanceJointFrequency", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&DistanceJoint_getFrequency)) java_virtual_method(c23_receiver, "getFrequency", "getFrequency()", (void*) &DistanceJoint_getFrequency))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("DistanceJointLength", property))) {
                return J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&DistanceJoint_getLength)) java_virtual_method(c23_receiver, "getLength", "getLength()", (void*) &DistanceJoint_getLength))(c23_receiver); })) * scale))));
            }
            return 0.0;
        }
        if (J_X(java_instanceof(joint, "RevoluteJoint"))) {
            J_VAR(RevoluteJoint*, current, ((RevoluteJoint*) joint));
            if (J_X(java_string_equals("RevoluteJointReferenceAngle", property))) {
                return J_X(J_X(((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&RevoluteJoint_getReferenceAngle)) java_virtual_method(c23_receiver, "getReferenceAngle", "getReferenceAngle()", (void*) &RevoluteJoint_getReferenceAngle))(c23_receiver); }))) * 180.0 / 3.14159265358979323846)));
            }
            if (J_X(java_string_equals("RevoluteJointAngle", property))) {
                return J_X(J_X(((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&RevoluteJoint_getJointAngle)) java_virtual_method(c23_receiver, "getJointAngle", "getJointAngle()", (void*) &RevoluteJoint_getJointAngle))(c23_receiver); }))) * 180.0 / 3.14159265358979323846)));
            }
            if (J_X(java_string_equals("RevoluteJointSpeed", property))) {
                return J_X(J_X(((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&RevoluteJoint_getJointSpeed)) java_virtual_method(c23_receiver, "getJointSpeed", "getJointSpeed()", (void*) &RevoluteJoint_getJointSpeed))(c23_receiver); }))) * 180.0 / 3.14159265358979323846)));
            }
            if (J_X(java_string_equals("RevoluteJointMinAngle", property))) {
                return J_X(J_X(((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&RevoluteJoint_getLowerLimit)) java_virtual_method(c23_receiver, "getLowerLimit", "getLowerLimit()", (void*) &RevoluteJoint_getLowerLimit))(c23_receiver); }))) * 180.0 / 3.14159265358979323846)));
            }
            if (J_X(java_string_equals("RevoluteJointMaxAngle", property))) {
                return J_X(J_X(((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&RevoluteJoint_getUpperLimit)) java_virtual_method(c23_receiver, "getUpperLimit", "getUpperLimit()", (void*) &RevoluteJoint_getUpperLimit))(c23_receiver); }))) * 180.0 / 3.14159265358979323846)));
            }
            if (J_X(java_string_equals("RevoluteJointMaxMotorTorque", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&RevoluteJoint_getMaxMotorTorque)) java_virtual_method(c23_receiver, "getMaxMotorTorque", "getMaxMotorTorque()", (void*) &RevoluteJoint_getMaxMotorTorque))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("RevoluteJointMotorTorque", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&RevoluteJoint_getMotorTorque)) java_virtual_method(c23_receiver, "getMotorTorque", "getMotorTorque(float|)", (void*) &RevoluteJoint_getMotorTorque))(c23_receiver, inverseDt); }))));
            }
            if (J_X(java_string_equals("RevoluteJointMotorSpeed", property))) {
                return J_X(J_X(((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&RevoluteJoint_getMotorSpeed)) java_virtual_method(c23_receiver, "getMotorSpeed", "getMotorSpeed()", (void*) &RevoluteJoint_getMotorSpeed))(c23_receiver); }))) * 180.0 / 3.14159265358979323846)));
            }
            if (J_X(java_string_equals("RevoluteJointMotorEnabled", property))) {
                return J_X(((double) (J_X((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&RevoluteJoint_isMotorEnabled)) java_virtual_method(c23_receiver, "isMotorEnabled", "isMotorEnabled()", (void*) &RevoluteJoint_isMotorEnabled))(c23_receiver); })) ? 1 : 0)))));
            }
            if (J_X(java_string_equals("RevoluteJointLimitsEnabled", property))) {
                return J_X(((double) (J_X((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&RevoluteJoint_isLimitEnabled)) java_virtual_method(c23_receiver, "isLimitEnabled", "isLimitEnabled()", (void*) &RevoluteJoint_isLimitEnabled))(c23_receiver); })) ? 1 : 0)))));
            }
            return 0.0;
        }
        if (J_X(java_instanceof(joint, "PrismaticJoint"))) {
            J_VAR(PrismaticJoint*, current, ((PrismaticJoint*) joint));
            if (J_X(java_string_equals("PrismaticJointAxisAngle", property))) {
                return J_X(J_X(GDPhysicsJointSettings_axisAngle(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PrismaticJoint_getLocalAxisA)) java_virtual_method(c23_receiver, "getLocalAxisA", "getLocalAxisA()", (void*) &PrismaticJoint_getLocalAxisA))(c23_receiver); })))));
            }
            if (J_X(java_string_equals("PrismaticJointSpeed", property))) {
                return J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PrismaticJoint_getJointSpeed)) java_virtual_method(c23_receiver, "getJointSpeed", "getJointSpeed()", (void*) &PrismaticJoint_getJointSpeed))(c23_receiver); })) * scale))));
            }
            if (J_X(java_string_equals("PrismaticJointTranslation", property))) {
                return J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PrismaticJoint_getJointTranslation)) java_virtual_method(c23_receiver, "getJointTranslation", "getJointTranslation()", (void*) &PrismaticJoint_getJointTranslation))(c23_receiver); })) * scale))));
            }
            if (J_X(java_string_equals("PrismaticJointReferenceAngle", property))) {
                return J_X(J_X(((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PrismaticJoint_getReferenceAngle)) java_virtual_method(c23_receiver, "getReferenceAngle", "getReferenceAngle()", (void*) &PrismaticJoint_getReferenceAngle))(c23_receiver); }))) * 180.0 / 3.14159265358979323846)));
            }
            if (J_X(java_string_equals("PrismaticJointMinTranslation", property))) {
                return J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PrismaticJoint_getLowerLimit)) java_virtual_method(c23_receiver, "getLowerLimit", "getLowerLimit()", (void*) &PrismaticJoint_getLowerLimit))(c23_receiver); })) * scale))));
            }
            if (J_X(java_string_equals("PrismaticJointMaxTranslation", property))) {
                return J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PrismaticJoint_getUpperLimit)) java_virtual_method(c23_receiver, "getUpperLimit", "getUpperLimit()", (void*) &PrismaticJoint_getUpperLimit))(c23_receiver); })) * scale))));
            }
            if (J_X(java_string_equals("PrismaticJointMotorForce", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PrismaticJoint_getMotorForce)) java_virtual_method(c23_receiver, "getMotorForce", "getMotorForce(float|)", (void*) &PrismaticJoint_getMotorForce))(c23_receiver, inverseDt); }))));
            }
            if (J_X(java_string_equals("PrismaticJointMotorSpeed", property))) {
                return J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PrismaticJoint_getMotorSpeed)) java_virtual_method(c23_receiver, "getMotorSpeed", "getMotorSpeed()", (void*) &PrismaticJoint_getMotorSpeed))(c23_receiver); })) * scale))));
            }
            if (J_X(java_string_equals("PrismaticJointMaxMotorForce", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PrismaticJoint_getMaxMotorForce)) java_virtual_method(c23_receiver, "getMaxMotorForce", "getMaxMotorForce()", (void*) &PrismaticJoint_getMaxMotorForce))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("PrismaticJointMotorEnabled", property))) {
                return J_X(((double) (J_X((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PrismaticJoint_isMotorEnabled)) java_virtual_method(c23_receiver, "isMotorEnabled", "isMotorEnabled()", (void*) &PrismaticJoint_isMotorEnabled))(c23_receiver); })) ? 1 : 0)))));
            }
            if (J_X(java_string_equals("PrismaticJointLimitsEnabled", property))) {
                return J_X(((double) (J_X((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PrismaticJoint_isLimitEnabled)) java_virtual_method(c23_receiver, "isLimitEnabled", "isLimitEnabled()", (void*) &PrismaticJoint_isLimitEnabled))(c23_receiver); })) ? 1 : 0)))));
            }
            return 0.0;
        }
        if (J_X(java_instanceof(joint, "PulleyJoint"))) {
            J_VAR(PulleyJoint*, current, ((PulleyJoint*) joint));
            if (J_X(java_string_equals("PulleyJointFirstLength", property))) {
                return J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PulleyJoint_getLengthA)) java_virtual_method(c23_receiver, "getLengthA", "getLengthA()", (void*) &PulleyJoint_getLengthA))(c23_receiver); })) * scale))));
            }
            if (J_X(java_string_equals("PulleyJointSecondLength", property))) {
                return J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PulleyJoint_getLengthB)) java_virtual_method(c23_receiver, "getLengthB", "getLengthB()", (void*) &PulleyJoint_getLengthB))(c23_receiver); })) * scale))));
            }
            if (J_X(java_string_equals("PulleyJointFirstGroundAnchorX", property))) {
                return J_X(((double) (J_X(J_L(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PulleyJoint_getGroundAnchorA)) java_virtual_method(c23_receiver, "getGroundAnchorA", "getGroundAnchorA()", (void*) &PulleyJoint_getGroundAnchorA))(c23_receiver); }))->x) * scale))));
            }
            if (J_X(java_string_equals("PulleyJointFirstGroundAnchorY", property))) {
                return J_X(((double) (J_X(J_L(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PulleyJoint_getGroundAnchorA)) java_virtual_method(c23_receiver, "getGroundAnchorA", "getGroundAnchorA()", (void*) &PulleyJoint_getGroundAnchorA))(c23_receiver); }))->y) * scale))));
            }
            if (J_X(java_string_equals("PulleyJointSecondGroundAnchorX", property))) {
                return J_X(((double) (J_X(J_L(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PulleyJoint_getGroundAnchorB)) java_virtual_method(c23_receiver, "getGroundAnchorB", "getGroundAnchorB()", (void*) &PulleyJoint_getGroundAnchorB))(c23_receiver); }))->x) * scale))));
            }
            if (J_X(java_string_equals("PulleyJointSecondGroundAnchorY", property))) {
                return J_X(((double) (J_X(J_L(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PulleyJoint_getGroundAnchorB)) java_virtual_method(c23_receiver, "getGroundAnchorB", "getGroundAnchorB()", (void*) &PulleyJoint_getGroundAnchorB))(c23_receiver); }))->y) * scale))));
            }
            if (J_X(java_string_equals("PulleyJointRatio", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&PulleyJoint_getRatio)) java_virtual_method(c23_receiver, "getRatio", "getRatio()", (void*) &PulleyJoint_getRatio))(c23_receiver); }))));
            }
            return 0.0;
        }
        if (J_X(java_instanceof(joint, "GearJoint"))) {
            J_VAR(GearJoint*, current, ((GearJoint*) joint));
            if (J_X(java_string_equals("GearJointRatio", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&GearJoint_getRatio)) java_virtual_method(c23_receiver, "getRatio", "getRatio()", (void*) &GearJoint_getRatio))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("GearJointFirstJoint", property))) {
                return J_X(J_X(GDPhysicsJointSettings_id(joints, J_X(({ void* c23_receiver = (void*) (current); ((typeof(&GearJoint_getJoint1)) java_virtual_method(c23_receiver, "getJoint1", "getJoint1()", (void*) &GearJoint_getJoint1))(c23_receiver); })))));
            }
            if (J_X(java_string_equals("GearJointSecondJoint", property))) {
                return J_X(J_X(GDPhysicsJointSettings_id(joints, J_X(({ void* c23_receiver = (void*) (current); ((typeof(&GearJoint_getJoint2)) java_virtual_method(c23_receiver, "getJoint2", "getJoint2()", (void*) &GearJoint_getJoint2))(c23_receiver); })))));
            }
            return 0.0;
        }
        if (J_X(java_instanceof(joint, "MouseJoint"))) {
            J_VAR(MouseJoint*, current, ((MouseJoint*) joint));
            if (J_X(java_string_equals("MouseJointTargetX", property))) {
                return J_X(((double) (J_X(J_L(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&MouseJoint_getTarget)) java_virtual_method(c23_receiver, "getTarget", "getTarget()", (void*) &MouseJoint_getTarget))(c23_receiver); }))->x) * scale))));
            }
            if (J_X(java_string_equals("MouseJointTargetY", property))) {
                return J_X(((double) (J_X(J_L(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&MouseJoint_getTarget)) java_virtual_method(c23_receiver, "getTarget", "getTarget()", (void*) &MouseJoint_getTarget))(c23_receiver); }))->y) * scale))));
            }
            if (J_X(java_string_equals("MouseJointMaxForce", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&MouseJoint_getMaxForce)) java_virtual_method(c23_receiver, "getMaxForce", "getMaxForce()", (void*) &MouseJoint_getMaxForce))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("MouseJointFrequency", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&MouseJoint_getFrequency)) java_virtual_method(c23_receiver, "getFrequency", "getFrequency()", (void*) &MouseJoint_getFrequency))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("MouseJointDampingRatio", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&MouseJoint_getDampingRatio)) java_virtual_method(c23_receiver, "getDampingRatio", "getDampingRatio()", (void*) &MouseJoint_getDampingRatio))(c23_receiver); }))));
            }
            return 0.0;
        }
        if (J_X(java_instanceof(joint, "WheelJoint"))) {
            J_VAR(WheelJoint*, current, ((WheelJoint*) joint));
            if (J_X(java_string_equals("WheelJointAxisAngle", property))) {
                return J_X(J_X(GDPhysicsJointSettings_axisAngle(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WheelJoint_getLocalAxisA)) java_virtual_method(c23_receiver, "getLocalAxisA", "getLocalAxisA()", (void*) &WheelJoint_getLocalAxisA))(c23_receiver); })))));
            }
            if (J_X(java_string_equals("WheelJointTranslation", property))) {
                return J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WheelJoint_getJointTranslation)) java_virtual_method(c23_receiver, "getJointTranslation", "getJointTranslation()", (void*) &WheelJoint_getJointTranslation))(c23_receiver); })) * scale))));
            }
            if (J_X(java_string_equals("WheelJointSpeed", property))) {
                return J_X(J_X(((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WheelJoint_getJointSpeed)) java_virtual_method(c23_receiver, "getJointSpeed", "getJointSpeed()", (void*) &WheelJoint_getJointSpeed))(c23_receiver); }))) * 180.0 / 3.14159265358979323846)));
            }
            if (J_X(java_string_equals("WheelJointMaxMotorTorque", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WheelJoint_getMaxMotorTorque)) java_virtual_method(c23_receiver, "getMaxMotorTorque", "getMaxMotorTorque()", (void*) &WheelJoint_getMaxMotorTorque))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("WheelJointMotorTorque", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WheelJoint_getMotorTorque)) java_virtual_method(c23_receiver, "getMotorTorque", "getMotorTorque(float|)", (void*) &WheelJoint_getMotorTorque))(c23_receiver, inverseDt); }))));
            }
            if (J_X(java_string_equals("WheelJointMotorSpeed", property))) {
                return J_X(J_X(((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WheelJoint_getMotorSpeed)) java_virtual_method(c23_receiver, "getMotorSpeed", "getMotorSpeed()", (void*) &WheelJoint_getMotorSpeed))(c23_receiver); }))) * 180.0 / 3.14159265358979323846)));
            }
            if (J_X(java_string_equals("WheelJointFrequency", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WheelJoint_getSpringFrequencyHz)) java_virtual_method(c23_receiver, "getSpringFrequencyHz", "getSpringFrequencyHz()", (void*) &WheelJoint_getSpringFrequencyHz))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("WheelJointDampingRatio", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WheelJoint_getSpringDampingRatio)) java_virtual_method(c23_receiver, "getSpringDampingRatio", "getSpringDampingRatio()", (void*) &WheelJoint_getSpringDampingRatio))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("WheelJointMotorEnabled", property))) {
                return J_X(((double) (J_X((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WheelJoint_isMotorEnabled)) java_virtual_method(c23_receiver, "isMotorEnabled", "isMotorEnabled()", (void*) &WheelJoint_isMotorEnabled))(c23_receiver); })) ? 1 : 0)))));
            }
            return 0.0;
        }
        if (J_X(java_instanceof(joint, "FrictionJoint"))) {
            J_VAR(FrictionJoint*, current, ((FrictionJoint*) joint));
            if (J_X(java_string_equals("FrictionJointMaxForce", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&FrictionJoint_getMaxForce)) java_virtual_method(c23_receiver, "getMaxForce", "getMaxForce()", (void*) &FrictionJoint_getMaxForce))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("FrictionJointMaxTorque", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&FrictionJoint_getMaxTorque)) java_virtual_method(c23_receiver, "getMaxTorque", "getMaxTorque()", (void*) &FrictionJoint_getMaxTorque))(c23_receiver); }))));
            }
            return 0.0;
        }
        if (J_X(java_instanceof(joint, "RopeJoint"))) {
            J_VAR(RopeJoint*, current, ((RopeJoint*) joint));
            if (J_X(java_string_equals("RopeJointMaxLength", property))) {
                return J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (current); ((typeof(&RopeJoint_getMaxLength)) java_virtual_method(c23_receiver, "getMaxLength", "getMaxLength()", (void*) &RopeJoint_getMaxLength))(c23_receiver); })) * scale))));
            }
            return 0.0;
        }
        if (J_X(java_instanceof(joint, "WeldJoint"))) {
            J_VAR(WeldJoint*, current, ((WeldJoint*) joint));
            if (J_X(java_string_equals("WeldJointReferenceAngle", property))) {
                return J_X(J_X(((J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WeldJoint_getReferenceAngle)) java_virtual_method(c23_receiver, "getReferenceAngle", "getReferenceAngle()", (void*) &WeldJoint_getReferenceAngle))(c23_receiver); }))) * 180.0 / 3.14159265358979323846)));
            }
            if (J_X(java_string_equals("WeldJointFrequency", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WeldJoint_getFrequency)) java_virtual_method(c23_receiver, "getFrequency", "getFrequency()", (void*) &WeldJoint_getFrequency))(c23_receiver); }))));
            }
            if (J_X(java_string_equals("WeldJointDampingRatio", property))) {
                return J_X(((double) J_X(({ void* c23_receiver = (void*) (current); ((typeof(&WeldJoint_getDampingRatio)) java_virtual_method(c23_receiver, "getDampingRatio", "getDampingRatio()", (void*) &WeldJoint_getDampingRatio))(c23_receiver); }))));
            }
            return 0.0;
        }
        return 0.0;
}


void GDPhysicsJointSettings_update(Joint* joint, const char* property, double value, float scale) {
    GDPhysicsJointSettings_staticInit();
        if (J_X(J_X(isnan(value)) || J_X(isinf(value)))) {
            return;
        }
        float v = ((float) value);
        if (J_X(java_instanceof(joint, "DistanceJoint"))) {
            J_VAR(DistanceJoint*, target, ((DistanceJoint*) joint));
            if (J_X(J_X(java_string_equals(property, "DistanceJointLength")) && v > 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&DistanceJoint_setLength)) java_virtual_method(c23_receiver, "setLength", "setLength(float|)", (void*) &DistanceJoint_setLength))(c23_receiver, v / scale); }));
            } else if (J_X(J_X(java_string_equals(property, "DistanceJointFrequency")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&DistanceJoint_setFrequency)) java_virtual_method(c23_receiver, "setFrequency", "setFrequency(float|)", (void*) &DistanceJoint_setFrequency))(c23_receiver, v); }));
            } else if (J_X(J_X(java_string_equals(property, "DistanceJointDampingRatio")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&DistanceJoint_setDampingRatio)) java_virtual_method(c23_receiver, "setDampingRatio", "setDampingRatio(float|)", (void*) &DistanceJoint_setDampingRatio))(c23_receiver, v); }));
            }
        } else if (J_X(java_instanceof(joint, "RevoluteJoint"))) {
            J_VAR(RevoluteJoint*, target, ((RevoluteJoint*) joint));
            if (J_X(J_X(java_string_equals(property, "RevoluteJointMaxMotorTorque")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&RevoluteJoint_setMaxMotorTorque)) java_virtual_method(c23_receiver, "setMaxMotorTorque", "setMaxMotorTorque(float|)", (void*) &RevoluteJoint_setMaxMotorTorque))(c23_receiver, v); }));
            } else if (J_X(java_string_equals(property, "RevoluteJointMotorSpeed"))) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&RevoluteJoint_setMotorSpeed)) java_virtual_method(c23_receiver, "setMotorSpeed", "setMotorSpeed(float|)", (void*) &RevoluteJoint_setMotorSpeed))(c23_receiver, J_X(((float) J_X(((value) * 3.14159265358979323846 / 180.0))))); }));
            }
        } else if (J_X(java_instanceof(joint, "PrismaticJoint"))) {
            J_VAR(PrismaticJoint*, target, ((PrismaticJoint*) joint));
            if (J_X(J_X(java_string_equals(property, "PrismaticJointMaxMotorForce")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&PrismaticJoint_setMaxMotorForce)) java_virtual_method(c23_receiver, "setMaxMotorForce", "setMaxMotorForce(float|)", (void*) &PrismaticJoint_setMaxMotorForce))(c23_receiver, v); }));
            } else if (J_X(java_string_equals(property, "PrismaticJointMotorSpeed"))) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&PrismaticJoint_setMotorSpeed)) java_virtual_method(c23_receiver, "setMotorSpeed", "setMotorSpeed(float|)", (void*) &PrismaticJoint_setMotorSpeed))(c23_receiver, v / scale); }));
            }
        } else if (J_X(java_instanceof(joint, "MouseJoint"))) {
            J_VAR(MouseJoint*, target, ((MouseJoint*) joint));
            if (J_X(J_X(java_string_equals(property, "MouseJointFrequency")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&MouseJoint_setFrequency)) java_virtual_method(c23_receiver, "setFrequency", "setFrequency(float|)", (void*) &MouseJoint_setFrequency))(c23_receiver, v); }));
            } else if (J_X(J_X(java_string_equals(property, "MouseJointDampingRatio")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&MouseJoint_setDampingRatio)) java_virtual_method(c23_receiver, "setDampingRatio", "setDampingRatio(float|)", (void*) &MouseJoint_setDampingRatio))(c23_receiver, v); }));
            } else if (J_X(J_X(java_string_equals(property, "MouseJointMaxForce")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&MouseJoint_setMaxForce)) java_virtual_method(c23_receiver, "setMaxForce", "setMaxForce(float|)", (void*) &MouseJoint_setMaxForce))(c23_receiver, v); }));
            }
        } else if (J_X(java_instanceof(joint, "WheelJoint"))) {
            J_VAR(WheelJoint*, target, ((WheelJoint*) joint));
            if (J_X(J_X(java_string_equals(property, "WheelJointFrequency")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&WheelJoint_setSpringFrequencyHz)) java_virtual_method(c23_receiver, "setSpringFrequencyHz", "setSpringFrequencyHz(float|)", (void*) &WheelJoint_setSpringFrequencyHz))(c23_receiver, v); }));
            } else if (J_X(J_X(java_string_equals(property, "WheelJointDampingRatio")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&WheelJoint_setSpringDampingRatio)) java_virtual_method(c23_receiver, "setSpringDampingRatio", "setSpringDampingRatio(float|)", (void*) &WheelJoint_setSpringDampingRatio))(c23_receiver, v); }));
            } else if (J_X(J_X(java_string_equals(property, "WheelJointMaxMotorTorque")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&WheelJoint_setMaxMotorTorque)) java_virtual_method(c23_receiver, "setMaxMotorTorque", "setMaxMotorTorque(float|)", (void*) &WheelJoint_setMaxMotorTorque))(c23_receiver, v); }));
            } else if (J_X(java_string_equals(property, "WheelJointMotorSpeed"))) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&WheelJoint_setMotorSpeed)) java_virtual_method(c23_receiver, "setMotorSpeed", "setMotorSpeed(float|)", (void*) &WheelJoint_setMotorSpeed))(c23_receiver, J_X(((float) J_X(((value) * 3.14159265358979323846 / 180.0))))); }));
            }
        } else if (J_X(java_instanceof(joint, "WeldJoint"))) {
            J_VAR(WeldJoint*, target, ((WeldJoint*) joint));
            if (J_X(J_X(java_string_equals(property, "WeldJointFrequency")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&WeldJoint_setFrequency)) java_virtual_method(c23_receiver, "setFrequency", "setFrequency(float|)", (void*) &WeldJoint_setFrequency))(c23_receiver, v); }));
            } else if (J_X(J_X(java_string_equals(property, "WeldJointDampingRatio")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&WeldJoint_setDampingRatio)) java_virtual_method(c23_receiver, "setDampingRatio", "setDampingRatio(float|)", (void*) &WeldJoint_setDampingRatio))(c23_receiver, v); }));
            }
        } else if (J_X(java_instanceof(joint, "FrictionJoint"))) {
            J_VAR(FrictionJoint*, target, ((FrictionJoint*) joint));
            if (J_X(J_X(java_string_equals(property, "FrictionJointMaxTorque")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&FrictionJoint_setMaxTorque)) java_virtual_method(c23_receiver, "setMaxTorque", "setMaxTorque(float|)", (void*) &FrictionJoint_setMaxTorque))(c23_receiver, v); }));
            } else if (J_X(J_X(java_string_equals(property, "FrictionJointMaxForce")) && v >= 0.0f)) {
                J_S(({ void* c23_receiver = (void*) (target); ((typeof(&FrictionJoint_setMaxForce)) java_virtual_method(c23_receiver, "setMaxForce", "setMaxForce(float|)", (void*) &FrictionJoint_setMaxForce))(c23_receiver, v); }));
            }
        } else if (J_X(J_X(java_instanceof(joint, "GearJoint")) && J_X(java_string_equals(property, "GearJointRatio")))) {
            J_S(({ void* c23_receiver = (void*) ((((GearJoint*) joint))); ((typeof(&GearJoint_setRatio)) java_virtual_method(c23_receiver, "setRatio", "setRatio(float|)", (void*) &GearJoint_setRatio))(c23_receiver, v); }));
        } else if (J_X(J_X(J_X(java_instanceof(joint, "RopeJoint")) && J_X(java_string_equals(property, "RopeJointMaxLength"))) && v > 0.0f)) {
            J_S(({ void* c23_receiver = (void*) ((((RopeJoint*) joint))); ((typeof(&RopeJoint_setMaxLength)) java_virtual_method(c23_receiver, "setMaxLength", "setMaxLength(float|)", (void*) &RopeJoint_setMaxLength))(c23_receiver, v / scale); }));
        }
}

