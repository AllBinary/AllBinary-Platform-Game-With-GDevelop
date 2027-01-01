// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDPanelControls.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


typedef struct GDPanelControls_Range GDPanelControls_Range;
struct GDPanelControls_Range {
    double min;
    double max;
    double step;
    double value;
    int32_t percent;
};
extern const JavaRefs GDPanelControls_Range_refs;


GDPanelControls_Range* GDPanelControls_Range_new(double min, double max, double step);
    
void GDPanelControls_Range_init(GDPanelControls_Range* this, double min, double max, double step);
    
void GDPanelControls_Range_assign(GDPanelControls_Range* this, GDGameLayer* layer, double input);
#define GDPanelControls_Range_new3 GDPanelControls_Range_new
#define GDPanelControls_Range_init3 GDPanelControls_Range_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDPanelControls_Range_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDPanelControls_Range_register(void);

    
    
JAVA_REFS_OF(GDPanelControls, nullptr, JAVA_FIELD_OFFSET(GDPanelControls, values), JAVA_FIELD_OFFSET(GDPanelControls, pending), -1);






static void GDPanelControls_staticInitBody(void) {
}

void GDPanelControls_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPanelControls", GDPanelControls_staticInitBody);
}

void GDPanelControls_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPanelControls", nullptr);
    java_register_class_name("GDPanelControls", "org.allbinary.game.canvas.GDPanelControls");
    java_register_method("GDPanelControls", "<new>", (void*) GDPanelControls_new);
    java_register_method("GDPanelControls", "update", (void*) GDPanelControls_update);
    java_register_method("GDPanelControls", "update(GDInstructionState|BasicArrayList|double|double|double|double|)", (void*) GDPanelControls_update);
    java_register_method("GDPanelControls", "update@7", (void*) GDPanelControls_update);
    java_register_method("GDPanelControls", "set", (void*) GDPanelControls_set);
    java_register_method("GDPanelControls", "set(GDGameLayer|double|)", (void*) GDPanelControls_set);
    java_register_method("GDPanelControls", "set@3", (void*) GDPanelControls_set);
    java_register_method("GDPanelControls", "get", (void*) GDPanelControls_get);
    java_register_method("GDPanelControls", "get(GDGameLayer|)", (void*) GDPanelControls_get);
    java_register_method("GDPanelControls", "get@2", (void*) GDPanelControls_get);
    java_register_method("GDPanelControls", "reset", (void*) GDPanelControls_reset);
    java_register_method("GDPanelControls", "reset()", (void*) GDPanelControls_reset);
    java_register_method("GDPanelControls", "reset@1", (void*) GDPanelControls_reset);
    registered = true;
}

static void GDPanelControls_initFields(GDPanelControls* this) {
    J_S(J_SET(this->values, J_X(WeakHashMap_new())));
    J_S(J_SET(this->pending, J_X(WeakHashMap_new())));
}

void GDPanelControls_init(GDPanelControls* this) {
    GDPanelControls_register();
    GDPanelControls_staticInit();
    GDPanelControls_initFields(this);
}

GDPanelControls* GDPanelControls_new(void) {
    GDPanelControls* this = JAVA_NEW(GDPanelControls);
    GDPanelControls_init(this);
    return this;
}


void GDPanelControls_update(GDPanelControls* this, GDInstructionState* state, BasicArrayList* sliders, double min, double max, double step, double initial) {
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (sliders); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, slider, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (sliders); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(!J_X(WeakHashMap_containsKey(J_F(this->values), slider)))) {
                J_VAR(GDPanelControls_Range*, range, J_X(GDPanelControls_Range_new(min, max, step)));
                J_S(WeakHashMap_put(J_F(this->values), slider, range));
                J_S(({ void* c23_receiver = (void*) (range); ((typeof(&GDPanelControls_Range_assign)) java_virtual_method(c23_receiver, "assign", "assign(GDGameLayer|double|)", (void*) &GDPanelControls_Range_assign))(c23_receiver, slider, J_X((J_X(WeakHashMap_containsKey(J_F(this->pending), slider)) ? J_X(((double) java_unbox_double_nullable(J_X(WeakHashMap_remove(J_F(this->pending), slider))))) : initial))); }));
            }
            J_VAR(GDPanelControls_Range*, range, J_X(WeakHashMap_get(J_F(this->values), slider)));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_enabled)) java_virtual_method(c23_receiver, "enabled", "enabled(GDGameLayer|String|)", (void*) &GDInstructionState_enabled))(c23_receiver, slider, "PanelSpriteSlider"); })))) {
                if (J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (slider); ((typeof(&GDGameLayer_Value)) java_virtual_method(c23_receiver, "Value", "Value()", (void*) &GDGameLayer_Value))(c23_receiver); }))); (bool) (jo1 != J_F(range->percent)); }))) {
                    J_S(({ void* c23_receiver = (void*) (slider); ((typeof(&GDGameLayer_setValue)) java_virtual_method(c23_receiver, "setValue", "setValue(int|)", (void*) &GDGameLayer_setValue))(c23_receiver, J_F(range->percent)); }));
                }
                continue;
            }
            if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_pressing)) java_virtual_method(c23_receiver, "pressing", "pressing(GDGameLayer|)", (void*) &GDInstructionState_pressing))(c23_receiver, slider); }))) {
                int32_t x = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_pressingX)) java_virtual_method(c23_receiver, "pressingX", "pressingX(GDGameLayer|)", (void*) &GDInstructionState_pressingX))(c23_receiver, slider); })));
                int32_t width = J_X(J_X(JAVA_MAX(1, J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (slider); ((typeof(&AllBinaryLayer_getX2)) java_virtual_method(c23_receiver, "getX2", "getX2()", (void*) &AllBinaryLayer_getX2))(c23_receiver); }))); jo3 - J_X(({ void* c23_receiver = (void*) (slider); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })); })))));
                J_S(({ void* c23_receiver = (void*) (range); ((typeof(&GDPanelControls_Range_assign)) java_virtual_method(c23_receiver, "assign", "assign(GDGameLayer|double|)", (void*) &GDPanelControls_Range_assign))(c23_receiver, slider, J_X(min + J_X(J_X((max - min) * ((double) (J_X(x - J_X(({ void* c23_receiver = (void*) (slider); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })))))) / ((double) width)))); }));
            } else if (J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (slider); ((typeof(&GDGameLayer_Value)) java_virtual_method(c23_receiver, "Value", "Value()", (void*) &GDGameLayer_Value))(c23_receiver); }))); (bool) (jo2 != J_F(range->percent)); }))) {
                J_S(({ void* c23_receiver = (void*) (range); ((typeof(&GDPanelControls_Range_assign)) java_virtual_method(c23_receiver, "assign", "assign(GDGameLayer|double|)", (void*) &GDPanelControls_Range_assign))(c23_receiver, slider, J_X(min + J_X(J_X((max - min) * ((double) J_X(({ void* c23_receiver = (void*) (slider); ((typeof(&GDGameLayer_Value)) java_virtual_method(c23_receiver, "Value", "Value()", (void*) &GDGameLayer_Value))(c23_receiver); })))) / 100.0))); }));
            }
        }
}


