// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDHedgehogMotion.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


typedef struct GDHedgehogMotion_Body GDHedgehogMotion_Body;
struct GDHedgehogMotion_Body {
    double x;
    double y;
    double vx;
    double vy;
    bool grounded;
    bool placed;
    bool left;
    bool right;
    bool jump;
    bool previousJump;
};
extern const JavaRefs GDHedgehogMotion_Body_refs;


GDHedgehogMotion_Body* GDHedgehogMotion_Body_new(GDGameLayer* layer);
    
void GDHedgehogMotion_Body_init(GDHedgehogMotion_Body* this, GDGameLayer* layer);
#define GDHedgehogMotion_Body_new1 GDHedgehogMotion_Body_new
#define GDHedgehogMotion_Body_init1 GDHedgehogMotion_Body_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDHedgehogMotion_Body_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDHedgehogMotion_Body_register(void);

    
    
    
static double GDHedgehogMotion_Profile_support(GDHedgehogMotion_Profile* this, double x, double bottom, double above, double below);
JAVA_REFS_OF(GDHedgehogMotion, nullptr, JAVA_FIELD_OFFSET(GDHedgehogMotion, bodies), -1);


static GDHedgehogMotion_Body* GDHedgehogMotion_body(GDHedgehogMotion* this, GDGameLayer* layer);



static double GDHedgehogMotion_approach(double value, double target, double change);


static void GDHedgehogMotion_staticInitBody(void) {
}

void GDHedgehogMotion_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDHedgehogMotion", GDHedgehogMotion_staticInitBody);
}

void GDHedgehogMotion_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDHedgehogMotion", nullptr);
    java_register_class_name("GDHedgehogMotion", "org.allbinary.game.canvas.GDHedgehogMotion");
    java_register_method("GDHedgehogMotion", "<new>", (void*) GDHedgehogMotion_new);
    java_register_method("GDHedgehogMotion", "body", (void*) GDHedgehogMotion_body);
    java_register_method("GDHedgehogMotion", "body(GDGameLayer|)", (void*) GDHedgehogMotion_body);
    java_register_method("GDHedgehogMotion", "body@2", (void*) GDHedgehogMotion_body);
    java_register_method("GDHedgehogMotion", "reset", (void*) GDHedgehogMotion_reset);
    java_register_method("GDHedgehogMotion", "reset()", (void*) GDHedgehogMotion_reset);
    java_register_method("GDHedgehogMotion", "reset@1", (void*) GDHedgehogMotion_reset);
    java_register_method("GDHedgehogMotion", "control", (void*) GDHedgehogMotion_control);
    java_register_method("GDHedgehogMotion", "control(GDGameLayer|String|)", (void*) GDHedgehogMotion_control);
    java_register_method("GDHedgehogMotion", "control@3", (void*) GDHedgehogMotion_control);
    java_register_method("GDHedgehogMotion", "step", (void*) GDHedgehogMotion_step);
    java_register_method("GDHedgehogMotion", "step(GDGameLayer|GDInstructionState|GDHedgehogMotion_Profile|long|String|boolean|double|double|double|double|double|double|double|double|double|double|double|)", (void*) GDHedgehogMotion_step);
    java_register_method("GDHedgehogMotion", "step@18", (void*) GDHedgehogMotion_step);
    registered = true;
}

static void GDHedgehogMotion_initFields(GDHedgehogMotion* this) {
    J_S(J_SET(this->bodies, J_X(IdentityHashMap_new())));
}

void GDHedgehogMotion_init(GDHedgehogMotion* this) {
    GDHedgehogMotion_register();
    GDHedgehogMotion_staticInit();
    GDHedgehogMotion_initFields(this);
}

GDHedgehogMotion* GDHedgehogMotion_new(void) {
    GDHedgehogMotion* this = JAVA_NEW(GDHedgehogMotion);
    GDHedgehogMotion_init(this);
    return this;
}


static GDHedgehogMotion_Body* GDHedgehogMotion_body(GDHedgehogMotion* this, GDGameLayer* layer) {
        if (J_X(!J_X(IdentityHashMap_containsKey(J_F(this->bodies), layer)))) {
            J_S(IdentityHashMap_put(J_F(this->bodies), layer, J_X(GDHedgehogMotion_Body_new(layer))));
        }
        return J_X(J_X(IdentityHashMap_get(J_F(this->bodies), layer)));
}


