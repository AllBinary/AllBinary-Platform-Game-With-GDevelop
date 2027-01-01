// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDJointConnector.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsJoints.h")
#include "org/allbinary/game/canvas/GDPhysicsJoints.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/util/GDPhysicsWorld.h")
#include "org/allbinary/util/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("java/util/GDPhysicsWorld.h")
#include "java/util/GDPhysicsWorld.h"
#elif __has_include("java/io/GDPhysicsWorld.h")
#include "java/io/GDPhysicsWorld.h"
#elif __has_include("java/lang/reflect/GDPhysicsWorld.h")
#include "java/lang/reflect/GDPhysicsWorld.h"
#elif __has_include("java/net/GDPhysicsWorld.h")
#include "java/net/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/util/GDPhysicsWorld.h")
#include "org/allbinary/util/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("java/util/GDPhysicsWorld.h")
#include "java/util/GDPhysicsWorld.h"
#elif __has_include("java/io/GDPhysicsWorld.h")
#include "java/io/GDPhysicsWorld.h"
#elif __has_include("java/lang/reflect/GDPhysicsWorld.h")
#include "java/lang/reflect/GDPhysicsWorld.h"
#elif __has_include("java/net/GDPhysicsWorld.h")
#include "java/net/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/util/GDPhysicsWorld.h")
#include "org/allbinary/util/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("java/util/GDPhysicsWorld.h")
#include "java/util/GDPhysicsWorld.h"
#elif __has_include("java/io/GDPhysicsWorld.h")
#include "java/io/GDPhysicsWorld.h"
#elif __has_include("java/lang/reflect/GDPhysicsWorld.h")
#include "java/lang/reflect/GDPhysicsWorld.h"
#elif __has_include("java/net/GDPhysicsWorld.h")
#include "java/net/GDPhysicsWorld.h"
#endif


static const char* GDJointConnector_ID = "JointID";
static constexpr double GDJointConnector_WELD_FREQUENCY = 30.0;
static constexpr double GDJointConnector_WELD_DAMPING = 1.0;
JAVA_REFS_OF(GDJointConnector, nullptr, JAVA_FIELD_OFFSET(GDJointConnector, joint), JAVA_FIELD_OFFSET(GDJointConnector, distance), JAVA_FIELD_OFFSET(GDJointConnector, frequency), JAVA_FIELD_OFFSET(GDJointConnector, damping), JAVA_FIELD_OFFSET(GDJointConnector, breakingForce), JAVA_FIELD_OFFSET(GDJointConnector, motor), JAVA_FIELD_OFFSET(GDJointConnector, speed), JAVA_FIELD_OFFSET(GDJointConnector, torque), JAVA_FIELD_OFFSET(GDJointConnector, limits), JAVA_FIELD_OFFSET(GDJointConnector, lower), JAVA_FIELD_OFFSET(GDJointConnector, upper), -1);




static const char* GDJointConnector_number(double value);

static int32_t GDJointConnector_create(GDJointConnector* this, GDInstruction* data, const char* operation, GDGameLayer* marker, GDGameLayer* first, GDGameLayer* second, bool commonAnchor);

static void GDJointConnector_connect(GDJointConnector* this, GDInstruction* data, const char* operation, GDGameLayer* marker, ArrayList* bodies);

static bool GDJointConnector_update(GDJointConnector* this, GDInstruction* data, const char* operation);


static void GDJointConnector_staticInitBody(void) {
}

void GDJointConnector_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDJointConnector", GDJointConnector_staticInitBody);
}

void GDJointConnector_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDJointConnector", nullptr);
    java_register_class_name("GDJointConnector", "org.allbinary.game.canvas.GDJointConnector");
    java_register_method("GDJointConnector", "<new>", (void*) GDJointConnector_new);
    java_register_method("GDJointConnector", "configure", (void*) GDJointConnector_configure);
    java_register_method("GDJointConnector", "configure(double|double|double|double|boolean|double|double|boolean|double|double|)", (void*) GDJointConnector_configure);
    java_register_method("GDJointConnector", "configure@11", (void*) GDJointConnector_configure);
    java_register_method("GDJointConnector", "create", (void*) GDJointConnector_create);
    java_register_method("GDJointConnector", "create(GDInstruction|String|GDGameLayer|GDGameLayer|GDGameLayer|boolean|)", (void*) GDJointConnector_create);
    java_register_method("GDJointConnector", "create@7", (void*) GDJointConnector_create);
    java_register_method("GDJointConnector", "connect", (void*) GDJointConnector_connect);
    java_register_method("GDJointConnector", "connect(GDInstruction|String|GDGameLayer|ArrayList|)", (void*) GDJointConnector_connect);
    java_register_method("GDJointConnector", "connect@5", (void*) GDJointConnector_connect);
    java_register_method("GDJointConnector", "update", (void*) GDJointConnector_update);
    java_register_method("GDJointConnector", "update(GDInstruction|String|)", (void*) GDJointConnector_update);
    java_register_method("GDJointConnector", "update@3", (void*) GDJointConnector_update);
    registered = true;
}

