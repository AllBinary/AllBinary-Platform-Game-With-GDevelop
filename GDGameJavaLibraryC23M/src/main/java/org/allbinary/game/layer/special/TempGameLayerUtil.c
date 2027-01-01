// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/TempGameLayerUtil.h"
#include "org/allbinary/game/layer/CollidableCompositeLayer.h"


static TempGameLayerUtil* TempGameLayerUtil_instance;
JAVA_REFS_OF(TempGameLayerUtil, nullptr, JAVA_FIELD_OFFSET(TempGameLayerUtil, gameLayerArray), -1);





static void TempGameLayerUtil_staticInitBody(void) {
    J_S(J_SET(TempGameLayerUtil_instance, J_X(TempGameLayerUtil_new())));
}

void TempGameLayerUtil_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.special.TempGameLayerUtil", TempGameLayerUtil_staticInitBody);
}

void TempGameLayerUtil_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("TempGameLayerUtil", nullptr);
    java_register_class_name("TempGameLayerUtil", "org.allbinary.game.layer.special.TempGameLayerUtil");
    java_register_method("TempGameLayerUtil", "<new>", (void*) TempGameLayerUtil_new);
    java_register_method("TempGameLayerUtil", "clear", (void*) TempGameLayerUtil_clear);
    java_register_method("TempGameLayerUtil", "clear()", (void*) TempGameLayerUtil_clear);
    java_register_method("TempGameLayerUtil", "clear@1", (void*) TempGameLayerUtil_clear);
    java_register_method("TempGameLayerUtil", "clear2", (void*) TempGameLayerUtil_clear2);
    java_register_method("TempGameLayerUtil", "clear2()", (void*) TempGameLayerUtil_clear2);
    java_register_method("TempGameLayerUtil", "clear2@1", (void*) TempGameLayerUtil_clear2);
    registered = true;
}

static void TempGameLayerUtil_initFields(TempGameLayerUtil* this) {
    J_S(J_SET(this->gameLayerArray, J_X(JAVA_ARRAY_NEW(CollidableCompositeLayer*, 5))));
}

void TempGameLayerUtil_init(TempGameLayerUtil* this) {
    TempGameLayerUtil_register();
    TempGameLayerUtil_staticInit();
    TempGameLayerUtil_initFields(this);
}

TempGameLayerUtil* TempGameLayerUtil_new(void) {
    TempGameLayerUtil* this = JAVA_NEW(TempGameLayerUtil);
    TempGameLayerUtil_init(this);
    return this;
}


TempGameLayerUtil* TempGameLayerUtil_getInstance(void) {
    TempGameLayerUtil_staticInit();
        return J_X(J_LS(TempGameLayerUtil_staticInit(), TempGameLayerUtil_instance));
}


void TempGameLayerUtil_clear(TempGameLayerUtil* this) {
        for (int32_t index = 0; index < 5; index++) {
            J_S(J_SET((*JAVA_AT(J_F(this->gameLayerArray), index)), nullptr));
        }
}


void TempGameLayerUtil_clear2(TempGameLayerUtil* this) {
        J_S(((typeof(&TempGameLayerUtil_clear)) java_virtual_method(this, "clear", "clear()", (void*) &TempGameLayerUtil_clear))(this));
}

