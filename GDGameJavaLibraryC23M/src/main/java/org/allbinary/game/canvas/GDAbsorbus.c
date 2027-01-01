// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDAbsorbus.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif


static constexpr float GDAbsorbus_REFERENCE_DIAMETER = 124.0f;
JAVA_REFS_OF(GDAbsorbus, nullptr, -1);



static GDGameLayer* GDAbsorbus_selected(ArrayList* candidates, GDGameLayer** picked, int32_t slot, bool newest);


static void GDAbsorbus_center(GDGameLayer* layer, int32_t x, int32_t y);

static void GDAbsorbus_resize(GDPhysicsWorld* physics, GDGameLayer* layer, int32_t size);

static void GDAbsorbus_staticInitBody(void) {
}

void GDAbsorbus_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDAbsorbus", GDAbsorbus_staticInitBody);
}

void GDAbsorbus_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDAbsorbus", nullptr);
    java_register_class_name("GDAbsorbus", "org.allbinary.game.canvas.GDAbsorbus");
    java_register_method("GDAbsorbus", "<new>", (void*) GDAbsorbus_new);
    registered = true;
}


void GDAbsorbus_init(GDAbsorbus* this) {
    GDAbsorbus_register();
    GDAbsorbus_staticInit();
}

GDAbsorbus* GDAbsorbus_new(void) {
    GDAbsorbus* this = JAVA_NEW(GDAbsorbus);
    GDAbsorbus_init(this);
    return this;
}


static GDGameLayer* GDAbsorbus_selected(ArrayList* candidates, GDGameLayer** picked, int32_t slot, bool newest) {
    GDAbsorbus_staticInit();
        if (J_X(J_X(slot >= 0 && J_X(slot < J_X(java_array_length(picked)))) && J_X(ArrayList_contains(candidates, J_F((*JAVA_AT(picked, slot))))))) {
            return J_X(J_F((*JAVA_AT(picked, slot))));
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (picked));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, candidate, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(candidate != nullptr && J_X(ArrayList_contains(candidates, candidate)))) {
                return J_X(candidate);
            }
            }
        }
        return J_X(J_X(ArrayList_get(candidates, J_X((newest ? J_X(J_X(ArrayList_size(candidates)) - 1) : 0)))));
}