static void GDJointConnector_initFields(GDJointConnector* this) {
    
    
    
    
    
    
    
    
    
    
    
}

void GDJointConnector_init(GDJointConnector* this) {
    GDJointConnector_register();
    GDJointConnector_staticInit();
    GDJointConnector_initFields(this);
}

GDJointConnector* GDJointConnector_new(void) {
    GDJointConnector* this = JAVA_NEW(GDJointConnector);
    GDJointConnector_init(this);
    return this;
}


void GDJointConnector_configure(GDJointConnector* this, double distance, double frequency, double damping, double breakingForce, bool motor, double speed, double torque, bool limits, double lower, double upper) {
        J_S(J_SET(this->distance, distance));
        J_S(J_SET(this->frequency, frequency));
        J_S(J_SET(this->damping, damping));
        J_S(J_SET(this->breakingForce, breakingForce));
        J_S(J_SET(this->motor, motor));
        J_S(J_SET(this->speed, speed));
        J_S(J_SET(this->torque, torque));
        J_S(J_SET(this->limits, limits));
        J_S(J_SET(this->lower, lower));
        J_S(J_SET(this->upper, upper));
}


bool GDJointConnector_contains(GDObject* area, GDObject* point) {
    GDJointConnector_staticInit();
        double angle = J_X(J_X(((J_X(({ void* c23_receiver = (void*) (area); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) * 3.14159265358979323846 / 180.0)));
        double cos = J_X(J_X(__builtin_cos(angle)));
        double sin = J_X(J_X(__builtin_sin(angle)));
        double dx = J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (area); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); }))))));
        double dy = J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (area); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); }))))));
        return J_X(J_X(J_X(J_X(JAVA_ABS(dx * cos + dy * sin)) <= J_X(((double) J_F(area->width)) * 0.5)) && J_X(J_X(JAVA_ABS(dy * cos - dx * sin)) <= J_X(((double) J_F(area->height)) * 0.5))));
}


static const char* GDJointConnector_number(double value) {
    GDJointConnector_staticInit();
        return J_X(J_X(java_string_of(value)));
}