void GDHedgehogMotion_reset(GDHedgehogMotion* this) {
        J_S(IdentityHashMap_clear(J_F(this->bodies)));
}


void GDHedgehogMotion_control(GDHedgehogMotion* this, GDGameLayer* layer, const char* control) {
        J_VAR(GDHedgehogMotion_Body*, body, J_X(GDHedgehogMotion_body(this, layer)));
        if (J_X(java_string_equals("Left", control))) {
            J_S(J_SET(body->left, true));
        } else if (J_X(java_string_equals("Right", control))) {
            J_S(J_SET(body->right, true));
        } else if (J_X(java_string_equals("Jump", control))) {
            J_S(J_SET(body->jump, true));
        }
}


static double GDHedgehogMotion_approach(double value, double target, double change) {
    GDHedgehogMotion_staticInit();
        return J_X(J_X((value < target ? J_X(JAVA_MIN(target, value + change)) : J_X(JAVA_MAX(target, value - change)))));
}


// throws Exception
void GDHedgehogMotion_step(GDHedgehogMotion* this, GDGameLayer* layer, GDInstructionState* state, GDHedgehogMotion_Profile* profile, int64_t milliseconds, const char* name, bool controls, double gravity, double jump, double maxSpeed, double fallLimit, double acceleration, double airAcceleration, double friction, double braking, double jumpReducer, double originToFoot, double sensor) {
        J_VAR(GDHedgehogMotion_Body*, body, J_X(GDHedgehogMotion_body(this, layer)));
        J_VAR(GDObject*, anyType, J_F(layer->gdObject));
        double foot = J_X(((double) J_F(anyType->height)));
        if (controls) {
            J_S(({ auto jold = J_L(body->left); body->left = (typeof_unqual(body->left)) (jold | (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Left"); })))); }));
            J_S(({ auto jold = J_L(body->right); body->right = (typeof_unqual(body->right)) (jold | (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Right"); })))); }));
            J_S(({ auto jold = J_L(body->jump); body->jump = (typeof_unqual(body->jump)) (jold | (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, "Space"); })))); }));
        }
        if (J_X(J_X(({ auto jo1 = J_X(J_X(JAVA_ROUND(J_F(body->x)))); (bool) (jo1 != J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))); })) || J_X(({ auto jo2 = J_X(J_X(JAVA_ROUND(J_F(body->y)))); (bool) (jo2 != J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))); })))) {
            J_S(J_SET(body->x, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))));
            J_S(J_SET(body->y, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))));
            J_S(J_SET(body->grounded, false));
        }
        if (J_X(!J_F(body->placed))) {
            J_S(body->y = JAVA_NARROW(body->y, body->y - (foot - originToFoot)));
            J_S(J_SET(body->placed, true));
        }
        int32_t direction = J_X(J_X((J_X((J_F(body->right) ? 1 : 0))) - (J_X((J_F(body->left) ? 1 : 0)))));
        if (J_X(J_X(J_X(!J_F(body->jump)) && J_F(body->previousJump)) && J_X(J_F(body->vy) < -jump * jumpReducer))) {
            J_S(J_SET(body->vy, -jump * jumpReducer));
        }
        int32_t steps = J_X(J_X(JAVA_MAX(1, J_X(java_double_to_int32(J_X(ceil(J_X(J_X(JAVA_MIN(100, milliseconds)) / 8.0))))))));
        double dt = J_X(J_X(JAVA_DIVIDE(J_X(J_X(JAVA_MIN(100, milliseconds)) * 0.001), steps)));
        for (int32_t i = 0; i < steps; i++) {
            double bottom = J_X(J_X(J_F(body->y) + foot));
            double rate = J_X(J_X((J_F(body->grounded) ? (J_X((direction == 0 ? friction : (J_X((J_X(J_X(J_F(body->vx) * direction) < 0) ? braking : acceleration)))))) : airAcceleration)));
            if (J_X(direction != 0 || J_F(body->grounded))) {
                J_S(J_SET(body->vx, J_X(GDHedgehogMotion_approach(J_F(body->vx), ((double) direction) * maxSpeed, rate * dt))));
            }
            if (J_X(J_X(J_F(body->grounded) && J_F(body->jump)) && J_X(!J_F(body->previousJump)))) {
                J_S(J_SET(body->vy, -jump));
                J_S(J_SET(body->grounded, false));
            }
            double dx = J_X(J_X(J_F(body->vx) * dt));
            J_S(body->x = JAVA_NARROW(body->x, body->x + (dx)));
            J_S(J_SET(body->vy, J_X(JAVA_MIN(fallLimit, J_X(J_F(body->vy) + gravity * dt)))));
            double dy = J_X(J_X(J_F(body->vy) * dt));
            double snap = J_X(J_X((J_F(body->grounded) ? J_X(JAVA_MAX(3, J_X(J_X(JAVA_ABS(dx)) + 1))) : 1)));
            double surface = J_X(J_X(GDHedgehogMotion_Profile_support(JAVA_RECEIVER(profile), J_X(J_F(body->x) + sensor), bottom, snap, J_X(JAVA_MAX(snap, dy)))));
            if (J_X(J_X(J_F(body->vy) >= 0) && J_X(Double_isFinite(surface)))) {
                J_S(J_SET(body->y, surface - foot));
                J_S(J_SET(body->vy, 0));
                J_S(J_SET(body->grounded, true));
            } else {
                J_S(J_SET(body->grounded, false));
                J_S(body->y = JAVA_NARROW(body->y, body->y + (dy)));
            }
        }
        J_S(GDObject_setX(anyType, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(body->x)))))));
        J_S(GDObject_setY(anyType, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(body->y)))))));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updatePosition)) java_virtual_method(c23_receiver, "updatePosition", "updatePosition()", (void*) &GDGameLayer_updatePosition))(c23_receiver); }));
        J_VAR(const char*, prefix, J_X(java_concat(J_X(java_concat("__behavior.", name)), ".")));
        J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, anyType, J_X(java_concat(prefix, "GroundSpeed")), J_X(JAVA_BOX(J_F(body->vx)))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, anyType, J_X(java_concat(prefix, "SpeedX")), J_X(JAVA_BOX(J_F(body->vx)))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, anyType, J_X(java_concat(prefix, "SpeedY")), J_X(JAVA_BOX(J_F(body->vy)))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, anyType, J_X(java_concat(prefix, "IsOnFloor")), J_X(JAVA_BOX(J_F(body->grounded)))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, anyType, J_X(java_concat(prefix, "IsJumping")), J_X(JAVA_BOX(((bool) ((J_X(J_X(!J_F(body->grounded)) && J_X(J_F(body->vy) < 0)))))))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, anyType, J_X(java_concat(prefix, "IsLeftKeyPressed")), J_X(JAVA_BOX(J_F(body->left)))); }));
        J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, anyType, J_X(java_concat(prefix, "IsRightKeyPressed")), J_X(JAVA_BOX(J_F(body->right)))); }));
        J_S(J_SET(body->previousJump, J_F(body->jump)));
        J_S(J_SET(body->left, false));
        J_S(J_SET(body->right, false));
        J_S(J_SET(body->jump, false));
}


