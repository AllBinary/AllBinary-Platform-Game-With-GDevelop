// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/GDWithAllBinaryCollidableBehavior.h"
#include "org/allbinary/game/collision/CollidableInterfaceCompositeInterface.h"
#include "org/allbinary/game/identification/Group.h"
#include "org/allbinary/game/layer/CollidableCompositeLayer.h"
#include "org/allbinary/game/layout/GDNode.h"
#include "org/allbinary/logic/communication/log/ForcedLogUtil.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/logic/string/StringUtil.h"
#if __has_include("org/allbinary/game/layer/special/GDConditionWithGroupActions.h")
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#endif
#if __has_include("org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h")
#include "org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/special/TempGameLayerUtil.h")
#include "org/allbinary/game/layer/special/TempGameLayerUtil.h"
#endif









void GDWithAllBinaryCollidableBehavior_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDWithAllBinaryCollidableBehavior_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDWithAllBinaryCollidableBehavior", "CollidableBaseBehavior");
    java_register_method("GDWithAllBinaryCollidableBehavior", "isCollision", (void*) GDWithAllBinaryCollidableBehavior_isCollision);
    java_register_method("GDWithAllBinaryCollidableBehavior", "isCollision(CollidableCompositeLayer|CollidableCompositeLayer|)", (void*) GDWithAllBinaryCollidableBehavior_isCollision);
    java_register_method("GDWithAllBinaryCollidableBehavior", "isCollision@3", (void*) GDWithAllBinaryCollidableBehavior_isCollision);
    java_register_method("GDWithAllBinaryCollidableBehavior", "collide", (void*) GDWithAllBinaryCollidableBehavior_collide);
    java_register_method("GDWithAllBinaryCollidableBehavior", "collide(CollidableCompositeLayer|CollidableCompositeLayer|)", (void*) GDWithAllBinaryCollidableBehavior_collide);
    java_register_method("GDWithAllBinaryCollidableBehavior", "collide@3", (void*) GDWithAllBinaryCollidableBehavior_collide);
    java_register_method("GDWithAllBinaryCollidableBehavior", "isCollisionInterface", (void*) GDWithAllBinaryCollidableBehavior_isCollisionInterface);
    java_register_method("GDWithAllBinaryCollidableBehavior", "isCollisionInterface(CollidableCompositeLayer|CollidableInterfaceCompositeInterface|)", (void*) GDWithAllBinaryCollidableBehavior_isCollisionInterface);
    java_register_method("GDWithAllBinaryCollidableBehavior", "isCollisionInterface@3", (void*) GDWithAllBinaryCollidableBehavior_isCollisionInterface);
    java_register_method("GDWithAllBinaryCollidableBehavior", "collideInterface", (void*) GDWithAllBinaryCollidableBehavior_collideInterface);
    java_register_method("GDWithAllBinaryCollidableBehavior", "collideInterface(CollidableCompositeLayer|CollidableInterfaceCompositeInterface|)", (void*) GDWithAllBinaryCollidableBehavior_collideInterface);
    java_register_method("GDWithAllBinaryCollidableBehavior", "collideInterface@3", (void*) GDWithAllBinaryCollidableBehavior_collideInterface);
    java_register_method("GDWithAllBinaryCollidableBehavior", "toString", (void*) GDWithAllBinaryCollidableBehavior_toString);
    java_register_method("GDWithAllBinaryCollidableBehavior", "toString(CollidableCompositeLayer|CollidableCompositeLayer|StringMaker|)", (void*) GDWithAllBinaryCollidableBehavior_toString);
    java_register_method("GDWithAllBinaryCollidableBehavior", "toString@4", (void*) GDWithAllBinaryCollidableBehavior_toString);
}

static void GDWithAllBinaryCollidableBehavior_initFields(GDWithAllBinaryCollidableBehavior* this) {
    
    this->IS_COLLISION = "isCollision";
}


