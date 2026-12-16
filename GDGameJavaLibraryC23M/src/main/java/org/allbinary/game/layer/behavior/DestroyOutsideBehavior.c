// Generated Code Do Not Modify
#include "org/allbinary/game/layer/behavior/DestroyOutsideBehavior.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif






void DestroyOutsideBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void DestroyOutsideBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("DestroyOutsideBehavior", "GDBehavior");
    java_register_method("DestroyOutsideBehavior", "<new>", (void*) DestroyOutsideBehavior_new);
    java_register_method("DestroyOutsideBehavior", "process", (void*) DestroyOutsideBehavior_process);
    java_register_method("DestroyOutsideBehavior", "process(BasicArrayList|int|Graphics|)", (void*) DestroyOutsideBehavior_process);
    java_register_method("DestroyOutsideBehavior", "process@4", (void*) DestroyOutsideBehavior_process);
    java_register_method("DestroyOutsideBehavior", "SceneWindowWidth", (void*) DestroyOutsideBehavior_SceneWindowWidth);
    java_register_method("DestroyOutsideBehavior", "SceneWindowWidth()", (void*) DestroyOutsideBehavior_SceneWindowWidth);
    java_register_method("DestroyOutsideBehavior", "SceneWindowWidth@1", (void*) DestroyOutsideBehavior_SceneWindowWidth);
    java_register_method("DestroyOutsideBehavior", "SceneWindowHeight", (void*) DestroyOutsideBehavior_SceneWindowHeight);
    java_register_method("DestroyOutsideBehavior", "SceneWindowHeight()", (void*) DestroyOutsideBehavior_SceneWindowHeight);
    java_register_method("DestroyOutsideBehavior", "SceneWindowHeight@1", (void*) DestroyOutsideBehavior_SceneWindowHeight);
}

static void DestroyOutsideBehavior_initFields(DestroyOutsideBehavior* this) {
    this->gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_getInstance();
}

void DestroyOutsideBehavior_init(DestroyOutsideBehavior* this) {
    DestroyOutsideBehavior_register();
    DestroyOutsideBehavior_staticInit();
    GDBehavior_init(&this->base);
    DestroyOutsideBehavior_initFields(this);
}

DestroyOutsideBehavior* DestroyOutsideBehavior_new(void) {
    DestroyOutsideBehavior* this = java_object_alloc(sizeof(DestroyOutsideBehavior), "DestroyOutsideBehavior");
    DestroyOutsideBehavior_init(this);
    return this;
}


bool DestroyOutsideBehavior_process(DestroyOutsideBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) {
        GDGameLayer* gameLayer = ((GDGameLayer*) ({ void* c23_receiver = (void*) (gameLayerList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
        GDObject* gdObject = gameLayer->gdObject;
        if (gdObject == nullptr) {
            return false;
        }
        if (gdObject->xP > ((typeof(&DestroyOutsideBehavior_SceneWindowWidth)) java_virtual_method(this, "SceneWindowWidth", "SceneWindowWidth()", (void*) &DestroyOutsideBehavior_SceneWindowWidth))(this) + ({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_Width)) java_virtual_method(c23_receiver, "Width", "Width(Graphics|)", (void*) &GDObject_Width))(c23_receiver, graphics); })) {
            return true;
        }
        if (gdObject->yP > ((typeof(&DestroyOutsideBehavior_SceneWindowHeight)) java_virtual_method(this, "SceneWindowHeight", "SceneWindowHeight()", (void*) &DestroyOutsideBehavior_SceneWindowHeight))(this) + ({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_Width)) java_virtual_method(c23_receiver, "Width", "Width(Graphics|)", (void*) &GDObject_Width))(c23_receiver, graphics); })) {
            return true;
        }
        if (gdObject->yP < -({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_Width)) java_virtual_method(c23_receiver, "Width", "Width(Graphics|)", (void*) &GDObject_Width))(c23_receiver, graphics); })) {
            return true;
        }
        if (gdObject->xP < -({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_Height)) java_virtual_method(c23_receiver, "Height", "Height(Graphics|)", (void*) &GDObject_Height))(c23_receiver, graphics); })) {
            return true;
        }
        return false;
}


int32_t DestroyOutsideBehavior_SceneWindowWidth(DestroyOutsideBehavior* this) {
        return ({ void* c23_receiver = (void*) (this->gameTickDisplayInfoSingleton); ((typeof(&GameTickDisplayInfoSingleton_getLastWidth)) java_virtual_method(c23_receiver, "getLastWidth", "getLastWidth()", (void*) &GameTickDisplayInfoSingleton_getLastWidth))(c23_receiver); });
}


int32_t DestroyOutsideBehavior_SceneWindowHeight(DestroyOutsideBehavior* this) {
        return ({ void* c23_receiver = (void*) (this->gameTickDisplayInfoSingleton); ((typeof(&GameTickDisplayInfoSingleton_getLastHeight)) java_virtual_method(c23_receiver, "getLastHeight", "getLastHeight()", (void*) &GameTickDisplayInfoSingleton_getLastHeight))(c23_receiver); });
}