JAVA_REFS_OF(GDHedgehogMotion_Body, nullptr, JAVA_FIELD_OFFSET(GDHedgehogMotion_Body, x), JAVA_FIELD_OFFSET(GDHedgehogMotion_Body, y), JAVA_FIELD_OFFSET(GDHedgehogMotion_Body, vx), JAVA_FIELD_OFFSET(GDHedgehogMotion_Body, vy), JAVA_FIELD_OFFSET(GDHedgehogMotion_Body, grounded), JAVA_FIELD_OFFSET(GDHedgehogMotion_Body, placed), JAVA_FIELD_OFFSET(GDHedgehogMotion_Body, left), JAVA_FIELD_OFFSET(GDHedgehogMotion_Body, right), JAVA_FIELD_OFFSET(GDHedgehogMotion_Body, jump), JAVA_FIELD_OFFSET(GDHedgehogMotion_Body, previousJump), -1);

    

static void GDHedgehogMotion_Body_staticInitBody(void) {
}

void GDHedgehogMotion_Body_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDHedgehogMotion$Body", GDHedgehogMotion_Body_staticInitBody);
}

void GDHedgehogMotion_Body_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDHedgehogMotion_Body", nullptr);
    java_register_class_name("GDHedgehogMotion_Body", "org.allbinary.game.canvas.GDHedgehogMotion$Body");
    registered = true;
}

