// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDNoise2D.h"


static double GDNoise2D_SKEW;
static double GDNoise2D_UNSKEW;
static int32_t* GDNoise2D_X;
static int32_t* GDNoise2D_Y;
JAVA_REFS_OF(GDNoise2D, nullptr, JAVA_FIELD_OFFSET(GDNoise2D, permutation), JAVA_FIELD_OFFSET(GDNoise2D, seed), -1);





static double GDNoise2D_contribution(GDNoise2D* this, int32_t i, int32_t j, double x, double y);


static void GDNoise2D_staticInitBody(void) {
    J_S(J_SET(GDNoise2D_SKEW, J_X((J_X(J_X(sqrt(3)) - 1.0)) / 2.0)));
    J_S(J_SET(GDNoise2D_UNSKEW, J_X((J_X(3.0 - J_X(sqrt(3)))) / 6.0)));
    J_S(J_SET(GDNoise2D_X, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 12, (int32_t[]){ 1, -1, 1, -1, 1, -1, 1, -1, 0, 0, 0, 0 })))));
    J_S(J_SET(GDNoise2D_Y, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 12, (int32_t[]){ 1, 1, -1, -1, 0, 0, 0, 0, 1, -1, 1, -1 })))));
}

void GDNoise2D_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDNoise2D", GDNoise2D_staticInitBody);
}

void GDNoise2D_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDNoise2D", nullptr);
    java_register_class_name("GDNoise2D", "org.allbinary.game.canvas.GDNoise2D");
    java_register_method("GDNoise2D", "<new>", (void*) GDNoise2D_new);
    java_register_method("GDNoise2D", "seed", (void*) GDNoise2D_seed);
    java_register_method("GDNoise2D", "seed()", (void*) GDNoise2D_seed);
    java_register_method("GDNoise2D", "seed@1", (void*) GDNoise2D_seed);
    java_register_method("GDNoise2D", "setSeed", (void*) GDNoise2D_setSeed);
    java_register_method("GDNoise2D", "setSeed(int|)", (void*) GDNoise2D_setSeed);
    java_register_method("GDNoise2D", "setSeed@2", (void*) GDNoise2D_setSeed);
    java_register_method("GDNoise2D", "contribution", (void*) GDNoise2D_contribution);
    java_register_method("GDNoise2D", "contribution(int|int|double|double|)", (void*) GDNoise2D_contribution);
    java_register_method("GDNoise2D", "contribution@5", (void*) GDNoise2D_contribution);
    java_register_method("GDNoise2D", "value", (void*) GDNoise2D_value);
    java_register_method("GDNoise2D", "value(double|double|)", (void*) GDNoise2D_value);
    java_register_method("GDNoise2D", "value@3", (void*) GDNoise2D_value);
    registered = true;
}

static void GDNoise2D_initFields(GDNoise2D* this) {
    J_S(J_SET(this->permutation, J_X(JAVA_ARRAY_NEW(int32_t, 256))));
    
}


void GDNoise2D_init(GDNoise2D* this) {
    GDNoise2D_register();
    GDNoise2D_staticInit();
    GDNoise2D_initFields(this);
        J_S(((typeof(&GDNoise2D_setSeed)) java_virtual_method(this, "setSeed", "setSeed(int|)", (void*) &GDNoise2D_setSeed))(this, 0));
}

GDNoise2D* GDNoise2D_new(void) {
    GDNoise2D* this = JAVA_NEW(GDNoise2D);
    GDNoise2D_init(this);
    return this;
}


int32_t GDNoise2D_seed(GDNoise2D* this) {
        return J_X(J_F(this->seed));
}


void GDNoise2D_setSeed(GDNoise2D* this, int32_t seed) {
        J_S(J_SET(this->seed, seed));
        J_VAR(Random*, random, J_X(Random_new(seed)));
        for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->permutation)))); i++) {
            int32_t j = J_X(J_X(Random_nextInt(random, i + 1)));
            J_S(J_SET((*JAVA_AT(J_F(this->permutation), i)), J_L((*JAVA_AT(J_F(this->permutation), j)))));
            J_S(J_SET((*JAVA_AT(J_F(this->permutation), j)), i));
        }
}


static double GDNoise2D_contribution(GDNoise2D* this, int32_t i, int32_t j, double x, double y) {
        double weight = 0.5 - x * x - y * y;
        if (weight <= 0.0) {
            return 0.0;
        }
        int32_t gradient = J_X(J_X(java_int32_remainder(J_L((*JAVA_AT(J_F(this->permutation), J_X((J_X(i + J_L((*JAVA_AT(J_F(this->permutation), j & 255))))) & 255)))), J_X(java_array_length(J_LS(GDNoise2D_staticInit(), GDNoise2D_X))))));
        double square = weight * weight;
        return J_X(J_X(square * square * (J_X(J_X(x * J_L((*JAVA_AT(J_LS(GDNoise2D_staticInit(), GDNoise2D_X), gradient)))) + J_X(y * J_L((*JAVA_AT(J_LS(GDNoise2D_staticInit(), GDNoise2D_Y), gradient))))))));
}


double GDNoise2D_value(GDNoise2D* this, double x, double y) {
        double skew = J_X(J_X((x + y) * J_LS(GDNoise2D_staticInit(), GDNoise2D_SKEW)));
        int32_t i = J_X(J_X(java_double_to_int32(J_X(floor(x + skew)))));
        int32_t j = J_X(J_X(java_double_to_int32(J_X(floor(y + skew)))));
        double unskew = J_X(J_X(((double) (i + j)) * J_LS(GDNoise2D_staticInit(), GDNoise2D_UNSKEW)));
        double a = x - ((double) i) + unskew;
        double b = y - ((double) j) + unskew;
        int32_t stepX = (a > b ? 1 : 0);
        int32_t stepY = 1 - stepX;
        double far = J_X(J_X(J_X(2.0 * J_LS(GDNoise2D_staticInit(), GDNoise2D_UNSKEW)) - 1.0));
        double total = J_X(J_X(({ auto jo1 = J_X(J_X(({ auto jo2 = J_X(J_X(GDNoise2D_contribution(this, i, j, a, b))); jo2 + J_X(GDNoise2D_contribution(this, i + stepX, j + stepY, J_X(a - ((double) stepX) + J_LS(GDNoise2D_staticInit(), GDNoise2D_UNSKEW)), J_X(b - ((double) stepY) + J_LS(GDNoise2D_staticInit(), GDNoise2D_UNSKEW)))); }))); jo1 + J_X(GDNoise2D_contribution(this, i + 1, j + 1, a + far, b + far)); })));
        return J_X(J_X(JAVA_MAX(-1.0, J_X(JAVA_MIN(1.0, 70.0 * total)))));
}

