// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/TempGameLayerUtil.h"
#include "org/allbinary/game/layer/CollidableCompositeLayer.h"


static TempGameLayerUtil* TempGameLayerUtil_instance;




void TempGameLayerUtil_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    TempGameLayerUtil_instance = TempGameLayerUtil_new();
}

void TempGameLayerUtil_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("TempGameLayerUtil", nullptr);
    java_register_method("TempGameLayerUtil", "<new>", (void*) TempGameLayerUtil_new);
    java_register_method("TempGameLayerUtil", "clear", (void*) TempGameLayerUtil_clear);
    java_register_method("TempGameLayerUtil", "clear()", (void*) TempGameLayerUtil_clear);
    java_register_method("TempGameLayerUtil", "clear@1", (void*) TempGameLayerUtil_clear);
    java_register_method("TempGameLayerUtil", "clear2", (void*) TempGameLayerUtil_clear2);
    java_register_method("TempGameLayerUtil", "clear2()", (void*) TempGameLayerUtil_clear2);
    java_register_method("TempGameLayerUtil", "clear2@1", (void*) TempGameLayerUtil_clear2);
}

static void TempGameLayerUtil_initFields(TempGameLayerUtil* this) {
    this->gameLayerArray = ((CollidableCompositeLayer**) java_array_new(sizeof(CollidableCompositeLayer*), 5));
}

void TempGameLayerUtil_init(TempGameLayerUtil* this) {
    TempGameLayerUtil_register();
    TempGameLayerUtil_staticInit();
    TempGameLayerUtil_initFields(this);
}

TempGameLayerUtil* TempGameLayerUtil_new(void) {
    TempGameLayerUtil* this = java_object_alloc(sizeof(TempGameLayerUtil), "TempGameLayerUtil");
    TempGameLayerUtil_init(this);
    return this;
}


TempGameLayerUtil* TempGameLayerUtil_getInstance(void) {
    TempGameLayerUtil_staticInit();
        return (TempGameLayerUtil_staticInit(), TempGameLayerUtil_instance);
}


void TempGameLayerUtil_clear(TempGameLayerUtil* this) {
        for (int32_t index = 0; index < 5; index++) {
            this->gameLayerArray[index] = nullptr;
        }
}


void TempGameLayerUtil_clear2(TempGameLayerUtil* this) {
        ((typeof(&TempGameLayerUtil_clear)) java_virtual_method(this, "clear", "clear()", (void*) &TempGameLayerUtil_clear))(this);
}

