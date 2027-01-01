// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDRtsSelection.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDViewControl.h")
#include "org/allbinary/game/canvas/GDViewControl.h"
#endif
#if __has_include("org/allbinary/game/layer/GDViewControl.h")
#include "org/allbinary/game/layer/GDViewControl.h"
#endif
#if __has_include("org/allbinary/game/layout/GDViewControl.h")
#include "org/allbinary/game/layout/GDViewControl.h"
#endif
#if __has_include("org/allbinary/game/layer/GDViewControl.h")
#include "org/allbinary/game/layer/GDViewControl.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDViewControl.h")
#include "org/allbinary/game/canvas/GDViewControl.h"
#endif
#if __has_include("org/allbinary/game/layer/GDViewControl.h")
#include "org/allbinary/game/layer/GDViewControl.h"
#endif
#if __has_include("org/allbinary/game/layout/GDViewControl.h")
#include "org/allbinary/game/layout/GDViewControl.h"
#endif
#if __has_include("org/allbinary/game/layer/GDViewControl.h")
#include "org/allbinary/game/layer/GDViewControl.h"
#endif


JAVA_REFS_OF(GDRtsSelection, nullptr, JAVA_FIELD_OFFSET(GDRtsSelection, selected), JAVA_FIELD_OFFSET(GDRtsSelection, preview), JAVA_FIELD_OFFSET(GDRtsSelection, startX), JAVA_FIELD_OFFSET(GDRtsSelection, startY), JAVA_FIELD_OFFSET(GDRtsSelection, dragging), JAVA_FIELD_OFFSET(GDRtsSelection, additive), JAVA_FIELD_OFFSET(GDRtsSelection, subtractive), -1);





static void GDRtsSelection_staticInitBody(void) {
}

void GDRtsSelection_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDRtsSelection", GDRtsSelection_staticInitBody);
}

void GDRtsSelection_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRtsSelection", nullptr);
    java_register_class_name("GDRtsSelection", "org.allbinary.game.canvas.GDRtsSelection");
    java_register_method("GDRtsSelection", "<new>", (void*) GDRtsSelection_new);
    java_register_method("GDRtsSelection", "reset", (void*) GDRtsSelection_reset);
    java_register_method("GDRtsSelection", "reset()", (void*) GDRtsSelection_reset);
    java_register_method("GDRtsSelection", "reset@1", (void*) GDRtsSelection_reset);
    java_register_method("GDRtsSelection", "contains", (void*) GDRtsSelection_contains);
    java_register_method("GDRtsSelection", "contains(GDGameLayer|boolean|)", (void*) GDRtsSelection_contains);
    java_register_method("GDRtsSelection", "contains@3", (void*) GDRtsSelection_contains);
    java_register_method("GDRtsSelection", "update", (void*) GDRtsSelection_update);
    java_register_method("GDRtsSelection", "update(GDInstructionState|ArrayList|GDGameLayer|int|int|String|String|String|int|)", (void*) GDRtsSelection_update);
    java_register_method("GDRtsSelection", "update@10", (void*) GDRtsSelection_update);
    registered = true;
}

static void GDRtsSelection_initFields(GDRtsSelection* this) {
    J_S(J_SET(this->selected, J_X(HashSet_new())));
    J_S(J_SET(this->preview, J_X(HashSet_new())));
    
    
    
    
    
}

void GDRtsSelection_init(GDRtsSelection* this) {
    GDRtsSelection_register();
    GDRtsSelection_staticInit();
    GDRtsSelection_initFields(this);
}

GDRtsSelection* GDRtsSelection_new(void) {
    GDRtsSelection* this = JAVA_NEW(GDRtsSelection);
    GDRtsSelection_init(this);
    return this;
}


void GDRtsSelection_reset(GDRtsSelection* this) {
        J_S(HashSet_clear(J_F(this->selected)));
        J_S(HashSet_clear(J_F(this->preview)));
        J_S(J_SET(this->dragging, false));
}


bool GDRtsSelection_contains(GDRtsSelection* this, GDGameLayer* unit, bool pending) {
        return J_X(J_X(HashSet_contains((J_X((pending ? J_F(this->preview) : J_F(this->selected)))), unit)));
}