void GDPanelControls_set(GDPanelControls* this, GDGameLayer* layer, double value) {
        if (J_X(WeakHashMap_containsKey(J_F(this->values), layer))) {
            J_S(JAVA_ORDERED_CALL({ auto jo1 = J_X(J_X(WeakHashMap_get(J_F(this->values), layer))); JAVA_CALL(jo1, assign, layer, value); }));
        } else {
            J_S(WeakHashMap_put(J_F(this->pending), layer, value));
        }
}


double GDPanelControls_get(GDPanelControls* this, GDGameLayer* layer) {
        return J_X(J_X((J_X(WeakHashMap_containsKey(J_F(this->values), layer)) ? J_L((J_X(((GDPanelControls_Range*) J_X(WeakHashMap_get(J_F(this->values), layer)))))->value) : J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_Value)) java_virtual_method(c23_receiver, "Value", "Value()", (void*) &GDGameLayer_Value))(c23_receiver); })))));
}


void GDPanelControls_reset(GDPanelControls* this) {
        J_S(WeakHashMap_clear(J_F(this->values)));
        J_S(WeakHashMap_clear(J_F(this->pending)));
}


JAVA_REFS_OF(GDPanelControls_Range, nullptr, JAVA_FIELD_OFFSET(GDPanelControls_Range, min), JAVA_FIELD_OFFSET(GDPanelControls_Range, max), JAVA_FIELD_OFFSET(GDPanelControls_Range, step), JAVA_FIELD_OFFSET(GDPanelControls_Range, value), JAVA_FIELD_OFFSET(GDPanelControls_Range, percent), -1);

    
    

static void GDPanelControls_Range_staticInitBody(void) {
}

void GDPanelControls_Range_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPanelControls$Range", GDPanelControls_Range_staticInitBody);
}

void GDPanelControls_Range_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPanelControls_Range", nullptr);
    java_register_class_name("GDPanelControls_Range", "org.allbinary.game.canvas.GDPanelControls$Range");
    java_register_method("GDPanelControls_Range", "assign", (void*) GDPanelControls_Range_assign);
    java_register_method("GDPanelControls_Range", "assign(GDGameLayer|double|)", (void*) GDPanelControls_Range_assign);
    java_register_method("GDPanelControls_Range", "assign@3", (void*) GDPanelControls_Range_assign);
    registered = true;
}

static void GDPanelControls_Range_initFields(GDPanelControls_Range* this) {
        
        
        
        
        
}
    

    void GDPanelControls_Range_init(GDPanelControls_Range* this, double min, double max, double step) {
    GDPanelControls_Range_register();
    GDPanelControls_Range_staticInit();
        GDPanelControls_Range_initFields(this);
            J_S(J_SET(this->min, min));
            J_S(J_SET(this->max, max));
            J_S(J_SET(this->step, step));
    }

    GDPanelControls_Range* GDPanelControls_Range_new(double min, double max, double step) {
        GDPanelControls_Range* this = JAVA_NEW(GDPanelControls_Range);
        GDPanelControls_Range_init(this, min, max, step);
        return this;
    }
    

    void GDPanelControls_Range_assign(GDPanelControls_Range* this, GDGameLayer* layer, double input) {
            double normalized = J_X(J_X((J_X(J_F(this->step) > 0.0) ? J_X(J_F(this->min) + J_X(J_X(JAVA_ROUND(J_X((J_X(input - J_F(this->min))) / J_F(this->step)))) * J_F(this->step))) : input)));
            J_S(J_SET(this->value, J_X(JAVA_MAX(J_F(this->min), J_X(JAVA_MIN(J_F(this->max), normalized))))));
            J_S(J_SET(this->percent, J_X((J_X(J_F(this->max) > J_F(this->min)) ? J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_X((J_X(J_F(this->value) - J_F(this->min))) * 100.0) / (J_X(J_F(this->max) - J_F(this->min)))))))) : 0))));
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setValue)) java_virtual_method(c23_receiver, "setValue", "setValue(int|)", (void*) &GDGameLayer_setValue))(c23_receiver, J_F(this->percent)); }));
    }