// throws Exception
static int32_t GDJointConnector_create(GDJointConnector* this, GDInstruction* data, const char* operation, GDGameLayer* marker, GDGameLayer* first, GDGameLayer* second, bool commonAnchor) {
        J_VAR(GDObject*, a, J_X((commonAnchor ? J_F(marker->gdObject) : J_F(first->gdObject))));
        J_VAR(GDObject*, b, J_X((commonAnchor ? J_F(marker->gdObject) : J_F(second->gdObject))));
        J_VAR(const char*, x1, J_X(java_string_of(J_X(({ void* c23_receiver = (void*) (a); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })))));
        J_VAR(const char*, y1, J_X(java_string_of(J_X(({ void* c23_receiver = (void*) (a); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })))));
        J_VAR(const char*, x2, J_X(java_string_of(J_X(({ void* c23_receiver = (void*) (b); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })))));
        J_VAR(const char*, y2, J_X(java_string_of(J_X(({ void* c23_receiver = (void*) (b); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })))));
        J_VAR(const char*, angle, J_X(java_string_of(J_X(J_X(({ void* c23_receiver = (void*) (J_F(second->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(first->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))))));
        J_VAR0(const char**, args);
        J_VAR0(const char*, type);
        {
            J_VAR(const char*, c23Text2, operation);
            switch (J_X((J_X(java_string_equals(c23Text2, "CreateRevoluteJoints")) ? 0 : J_X((J_X(java_string_equals(c23Text2, "CreateWeldJoints")) ? 1 : J_X((J_X(java_string_equals(c23Text2, "CreateDistanceJoints")) ? 2 : J_X((J_X(java_string_equals(c23Text2, "CreateRopeJoints")) ? 3 : -1))))))))) {
                case 0:
                    J_S(J_SETV(type, "Physics2::AddRevoluteJointBetweenTwoBodies"));
                    J_S(J_SETV(args, J_X(({ auto jo1 = J_X(J_X(java_string_of(J_F(this->limits)))); auto jo2 = J_X(J_X(GDJointConnector_number(J_F(this->lower)))); auto jo3 = J_X(J_X(GDJointConnector_number(J_F(this->upper)))); auto jo4 = J_X(J_X(java_string_of(J_F(this->motor)))); auto jo5 = J_X(J_X(GDJointConnector_number(J_F(this->speed)))); ((const char**) JAVA_ARRAY_FROM(const char*, 16, (const char*[]){ "", "", x1, y1, "", x2, y2, jo1, angle, jo2, jo3, jo4, jo5, J_X(GDJointConnector_number(J_F(this->torque))), "no", "" })); }))));
                    break;
                case 1:
                    J_S(J_SETV(type, "Physics2::AddWeldJoint"));
                    J_S(J_SETV(args, J_X(({ auto jo6 = J_X(J_X(GDJointConnector_number(J_F(GDJointConnector_WELD_FREQUENCY)))); ((const char**) JAVA_ARRAY_FROM(const char*, 12, (const char*[]){ "", "", x1, y1, "", x2, y2, angle, jo6, J_X(GDJointConnector_number(J_F(GDJointConnector_WELD_DAMPING))), "no", "" })); }))));
                    break;
                case 2:
                    J_S(J_SETV(type, "Physics2::AddDistanceJoint"));
                    J_S(J_SETV(args, J_X(({ auto jo7 = J_X(J_X(GDJointConnector_number(J_F(this->distance)))); auto jo8 = J_X(J_X(GDJointConnector_number(J_F(this->frequency)))); ((const char**) JAVA_ARRAY_FROM(const char*, 12, (const char*[]){ "", "", x1, y1, "", x2, y2, jo7, jo8, J_X(GDJointConnector_number(J_F(this->damping))), "no", "" })); }))));
                    break;
                case 3:
                    J_S(J_SETV(type, "Physics2::AddRopeJoint"));
                    J_S(J_SETV(args, J_X(((const char**) JAVA_ARRAY_FROM(const char*, 10, (const char*[]){ "", "", x1, y1, "", x2, y2, J_X(GDJointConnector_number(J_F(this->distance))), "no", "" })))));
                    break;
                default:
                    return 0;
            }
        }
        J_VAR(GDInstruction*, action, J_X(GDInstruction_new(J_F(data->base.scene), J_F(data->base.game), J_X(JAVA_ARRAY_NEW(BasicArrayList*, 0)), type, false, args)));
        return J_X(J_X(GDPhysicsWorld_connect(J_X(({ void* c23_receiver = (void*) (J_F(data->base.state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); })), type, first, second, action)));
}


// throws Exception
static void GDJointConnector_connect(GDJointConnector* this, GDInstruction* data, const char* operation, GDGameLayer* marker, ArrayList* bodies) {
        if (J_X(J_X(J_F(this->joint) != 0) || J_X(({ void* c23_receiver = (void*) (marker); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
            return;
        }
        bool common = J_X(J_X(J_X(java_string_equals(operation, "CreateWeldJoints")) || J_X(java_string_equals(operation, "CreateRevoluteJoints"))));
        J_VAR(GDGameLayer*, first, marker);
        {
            J_VAR(void*, java_iterable_7, (void*) (bodies));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, candidate, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(candidate == first || candidate == marker || J_X(({ void* c23_receiver = (void*) (candidate); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                continue;
            }
            if (J_X(!(J_X((common ? J_X(GDJointConnector_contains(J_F(candidate->gdObject), J_F(marker->gdObject))) : J_X(GDJointConnector_contains(J_F(marker->gdObject), J_F(candidate->gdObject)))))))) {
                continue;
            }
            if (first == marker) {
                J_S(J_SETV(first, candidate));
                J_S(GDInstruction_link(first, marker));
            } else {
                J_S(J_SET(this->joint, J_X(GDJointConnector_create(this, data, operation, marker, first, candidate, common))));
                if (J_X(J_F(this->joint) != 0)) {
                    J_S(GDInstruction_link(candidate, marker));
                    J_S(({ void* c23_receiver = (void*) (J_F(data->base.variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(marker->gdObject), J_F(GDJointConnector_ID), J_X(JAVA_BOX(J_F(this->joint)))); }));
                }
                break;
            }
            }
        }
}


// throws Exception
static bool GDJointConnector_update(GDJointConnector* this, GDInstruction* data, const char* operation) {
        {
            J_VAR(const char*, c23Text1, operation);
            switch (J_X((J_X(java_string_equals(c23Text1, "SetBreakingForce")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "SetEnableMotor")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "SetMotorEnabled")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "SetMotorStrength")) ? 3 : J_X((J_X(java_string_equals(c23Text1, "SetMotorSpeed")) ? 4 : J_X((J_X(java_string_equals(c23Text1, "SetEnableAngleLimits")) ? 5 : J_X((J_X(java_string_equals(c23Text1, "SetClockwiseAngleLimit")) ? 6 : J_X((J_X(java_string_equals(c23Text1, "SetCounterClockwiseAngleLimit")) ? 7 : J_X((J_X(java_string_equals(c23Text1, "SetFrequency")) ? 8 : J_X((J_X(java_string_equals(c23Text1, "SetDampingRatio")) ? 9 : J_X((J_X(java_string_equals(c23Text1, "SetMaxDistance")) ? 10 : J_X((J_X(java_string_equals(c23Text1, "BreakJointIfNeeded")) ? 11 : -1))))))))))))))))))))))))) {
                case 0:
                    J_S(J_SET(this->breakingForce, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); }))));
                    break;
                case 1:
                case 2:
                    J_S(J_SET(this->motor, J_X(GDPhysicsJoints_enabled(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); }))))));
                    break;
                case 3:
                    J_S(J_SET(this->torque, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); }))));
                    break;
                case 4:
                    J_S(J_SET(this->speed, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); }))));
                    break;
                case 5:
                    J_S(J_SET(this->limits, J_X(GDPhysicsJoints_enabled(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); }))))));
                    break;
                case 6:
                    J_S(J_SET(this->upper, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); }))));
                    break;
                case 7:
                    J_S(J_SET(this->lower, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); }))));
                    break;
                case 8:
                    J_S(J_SET(this->frequency, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); }))));
                    break;
                case 9:
                    J_S(J_SET(this->damping, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); }))));
                    break;
                case 10:
                    J_S(J_SET(this->distance, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); }))));
                    break;
                case 11:
                    if (J_X(J_X(J_F(this->joint) > 0) && J_X(({ auto jo1 = J_X(J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(data->base.state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); GDPhysicsWorld_reactionForce(jo2, J_F(this->joint)); }))); (bool) (jo1 >= J_F(this->breakingForce)); })))) {
                        J_S(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(data->base.state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); GDPhysicsWorld_remove(jo3, J_F(this->joint)); }));
                        J_S(J_SET(this->joint, -1));
                    }
                    break;
                default:
                    return false;
            }
        }
        return true;
}