// throws Exception
void GDRtsSelection_update(GDRtsSelection* this, GDInstructionState* state, ArrayList* units, GDGameLayer* painter, int32_t x, int32_t y, const char* button, const char* add, const char* subtract, int32_t color) {
        J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (painter); ((typeof(&GDGameLayer_control)) java_virtual_method(c23_receiver, "control", "control()", (void*) &GDGameLayer_control))(c23_receiver); }))); ((typeof(&GDViewControl_beginFrame)) java_virtual_method(c23_receiver, "beginFrame", "beginFrame()", (void*) &GDViewControl_beginFrame))(c23_receiver); }));
        bool pressed = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_pointerDown2)) java_virtual_method(c23_receiver, "pointerDown@2", "pointerDown(String|)", (void*) &GDInstructionState_pointerDown2))(c23_receiver, button); })));
        if (J_X(pressed && J_X(!J_F(this->dragging)))) {
            J_S(J_SET(this->dragging, true));
            J_S(J_SET(this->startX, x));
            J_S(J_SET(this->startY, y));
            J_S(J_SET(this->additive, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, add); }))));
            J_S(J_SET(this->subtractive, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, subtract); }))));
            if (J_X(J_X(!J_F(this->additive)) && J_X(!J_F(this->subtractive)))) {
                J_S(HashSet_clear(J_F(this->selected)));
            }
        }
        if (J_X(!J_F(this->dragging))) {
            return;
        }
        int32_t left = J_X(J_X(JAVA_MIN(J_F(this->startX), x)));
        int32_t right = J_X(J_X(JAVA_MAX(J_F(this->startX), x)));
        int32_t top = J_X(J_X(JAVA_MIN(J_F(this->startY), y)));
        int32_t bottom = J_X(J_X(JAVA_MAX(J_F(this->startY), y)));
        bool box = left != right && top != bottom;
        if (pressed && box) {
            J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (painter); ((typeof(&GDGameLayer_control)) java_virtual_method(c23_receiver, "control", "control()", (void*) &GDGameLayer_control))(c23_receiver); }))); ((typeof(&GDViewControl_rectangle)) java_virtual_method(c23_receiver, "rectangle", "rectangle(int|int|int|int|int|)", (void*) &GDViewControl_rectangle))(c23_receiver, left, top, right, bottom, color); }));
        }
        J_S(HashSet_clear(J_F(this->preview)));
        {
            J_VAR(void*, java_iterable_7, (void*) (units));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, unit, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(({ void* c23_receiver = (void*) (unit); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                J_S(HashSet_remove(J_F(this->selected), unit));
                continue;
            }
            J_VAR(GDObject*, anyType, J_F(unit->gdObject));
            int32_t centerX = J_X(J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (unit); ((typeof(&GDGameLayer_spriteOriginX)) java_virtual_method(c23_receiver, "spriteOriginX", "spriteOriginX()", (void*) &GDGameLayer_spriteOriginX))(c23_receiver); }))));
            int32_t centerY = J_X(J_X(J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (unit); ((typeof(&GDGameLayer_spriteOriginY)) java_virtual_method(c23_receiver, "spriteOriginY", "spriteOriginY()", (void*) &GDGameLayer_spriteOriginY))(c23_receiver); }))));
            bool contains = J_X(J_X(((bool) (box ? centerX >= left && centerX <= right && centerY >= top && centerY <= bottom : J_X(({ void* c23_receiver = (void*) (unit); ((typeof(&GDGameLayer_pathContains)) java_virtual_method(c23_receiver, "pathContains", "pathContains(int|int|)", (void*) &GDGameLayer_pathContains))(c23_receiver, x, y); }))))));
            if (contains) {
                J_S(HashSet_add(J_F(this->preview), unit));
            }
            }
        }
        if (!pressed) {
            if (J_F(this->subtractive)) {
                J_S(AbstractSet_removeAll(J_F(this->selected), J_F(this->preview)));
            } else {
                J_S(AbstractCollection_addAll(J_F(this->selected), J_F(this->preview)));
            }
            J_S(HashSet_clear(J_F(this->preview)));
            J_S(J_SET(this->dragging, false));
        }
}

