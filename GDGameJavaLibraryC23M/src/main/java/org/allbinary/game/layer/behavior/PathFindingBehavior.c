// Generated Code Do Not Modify
#include "org/allbinary/game/layer/behavior/PathFindingBehavior.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/PathFindingLayerInterface.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/layer/behavior/GDBehavior.h")
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#endif


static PathFindingBehavior* PathFindingBehavior_instance;
JAVA_REFS_OF(PathFindingBehavior, &GDBehavior_refs, -1);






static void PathFindingBehavior_staticInitBody(void) {
    GDBehavior_staticInit();
    J_S(J_SET(PathFindingBehavior_instance, J_X(PathFindingBehavior_new())));
}

void PathFindingBehavior_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.behavior.PathFindingBehavior", PathFindingBehavior_staticInitBody);
}

void PathFindingBehavior_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("PathFindingBehavior", "GDBehavior");
    java_register_class_name("PathFindingBehavior", "org.allbinary.game.layer.behavior.PathFindingBehavior");
    java_register_method("PathFindingBehavior", "<new>", (void*) PathFindingBehavior_new);
    java_register_method("PathFindingBehavior", "process", (void*) PathFindingBehavior_process);
    java_register_method("PathFindingBehavior", "process(BasicArrayList|int|Graphics|)", (void*) PathFindingBehavior_process);
    java_register_method("PathFindingBehavior", "process@4", (void*) PathFindingBehavior_process);
    java_register_method("PathFindingBehavior", "setTarget", (void*) PathFindingBehavior_setTarget);
    java_register_method("PathFindingBehavior", "setTarget(GDGameLayer|GDGameLayer|int|int|)", (void*) PathFindingBehavior_setTarget);
    java_register_method("PathFindingBehavior", "setTarget@5", (void*) PathFindingBehavior_setTarget);
    registered = true;
}


PathFindingBehavior* PathFindingBehavior_getInstance(void) {
    PathFindingBehavior_staticInit();
        return J_X(J_LS(PathFindingBehavior_staticInit(), PathFindingBehavior_instance));
}


void PathFindingBehavior_init(PathFindingBehavior* this) {
    PathFindingBehavior_register();
    PathFindingBehavior_staticInit();
    GDBehavior_init(&this->base);
}

PathFindingBehavior* PathFindingBehavior_new(void) {
    PathFindingBehavior* this = JAVA_NEW(PathFindingBehavior);
    PathFindingBehavior_init(this);
    return this;
}


bool PathFindingBehavior_process(PathFindingBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) {
        J_VAR(GDGameLayer*, gameLayer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (gameLayerList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
        J_VAR(GDObject*, gdObject, J_F(gameLayer->gdObject));
        if (gdObject == nullptr) {
            return false;
        }
        return false;
}


// throws Exception
void PathFindingBehavior_setTarget(PathFindingBehavior* this, GDGameLayer* sourceGameLayer, GDGameLayer* targetGameLayer, int32_t x, int32_t y) {
        J_S(({ void* c23_receiver = (void*) (targetGameLayer); ((typeof(&CollidableDestroyableDamageableLayer_setAllBinaryGameLayerManager)) java_virtual_method(c23_receiver, "setAllBinaryGameLayerManager", "setAllBinaryGameLayerManager(AllBinaryGameLayerManager|)", (void*) &CollidableDestroyableDamageableLayer_setAllBinaryGameLayerManager))(c23_receiver, J_F(sourceGameLayer->base.base.allBinaryGameLayerManagerP)); }));
        J_VAR(PathFindingLayerInterface*, pathFindingLayerInterface, (((PathFindingLayerInterface*) sourceGameLayer)));
        J_S(PathFindingLayerInterface_setTarget(pathFindingLayerInterface, ((PathFindingLayerInterface*) targetGameLayer)));
}