static void GDHedgehogMotion_Body_initFields(GDHedgehogMotion_Body* this) {
        
        
        
        
        
        
        
        
        
        
}
    

    void GDHedgehogMotion_Body_init(GDHedgehogMotion_Body* this, GDGameLayer* layer) {
    GDHedgehogMotion_Body_register();
    GDHedgehogMotion_Body_staticInit();
        GDHedgehogMotion_Body_initFields(this);
            J_S(J_SET(this->x, ((double) J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })))));
            J_S(J_SET(this->y, ((double) J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })))));
    }

    GDHedgehogMotion_Body* GDHedgehogMotion_Body_new(GDGameLayer* layer) {
        GDHedgehogMotion_Body* this = JAVA_NEW(GDHedgehogMotion_Body);
        GDHedgehogMotion_Body_init(this, layer);
        return this;
    }


JAVA_REFS_OF(GDHedgehogMotion_Profile, nullptr, JAVA_FIELD_OFFSET(GDHedgehogMotion_Profile, edges), -1);

    
    
static double GDHedgehogMotion_Profile_support(GDHedgehogMotion_Profile* this, double x, double bottom, double above, double below);

static void GDHedgehogMotion_Profile_staticInitBody(void) {
}

void GDHedgehogMotion_Profile_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDHedgehogMotion$Profile", GDHedgehogMotion_Profile_staticInitBody);
}

void GDHedgehogMotion_Profile_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDHedgehogMotion_Profile", nullptr);
    java_register_class_name("GDHedgehogMotion_Profile", "org.allbinary.game.canvas.GDHedgehogMotion$Profile");
    java_register_method("GDHedgehogMotion_Profile", "support", (void*) GDHedgehogMotion_Profile_support);
    java_register_method("GDHedgehogMotion_Profile", "support(double|double|double|double|)", (void*) GDHedgehogMotion_Profile_support);
    java_register_method("GDHedgehogMotion_Profile", "support@5", (void*) GDHedgehogMotion_Profile_support);
    registered = true;
}

static void GDHedgehogMotion_Profile_initFields(GDHedgehogMotion_Profile* this) {
        J_S(J_SET(this->edges, J_X(ArrayList_new())));
}
    

    void GDHedgehogMotion_Profile_init(GDHedgehogMotion_Profile* this, const char* encoded) {
    GDHedgehogMotion_Profile_register();
    GDHedgehogMotion_Profile_staticInit();
        GDHedgehogMotion_Profile_initFields(this);
            int32_t index = 0;
            while (J_X(index < J_X(((int32_t) strlen(encoded))))) {
                J_VAR(int32_t*, edge, J_X(JAVA_ARRAY_NEW(int32_t, 4)));
                for (int32_t i = 0; J_X(i < J_X(java_array_length(edge))); i++) {
                    int32_t end = J_X(J_X(java_string_indexOf(encoded, u',', index)));
                    J_S(J_SET((*JAVA_AT(edge, i)), J_X(java_parse_int32(J_X(java_substring(encoded, index, end)), 10))));
                    index = end + 1;
                }
                J_S(ArrayList_add(J_F(this->edges), edge));
            }
    }

    GDHedgehogMotion_Profile* GDHedgehogMotion_Profile_new(const char* encoded) {
        GDHedgehogMotion_Profile* this = JAVA_NEW(GDHedgehogMotion_Profile);
        GDHedgehogMotion_Profile_init(this, encoded);
        return this;
    }
    

    static double GDHedgehogMotion_Profile_support(GDHedgehogMotion_Profile* this, double x, double bottom, double above, double below) {
            double nearest = J_X(J_X((Double_staticInit(), Double_POSITIVE_INFINITY)));
            for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->edges)))); i++) {
                J_VAR(int32_t*, edge, J_X(ArrayList_get(J_F(this->edges), i)));
                if (J_X(J_X(x < ((double) J_F((*JAVA_AT(edge, 0))))) || J_X(x >= ((double) J_F((*JAVA_AT(edge, 2))))))) {
                    continue;
                }
                double y = J_X(J_X(((double) J_F((*JAVA_AT(edge, 1)))) + J_X(J_X((J_X(x - ((double) J_F((*JAVA_AT(edge, 0)))))) * ((double) (J_X(J_F((*JAVA_AT(edge, 3))) - J_F((*JAVA_AT(edge, 1))))))) / ((double) (J_X(J_F((*JAVA_AT(edge, 2))) - J_F((*JAVA_AT(edge, 0)))))))));
                if (bottom - above <= y && y <= bottom + below) {
                    J_S(nearest = J_X(JAVA_MIN(nearest, y)));
                }
            }
            return nearest;
    }

