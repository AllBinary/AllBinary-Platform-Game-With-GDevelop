// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDObjectSpawner.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif


JAVA_REFS_OF(GDObjectSpawner, nullptr, JAVA_FIELD_OFFSET(GDObjectSpawner, children), JAVA_FIELD_OFFSET(GDObjectSpawner, maximum), JAVA_FIELD_OFFSET(GDObjectSpawner, offsetX), JAVA_FIELD_OFFSET(GDObjectSpawner, offsetY), JAVA_FIELD_OFFSET(GDObjectSpawner, last), JAVA_FIELD_OFFSET(GDObjectSpawner, full), JAVA_FIELD_OFFSET(GDObjectSpawner, unlimited), JAVA_FIELD_OFFSET(GDObjectSpawner, capacity), JAVA_FIELD_OFFSET(GDObjectSpawner, period), JAVA_FIELD_OFFSET(GDObjectSpawner, spawned), -1);







static void GDObjectSpawner_staticInitBody(void) {
}

void GDObjectSpawner_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDObjectSpawner", GDObjectSpawner_staticInitBody);
}

void GDObjectSpawner_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDObjectSpawner", nullptr);
    java_register_class_name("GDObjectSpawner", "org.allbinary.game.canvas.GDObjectSpawner");
    java_register_method("GDObjectSpawner", "<new>", (void*) GDObjectSpawner_new);
    java_register_method("GDObjectSpawner", "configure", (void*) GDObjectSpawner_configure);
    java_register_method("GDObjectSpawner", "configure(double|int|int|int|int|boolean|)", (void*) GDObjectSpawner_configure);
    java_register_method("GDObjectSpawner", "configure@7", (void*) GDObjectSpawner_configure);
    java_register_method("GDObjectSpawner", "capacity", (void*) GDObjectSpawner_capacity);
    java_register_method("GDObjectSpawner", "capacity()", (void*) GDObjectSpawner_capacity);
    java_register_method("GDObjectSpawner", "capacity@1", (void*) GDObjectSpawner_capacity);
    java_register_method("GDObjectSpawner", "period", (void*) GDObjectSpawner_period);
    java_register_method("GDObjectSpawner", "period()", (void*) GDObjectSpawner_period);
    java_register_method("GDObjectSpawner", "period@1", (void*) GDObjectSpawner_period);
    java_register_method("GDObjectSpawner", "active", (void*) GDObjectSpawner_active);
    java_register_method("GDObjectSpawner", "active()", (void*) GDObjectSpawner_active);
    java_register_method("GDObjectSpawner", "active@1", (void*) GDObjectSpawner_active);
    java_register_method("GDObjectSpawner", "spawn", (void*) GDObjectSpawner_spawn);
    java_register_method("GDObjectSpawner", "spawn(GDInstructionState|GDGameLayer|GDExtensionObjectList|)", (void*) GDObjectSpawner_spawn);
    java_register_method("GDObjectSpawner", "spawn@4", (void*) GDObjectSpawner_spawn);
    registered = true;
}

static void GDObjectSpawner_initFields(GDObjectSpawner* this) {
    J_S(J_SET(this->children, J_X(ArrayList_new())));
    
    
    
    
    
    
    
    
    
}

void GDObjectSpawner_init(GDObjectSpawner* this) {
    GDObjectSpawner_register();
    GDObjectSpawner_staticInit();
    GDObjectSpawner_initFields(this);
}

GDObjectSpawner* GDObjectSpawner_new(void) {
    GDObjectSpawner* this = JAVA_NEW(GDObjectSpawner);
    GDObjectSpawner_init(this);
    return this;
}


void GDObjectSpawner_configure(GDObjectSpawner* this, double period, int32_t capacity, int32_t maximum, int32_t offsetX, int32_t offsetY, bool unlimited) {
        J_S(J_SET(this->period, period));
        J_S(J_SET(this->capacity, capacity));
        J_S(J_SET(this->maximum, maximum));
        J_S(J_SET(this->offsetX, offsetX));
        J_S(J_SET(this->offsetY, offsetY));
        J_S(J_SET(this->unlimited, unlimited));
}


int32_t GDObjectSpawner_capacity(GDObjectSpawner* this) {
        return J_X(J_F(this->capacity));
}


double GDObjectSpawner_period(GDObjectSpawner* this) {
        return J_X(J_F(this->period));
}


int32_t GDObjectSpawner_active(GDObjectSpawner* this) {
        return J_X(J_X(ArrayList_size(J_F(this->children))));
}


// throws Exception
void GDObjectSpawner_spawn(GDObjectSpawner* this, GDInstructionState* state, GDGameLayer* owner, GDExtensionObjectList* target) {
        J_S(J_SET(this->spawned, false));
        int64_t now = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); })));
        for (int32_t i = J_X(J_X(J_X(ArrayList_size(J_F(this->children))) - 1)); i >= 0; i--) {
            J_VAR(GDGameLayer*, child, J_X(ArrayList_get(J_F(this->children), i)));
            if (J_X(J_X(({ void* c23_receiver = (void*) (child); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })) || J_X(!J_X(({ void* c23_receiver = (void*) (J_F(target->instances)); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, child); }))))) {
                J_S(ArrayList_remove(J_F(this->children), i));
            }
        }
        if (J_X(J_X(J_F(this->maximum) > 0) && J_X(({ auto jo1 = J_X(J_X(ArrayList_size(J_F(this->children)))); (bool) (jo1 >= J_F(this->maximum)); })))) {
            J_S(J_SET(this->full, true));
            return;
        }
        if (J_X(J_F(this->full) || J_X(now < J_F(this->last)))) {
            J_S(J_SET(this->last, now));
            J_S(J_SET(this->full, false));
        }
        if (J_X((J_X(J_X(!J_F(this->unlimited)) && J_X(J_F(this->capacity) <= 0))) || J_X(((double) (J_X(now - J_F(this->last)))) <= J_X(1000.0 * J_F(this->period))))) {
            return;
        }
        J_VAR(GDGameLayer*, child, J_X(({ void* c23_receiver = (void*) (target); ((typeof(&GDExtensionObjectList_create)) java_virtual_method(c23_receiver, "create", "create(GDInstructionState|int|int|String|)", (void*) &GDExtensionObjectList_create))(c23_receiver, state, J_X(J_X(({ void* c23_receiver = (void*) (J_F(owner->gdObject)); ((typeof(&GDObject_BoundingBoxCenterX)) java_virtual_method(c23_receiver, "BoundingBoxCenterX", "BoundingBoxCenterX()", (void*) &GDObject_BoundingBoxCenterX))(c23_receiver); })) + J_F(this->offsetX)), J_X(J_X(({ void* c23_receiver = (void*) (J_F(owner->gdObject)); ((typeof(&GDObject_BoundingBoxCenterY)) java_virtual_method(c23_receiver, "BoundingBoxCenterY", "BoundingBoxCenterY()", (void*) &GDObject_BoundingBoxCenterY))(c23_receiver); })) + J_F(this->offsetY)), J_L(J_F(owner->gdObject)->gdLayerName)); })));
        J_S(({ void* c23_receiver = (void*) (J_F(child->linkedGDGameLayerList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, owner); }));
        J_S(({ void* c23_receiver = (void*) (J_F(owner->linkedGDGameLayerList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, child); }));
        J_S(ArrayList_add(J_F(this->children), child));
        if (J_X(!J_F(this->unlimited))) {
            this->capacity--;
        }
        J_S(J_SET(this->last, now));
        J_S(J_SET(this->spawned, true));
}

