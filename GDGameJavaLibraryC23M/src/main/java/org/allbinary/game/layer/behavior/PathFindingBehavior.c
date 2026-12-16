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





void PathFindingBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    PathFindingBehavior_instance = PathFindingBehavior_new();
}

void PathFindingBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("PathFindingBehavior", "GDBehavior");
    java_register_method("PathFindingBehavior", "<new>", (void*) PathFindingBehavior_new);
    java_register_method("PathFindingBehavior", "process", (void*) PathFindingBehavior_process);
    java_register_method("PathFindingBehavior", "process(BasicArrayList|int|Graphics|)", (void*) PathFindingBehavior_process);
    java_register_method("PathFindingBehavior", "process@4", (void*) PathFindingBehavior_process);
    java_register_method("PathFindingBehavior", "setTarget", (void*) PathFindingBehavior_setTarget);
    java_register_method("PathFindingBehavior", "setTarget(GDGameLayer|GDGameLayer|int|int|)", (void*) PathFindingBehavior_setTarget);
    java_register_method("PathFindingBehavior", "setTarget@5", (void*) PathFindingBehavior_setTarget);
}


PathFindingBehavior* PathFindingBehavior_getInstance(void) {
    PathFindingBehavior_staticInit();
        return (PathFindingBehavior_staticInit(), PathFindingBehavior_instance);
}


void PathFindingBehavior_init(PathFindingBehavior* this) {
    PathFindingBehavior_register();
    PathFindingBehavior_staticInit();
    GDBehavior_init(&this->base);
}

PathFindingBehavior* PathFindingBehavior_new(void) {
    PathFindingBehavior* this = java_object_alloc(sizeof(PathFindingBehavior), "PathFindingBehavior");
    PathFindingBehavior_init(this);
    return this;
}


bool PathFindingBehavior_process(PathFindingBehavior* this, BasicArrayList* gameLayerList, int32_t index, Graphics* graphics) {
        GDGameLayer* gameLayer = ((GDGameLayer*) ({ void* c23_receiver = (void*) (gameLayerList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
        GDObject* gdObject = gameLayer->gdObject;
        if (gdObject == nullptr) {
            return false;
        }
        return false;
}


// throws Exception
void PathFindingBehavior_setTarget(PathFindingBehavior* this, GDGameLayer* sourceGameLayer, GDGameLayer* targetGameLayer, int32_t x, int32_t y) {
        ({ void* c23_receiver = (void*) (targetGameLayer); ((typeof(&CollidableDestroyableDamageableLayer_setAllBinaryGameLayerManager)) java_virtual_method(c23_receiver, "setAllBinaryGameLayerManager", "setAllBinaryGameLayerManager(AllBinaryGameLayerManager|)", (void*) &CollidableDestroyableDamageableLayer_setAllBinaryGameLayerManager))(c23_receiver, sourceGameLayer->base.base.allBinaryGameLayerManagerP); });
        PathFindingLayerInterface* pathFindingLayerInterface = (((PathFindingLayerInterface*) sourceGameLayer));
        PathFindingLayerInterface_setTarget(pathFindingLayerInterface, ((PathFindingLayerInterface*) targetGameLayer));
}

