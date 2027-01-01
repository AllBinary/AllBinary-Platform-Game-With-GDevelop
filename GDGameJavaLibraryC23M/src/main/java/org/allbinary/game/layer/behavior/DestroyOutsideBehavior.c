// Generated Code Do Not Modify
#include "org/allbinary/game/layer/behavior/DestroyOutsideBehavior.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif


JAVA_REFS_OF(DestroyOutsideBehavior, &GDBehavior_refs, JAVA_FIELD_OFFSET(DestroyOutsideBehavior, gdUtil), -1);







static void DestroyOutsideBehavior_staticInitBody(void) {
    GDBehavior_staticInit();
}

void DestroyOutsideBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.behavior.DestroyOutsideBehavior", DestroyOutsideBehavior_staticInitBody);
}

void DestroyOutsideBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("DestroyOutsideBehavior", "GDBehavior");
    java_register_class_name("DestroyOutsideBehavior", "org.allbinary.game.layer.behavior.DestroyOutsideBehavior");
    java_register_method("DestroyOutsideBehavior", "<new>", (void*) DestroyOutsideBehavior_new);
    java_register_method("DestroyOutsideBehavior", "process", (void*) DestroyOutsideBehavior_process4);
    java_register_method("DestroyOutsideBehavior", "process(BasicArrayList|int|Graphics|)", (void*) DestroyOutsideBehavior_process4);
    java_register_method("DestroyOutsideBehavior", "process@4", (void*) DestroyOutsideBehavior_process4);
    java_register_method("DestroyOutsideBehavior", "process(BasicArrayList|int|Graphics|double|)", (void*) DestroyOutsideBehavior_process5);
    java_register_method("DestroyOutsideBehavior", "process@5", (void*) DestroyOutsideBehavior_process5);
    java_register_method("DestroyOutsideBehavior", "process(BasicArrayList|int|Graphics|double|int|int|)", (void*) DestroyOutsideBehavior_process7);
    java_register_method("DestroyOutsideBehavior", "process@7", (void*) DestroyOutsideBehavior_process7);
    java_register_method("DestroyOutsideBehavior", "SceneWindowWidth", (void*) DestroyOutsideBehavior_SceneWindowWidth);
    java_register_method("DestroyOutsideBehavior", "SceneWindowWidth()", (void*) DestroyOutsideBehavior_SceneWindowWidth);
    java_register_method("DestroyOutsideBehavior", "SceneWindowWidth@1", (void*) DestroyOutsideBehavior_SceneWindowWidth);
    java_register_method("DestroyOutsideBehavior", "SceneWindowHeight", (void*) DestroyOutsideBehavior_SceneWindowHeight);
    java_register_method("DestroyOutsideBehavior", "SceneWindowHeight()", (void*) DestroyOutsideBehavior_SceneWindowHeight);
    java_register_method("DestroyOutsideBehavior", "SceneWindowHeight@1", (void*) DestroyOutsideBehavior_SceneWindowHeight);
    registered = true;
}

static void DestroyOutsideBehavior_initFields(DestroyOutsideBehavior* this) {
    J_S(J_SET(this->gdUtil, J_X(GDUtil_getInstance())));
}

void DestroyOutsideBehavior_init(DestroyOutsideBehavior* this) {
    DestroyOutsideBehavior_register();
    DestroyOutsideBehavior_staticInit();
    GDBehavior_init(&this->base);
    DestroyOutsideBehavior_initFields(this);
}

DestroyOutsideBehavior* DestroyOutsideBehavior_new(void) {
    DestroyOutsideBehavior* this = JAVA_NEW(DestroyOutsideBehavior);
    DestroyOutsideBehavior_init(this);
    return this;
}


bool DestroyOutsideBehavior_process4(DestroyOutsideBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) {
        return J_X(J_X(((typeof(&DestroyOutsideBehavior_process5)) java_virtual_method(this, "process@5", "process(BasicArrayList|int|Graphics|double|)", (void*) &DestroyOutsideBehavior_process5))(this, gameLayerList, index, graphics, 0)));
}


// Java overloaded method: C needs a different name
bool DestroyOutsideBehavior_process5(DestroyOutsideBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics, double border) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&DestroyOutsideBehavior_SceneWindowWidth)) java_virtual_method(this, "SceneWindowWidth", "SceneWindowWidth()", (void*) &DestroyOutsideBehavior_SceneWindowWidth))(this))); ((typeof(&DestroyOutsideBehavior_process7)) java_virtual_method(this, "process@7", "process(BasicArrayList|int|Graphics|double|int|int|)", (void*) &DestroyOutsideBehavior_process7))(this, gameLayerList, index, graphics, border, jo1, J_X(((typeof(&DestroyOutsideBehavior_SceneWindowHeight)) java_virtual_method(this, "SceneWindowHeight", "SceneWindowHeight()", (void*) &DestroyOutsideBehavior_SceneWindowHeight))(this))); })));
}


// Java overloaded method: C needs a different name
bool DestroyOutsideBehavior_process7(DestroyOutsideBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics, double border, int32_t sceneWidth, int32_t sceneHeight) {
        J_VAR(GDGameLayer*, gameLayer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (gameLayerList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
        J_VAR(GDObject*, gdObject, J_F(gameLayer->gdObject));
        if (gdObject == nullptr) {
            return false;
        }
        if (J_X(((double) J_F(gdObject->xP)) > J_X(((double) (J_X(sceneWidth + J_X(({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_Width)) java_virtual_method(c23_receiver, "Width", "Width(Graphics|)", (void*) &GDObject_Width))(c23_receiver, graphics); }))))) + border))) {
            return true;
        }
        if (J_X(((double) J_F(gdObject->yP)) > J_X(((double) (J_X(sceneHeight + J_X(({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_Height)) java_virtual_method(c23_receiver, "Height", "Height(Graphics|)", (void*) &GDObject_Height))(c23_receiver, graphics); }))))) + border))) {
            return true;
        }
        if (J_X(((double) (J_X(J_F(gdObject->yP) + J_X(({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_Height)) java_virtual_method(c23_receiver, "Height", "Height(Graphics|)", (void*) &GDObject_Height))(c23_receiver, graphics); }))))) < -border)) {
            return true;
        }
        if (J_X(((double) (J_X(J_F(gdObject->xP) + J_X(({ void* c23_receiver = (void*) (gdObject); ((typeof(&GDObject_Width)) java_virtual_method(c23_receiver, "Width", "Width(Graphics|)", (void*) &GDObject_Width))(c23_receiver, graphics); }))))) < -border)) {
            return true;
        }
        return false;
}


int32_t DestroyOutsideBehavior_SceneWindowWidth(DestroyOutsideBehavior* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gdUtil)); ((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(c23_receiver, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(c23_receiver); })));
}


int32_t DestroyOutsideBehavior_SceneWindowHeight(DestroyOutsideBehavior* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gdUtil)); ((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(c23_receiver, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(c23_receiver); })));
}