void GDWithAllBinaryCollidableBehavior_init(GDWithAllBinaryCollidableBehavior* this, GDConditionWithGroupActions* collidableBehavior, bool collidable) {
    GDWithAllBinaryCollidableBehavior_register();
    GDWithAllBinaryCollidableBehavior_staticInit();
        CollidableBaseBehavior_init(&this->base, collidable);
        GDWithAllBinaryCollidableBehavior_initFields(this);
        this->conditionWIthGroupActions = collidableBehavior;
}

GDWithAllBinaryCollidableBehavior* GDWithAllBinaryCollidableBehavior_new(GDConditionWithGroupActions* collidableBehavior, bool collidable) {
    GDWithAllBinaryCollidableBehavior* this = java_object_alloc(sizeof(GDWithAllBinaryCollidableBehavior), "GDWithAllBinaryCollidableBehavior");
    GDWithAllBinaryCollidableBehavior_init(this, collidableBehavior, collidable);
    return this;
}


bool GDWithAllBinaryCollidableBehavior_isCollision(GDWithAllBinaryCollidableBehavior* this, CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer) {
        GDWithAllBinaryCollidableBehavior* gdWithAllBinaryCollidableBehavior = (((GDWithAllBinaryCollidableBehavior*) ({ void* c23_receiver = (void*) (collisionLayer); ((typeof(&CollidableCompositeLayer_getCollidableInferface)) java_virtual_method(c23_receiver, "getCollidableInferface", "getCollidableInferface()", (void*) &CollidableCompositeLayer_getCollidableInferface))(c23_receiver); })));
        if (({ void* c23_receiver = (void*) (gdWithAllBinaryCollidableBehavior->conditionWIthGroupActions->groupWithActionsList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) > 0) {
            if (({ void* c23_receiver = (void*) (ownerLayer); ((typeof(&AllBinaryLayer_getGroupInterface)) java_virtual_method(c23_receiver, "getGroupInterface", "getGroupInterface()", (void*) &AllBinaryLayer_getGroupInterface))(c23_receiver); })[0] != ({ void* c23_receiver = (void*) (collisionLayer); ((typeof(&AllBinaryLayer_getGroupInterface)) java_virtual_method(c23_receiver, "getGroupInterface", "getGroupInterface()", (void*) &AllBinaryLayer_getGroupInterface))(c23_receiver); })[0]) {
                if (ownerLayer != collisionLayer) {
                    return CollidableBaseBehavior_isCollision((&this->base), ownerLayer, collisionLayer);
                }
            }
        } else {
        }
        return false;
}


// throws Exception
void GDWithAllBinaryCollidableBehavior_collide(GDWithAllBinaryCollidableBehavior* this, CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer) {
        if (({ void* c23_receiver = (void*) ((((CollidableDestroyableDamageableLayer*) collisionLayer))); ((typeof(&CollidableDestroyableDamageableLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &CollidableDestroyableDamageableLayer_isDestroyed))(c23_receiver); })) {
            return;
        }
        if (({ void* c23_receiver = (void*) ((((CollidableDestroyableDamageableLayer*) ownerLayer))); ((typeof(&CollidableDestroyableDamageableLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &CollidableDestroyableDamageableLayer_isDestroyed))(c23_receiver); })) {
            return;
        }
        if (({ void* c23_receiver = (void*) (this->conditionWIthGroupActions->groupWithActionsList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) > 0) {
            Group** groupInterfaceArray = ({ void* c23_receiver = (void*) (collisionLayer); ((typeof(&AllBinaryLayer_getGroupInterface)) java_virtual_method(c23_receiver, "getGroupInterface", "getGroupInterface()", (void*) &AllBinaryLayer_getGroupInterface))(c23_receiver); });
            int32_t size = java_array_length(groupInterfaceArray);
            int32_t indexOfGroup = 0;
            GDNode* node = nullptr;
            for (int32_t index = 0; index < size; index++) {
                indexOfGroup = ({ void* c23_receiver = (void*) (this->conditionWIthGroupActions->groupWithActionsList); ((typeof(&BasicArrayList_indexOf)) java_virtual_method(c23_receiver, "indexOf", "indexOf(Any|)", (void*) &BasicArrayList_indexOf))(c23_receiver, groupInterfaceArray[index]); });
                if (indexOfGroup >= 0) {
                    node = (((GDNode*) ({ void* c23_receiver = (void*) (this->conditionWIthGroupActions->actionForGroupsList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, indexOfGroup); })));
                    TempGameLayerUtil* tempGameLayerUtil = TempGameLayerUtil_getInstance();
                    ({ void* c23_receiver = (void*) (tempGameLayerUtil); ((typeof(&TempGameLayerUtil_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &TempGameLayerUtil_clear))(c23_receiver); });
                    tempGameLayerUtil->gameLayerArray[0] = ownerLayer;
                    tempGameLayerUtil->gameLayerArray[1] = collisionLayer;
                    ({ void* c23_receiver = (void*) (tempGameLayerUtil); ((typeof(&TempGameLayerUtil_clear2)) java_virtual_method(c23_receiver, "clear2", "clear2()", (void*) &TempGameLayerUtil_clear2))(c23_receiver); });
                }
            }
        } else {
        }
}


bool GDWithAllBinaryCollidableBehavior_isCollisionInterface(GDWithAllBinaryCollidableBehavior* this, CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface) {
        ForcedLogUtil_log("No Longer Used", this);
        return false;
}


// throws Exception
void GDWithAllBinaryCollidableBehavior_collideInterface(GDWithAllBinaryCollidableBehavior* this, CollidableCompositeLayer* ownerLayer, CollidableInterfaceCompositeInterface* collidableInterfaceCompositeInterface) {
        ForcedLogUtil_log("No Longer Used", this);
}


const char* GDWithAllBinaryCollidableBehavior_toString(GDWithAllBinaryCollidableBehavior* this, CollidableCompositeLayer* ownerLayer, CollidableCompositeLayer* collisionLayer, StringMaker* stringBuilder) {
        StringUtil* stringUtil = StringUtil_getInstance();
        int32_t size = java_array_length(({ void* c23_receiver = (void*) (ownerLayer); ((typeof(&AllBinaryLayer_getGroupInterface)) java_virtual_method(c23_receiver, "getGroupInterface", "getGroupInterface()", (void*) &AllBinaryLayer_getGroupInterface))(c23_receiver); }));
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, ({ void* c23_receiver = (void*) (stringUtil); ((typeof(&StringUtil_toString)) java_virtual_method(c23_receiver, "toString", "toString(Any|)", (void*) &StringUtil_toString))(c23_receiver, ({ void* c23_receiver = (void*) (ownerLayer); ((typeof(&AllBinaryLayer_getGroupInterface)) java_virtual_method(c23_receiver, "getGroupInterface", "getGroupInterface()", (void*) &AllBinaryLayer_getGroupInterface))(c23_receiver); })[index]); })); });
        }
        ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, " != "); });
        size = java_array_length(({ void* c23_receiver = (void*) (collisionLayer); ((typeof(&AllBinaryLayer_getGroupInterface)) java_virtual_method(c23_receiver, "getGroupInterface", "getGroupInterface()", (void*) &AllBinaryLayer_getGroupInterface))(c23_receiver); }));
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, ({ void* c23_receiver = (void*) (stringUtil); ((typeof(&StringUtil_toString)) java_virtual_method(c23_receiver, "toString", "toString(Any|)", (void*) &StringUtil_toString))(c23_receiver, ({ void* c23_receiver = (void*) (collisionLayer); ((typeof(&AllBinaryLayer_getGroupInterface)) java_virtual_method(c23_receiver, "getGroupInterface", "getGroupInterface()", (void*) &AllBinaryLayer_getGroupInterface))(c23_receiver); })[index]); })); });
        }
        return java_string_of(stringBuilder);
}