// throws Exception
bool GDAbsorbus_execute(GDInstruction* data, const char* action, GDGameLayer** picked, int32_t sourceSlot, int32_t targetSlot) {
    GDAbsorbus_staticInit();
        bool place = J_X(J_X(java_string_equals(action, "Absorbus::PlaceImage")));
        bool remove = J_X(J_X(java_string_equals(action, "Absorbus::RemoveWithImage")));
        J_VAR(ArrayList*, sources, J_X(ArrayList_new()));
        J_VAR(ArrayList*, targets, J_X(ArrayList_new()));
        J_S(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); })), sources); }));
        J_S(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, (place || remove ? 2 : 3)); })), targets); }));
        if (J_X(J_X(ArrayList_isEmpty(sources)) || J_X(ArrayList_isEmpty(targets)))) {
            return false;
        }
        J_VAR(GDGameLayer*, first, J_X(GDAbsorbus_selected(sources, picked, sourceSlot, place)));
        if (J_X(({ void* c23_receiver = (void*) (first); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
            return false;
        }
        if (remove) {
            bool attached = false;
            {
                J_VAR(void*, java_iterable_10, (void*) (targets));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDGameLayer*, image, java_iterator_10 == nullptr ? J_F(((GDGameLayer**) java_iterable_10)[java_index_10]) : (GDGameLayer*) java_iterator_next(java_iterator_10));
                if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (image); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) && J_X(({ void* c23_receiver = (void*) (J_F(data->base.state)); ((typeof(&GDInstructionState_attached)) java_virtual_method(c23_receiver, "attached", "attached(GDGameLayer|GDGameLayer|)", (void*) &GDInstructionState_attached))(c23_receiver, image, first); })))) {
                    J_S(({ void* c23_receiver = (void*) (image); ((typeof(&GDGameLayer_setDestroyed)) java_virtual_method(c23_receiver, "setDestroyed", "setDestroyed(boolean|)", (void*) &GDGameLayer_setDestroyed))(c23_receiver, true); }));
                    attached = true;
                }
                }
            }
            if (attached) {
                J_S(({ void* c23_receiver = (void*) (first); ((typeof(&GDGameLayer_setDestroyed)) java_virtual_method(c23_receiver, "setDestroyed", "setDestroyed(boolean|)", (void*) &GDGameLayer_setDestroyed))(c23_receiver, true); }));
            }
            return attached;
        }
        J_VAR(GDGameLayer*, second, J_X(GDAbsorbus_selected(targets, picked, targetSlot, place)));
        if (J_X(second == first || J_X(({ void* c23_receiver = (void*) (second); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
            return false;
        }
        if (place) {
            float scale = J_X(J_X(J_L(J_F(first->gdObject)->width) / J_F(GDAbsorbus_REFERENCE_DIAMETER)));
            J_S(J_SET(J_F(second->gdObject)->scaleX, scale));
            J_S(J_SET(J_F(second->gdObject)->scaleY, scale));
            J_S(({ void* c23_receiver = (void*) (second); ((typeof(&GDGameLayer_setScalable)) java_virtual_method(c23_receiver, "setScalable", "setScalable()", (void*) &GDGameLayer_setScalable))(c23_receiver); }));
            J_S(GDAbsorbus_center(second, J_X(({ void* c23_receiver = (void*) (J_F(first->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (J_F(first->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); }))));
            return true;
        }
        J_VAR(GDPhysicsWorld*, physics, J_X(({ void* c23_receiver = (void*) (J_F(data->base.state)); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); })));
        if (J_X(!J_X(({ void* c23_receiver = (void*) (physics); ((typeof(&GDPhysicsWorld_ready)) java_virtual_method(c23_receiver, "ready", "ready()", (void*) &GDPhysicsWorld_ready))(c23_receiver); })))) {
            return false;
        }
        double dx = J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (J_F(second->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(first->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); }))))));
        double dy = J_X(((double) (J_X(J_X(({ void* c23_receiver = (void*) (J_F(second->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(first->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); }))))));
        double vx = J_X(J_X(({ void* c23_receiver = (void*) (physics); ((typeof(&GDPhysicsWorld_velocity3)) java_virtual_method(c23_receiver, "velocity@3", "velocity(GDGameLayer|boolean|)", (void*) &GDPhysicsWorld_velocity3))(c23_receiver, first, true); })));
        double vy = J_X(J_X(({ void* c23_receiver = (void*) (physics); ((typeof(&GDPhysicsWorld_velocity3)) java_virtual_method(c23_receiver, "velocity@3", "velocity(GDGameLayer|boolean|)", (void*) &GDPhysicsWorld_velocity3))(c23_receiver, first, false); })));
        double otherX = J_X(J_X(({ void* c23_receiver = (void*) (physics); ((typeof(&GDPhysicsWorld_velocity3)) java_virtual_method(c23_receiver, "velocity@3", "velocity(GDGameLayer|boolean|)", (void*) &GDPhysicsWorld_velocity3))(c23_receiver, second, true); })));
        double otherY = J_X(J_X(({ void* c23_receiver = (void*) (physics); ((typeof(&GDPhysicsWorld_velocity3)) java_virtual_method(c23_receiver, "velocity@3", "velocity(GDGameLayer|boolean|)", (void*) &GDPhysicsWorld_velocity3))(c23_receiver, second, false); })));
        if (J_X(java_string_equals(action, "Absorbus::AreGoingNearer"))) {
            return dx * (vx - otherX) + dy * (vy - otherY) > 0.0;
        }
        double diameter = J_X(J_L(J_F(first->gdObject)->width));
        double other = J_X(J_L(J_F(second->gdObject)->width));
        double reduced = J_X(J_X(JAVA_MAX(0, J_X(J_X(2.0 * J_X(hypot(dx, dy))) - diameter))));
        if (reduced >= other || diameter <= 0.0) {
            return false;
        }
        double original = diameter * diameter;
        double transferred = other * other - reduced * reduced;
        double total = original + transferred;
        J_S(GDAbsorbus_resize(physics, first, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(sqrt(total))))))));
        J_S(GDAbsorbus_resize(physics, second, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(reduced))))));
        J_S(({ void* c23_receiver = (void*) (physics); ((typeof(&GDPhysicsWorld_velocity4)) java_virtual_method(c23_receiver, "velocity@4", "velocity(GDGameLayer|double|double|)", (void*) &GDPhysicsWorld_velocity4))(c23_receiver, first, (vx * original + otherX * transferred) / total, (vy * original + otherY * transferred) / total); }));
        return true;
}


// throws Exception
static void GDAbsorbus_center(GDGameLayer* layer, int32_t x, int32_t y) {
    GDAbsorbus_staticInit();
        J_S(({ auto jo1 = J_X(J_X(({ auto jo3 = J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })) + x)); jo3 - J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })); }))); auto jo2 = J_X(J_X(({ auto jo4 = J_X(J_X(J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })) + y)); jo4 - J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })); }))); ({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, jo1, jo2, J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }); }));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
}


// throws Exception
static void GDAbsorbus_resize(GDPhysicsWorld* physics, GDGameLayer* layer, int32_t size) {
    GDAbsorbus_staticInit();
        J_VAR(GDObject*, anyType, J_F(layer->gdObject));
        int32_t x = J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })));
        int32_t y = J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })));
        J_S(anyType->scaleX *= J_X(((float) size) / J_X(JAVA_MAX(1, J_F(anyType->width)))));
        J_S(anyType->scaleY *= J_X(((float) size) / J_X(JAVA_MAX(1, J_F(anyType->height)))));
        J_S(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(c23_receiver, size, size); }));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updateSize)) java_virtual_method(c23_receiver, "updateSize", "updateSize()", (void*) &GDGameLayer_updateSize))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setScalable)) java_virtual_method(c23_receiver, "setScalable", "setScalable()", (void*) &GDGameLayer_setScalable))(c23_receiver); }));
        J_S(GDAbsorbus_center(layer, x, y));
        J_S(({ void* c23_receiver = (void*) (physics); ((typeof(&GDPhysicsWorld_resizeCircle)) java_virtual_method(c23_receiver, "resizeCircle", "resizeCircle(GDGameLayer|int|)", (void*) &GDPhysicsWorld_resizeCircle))(c23_receiver, layer, size); }));
}