// throws Exception
bool GDJointConnector_execute(GDInstruction* data, const char* type, GDGameLayer** picked, int32_t index) {
    GDJointConnector_staticInit();
        J_VAR(const char*, operation, J_X(java_substring_from(type, J_X(J_X(java_string_lastIndexOf(type, "::")) + 2))));
        if (J_X(java_string_startsWith(operation, "Create"))) {
            J_VAR(ArrayList*, bodies, J_X(ArrayList_new()));
            J_S(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); })), bodies); }));
            J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 3); }))); ({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, jo1, J_F(data->base.selection)); }); }));
            {
                J_VAR(void*, java_iterable_10, (void*) (J_F(data->base.selection)));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDGameLayer*, marker, java_iterator_10 == nullptr ? J_F(((GDGameLayer**) java_iterable_10)[java_index_10]) : (GDGameLayer*) java_iterator_next(java_iterator_10));
                J_S(GDJointConnector_connect(JAVA_RECEIVER(J_X(({ void* c23_receiver = (void*) (J_F(data->base.state)); ((typeof(&GDInstructionState_jointConnector)) java_virtual_method(c23_receiver, "jointConnector", "jointConnector(GDGameLayer|)", (void*) &GDInstructionState_jointConnector))(c23_receiver, marker); }))), data, operation, marker, bodies));
                }
            }
            return true;
        }
        J_S(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))); ({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, jo2, J_F(data->base.selection)); }); }));
        if (index >= 0) {
            return J_X(J_X(J_X(index < J_X(ArrayList_size(J_F(data->base.selection)))) && J_X(GDJointConnector_update(JAVA_RECEIVER(J_X(({ auto jo3 = J_X(J_F(data->base.state)); ({ void* c23_receiver = (void*) (jo3); ((typeof(&GDInstructionState_jointConnector)) java_virtual_method(c23_receiver, "jointConnector", "jointConnector(GDGameLayer|)", (void*) &GDInstructionState_jointConnector))(c23_receiver, J_X(ArrayList_get(J_F(data->base.selection), index))); }); }))), data, operation))));
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (picked));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, marker, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(marker != nullptr && J_X(ArrayList_contains(J_F(data->base.selection), marker)))) {
                return J_X(J_X(GDJointConnector_update(JAVA_RECEIVER(J_X(({ void* c23_receiver = (void*) (J_F(data->base.state)); ((typeof(&GDInstructionState_jointConnector)) java_virtual_method(c23_receiver, "jointConnector", "jointConnector(GDGameLayer|)", (void*) &GDInstructionState_jointConnector))(c23_receiver, marker); }))), data, operation)));
            }
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(data->base.selection)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, marker, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(!J_X(GDJointConnector_update(JAVA_RECEIVER(J_X(({ void* c23_receiver = (void*) (J_F(data->base.state)); ((typeof(&GDInstructionState_jointConnector)) java_virtual_method(c23_receiver, "jointConnector", "jointConnector(GDGameLayer|)", (void*) &GDInstructionState_jointConnector))(c23_receiver, marker); }))), data, operation)))) {
                return false;
            }
            }
        }
        return true;
}

