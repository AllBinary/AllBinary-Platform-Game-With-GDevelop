// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"


JAVA_REFS_OF(GDInstanceSelection, nullptr, JAVA_FIELD_OFFSET(GDInstanceSelection, members), -1);









static void GDInstanceSelection_staticInitBody(void) {
}

void GDInstanceSelection_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDInstanceSelection", GDInstanceSelection_staticInitBody);
}

void GDInstanceSelection_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDInstanceSelection", nullptr);
    java_register_class_name("GDInstanceSelection", "org.allbinary.game.canvas.GDInstanceSelection");
    java_register_method("GDInstanceSelection", "<new>", (void*) GDInstanceSelection_new);
    java_register_method("GDInstanceSelection", "reset", (void*) GDInstanceSelection_reset);
    java_register_method("GDInstanceSelection", "reset()", (void*) GDInstanceSelection_reset);
    java_register_method("GDInstanceSelection", "reset@1", (void*) GDInstanceSelection_reset);
    java_register_method("GDInstanceSelection", "include", (void*) GDInstanceSelection_include);
    java_register_method("GDInstanceSelection", "include(GDGameLayer|)", (void*) GDInstanceSelection_include);
    java_register_method("GDInstanceSelection", "include@2", (void*) GDInstanceSelection_include);
    java_register_method("GDInstanceSelection", "includes", (void*) GDInstanceSelection_includes);
    java_register_method("GDInstanceSelection", "includes(GDGameLayer|)", (void*) GDInstanceSelection_includes);
    java_register_method("GDInstanceSelection", "includes@2", (void*) GDInstanceSelection_includes);
    java_register_method("GDInstanceSelection", "consider", (void*) GDInstanceSelection_consider);
    java_register_method("GDInstanceSelection", "consider(GDGameLayer|)", (void*) GDInstanceSelection_consider);
    java_register_method("GDInstanceSelection", "consider@2", (void*) GDInstanceSelection_consider);
    java_register_method("GDInstanceSelection", "restrict", (void*) GDInstanceSelection_restrict);
    java_register_method("GDInstanceSelection", "restrict(ArrayList|)", (void*) GDInstanceSelection_restrict);
    java_register_method("GDInstanceSelection", "restrict@2", (void*) GDInstanceSelection_restrict);
    java_register_method("GDInstanceSelection", "choose", (void*) GDInstanceSelection_choose);
    java_register_method("GDInstanceSelection", "choose(ArrayList|Random|)", (void*) GDInstanceSelection_choose);
    java_register_method("GDInstanceSelection", "choose@3", (void*) GDInstanceSelection_choose);
    java_register_method("GDInstanceSelection", "facing", (void*) GDInstanceSelection_facing);
    java_register_method("GDInstanceSelection", "facing(ArrayList|ArrayList|double|boolean|)", (void*) GDInstanceSelection_facing);
    java_register_method("GDInstanceSelection", "facing@5", (void*) GDInstanceSelection_facing);
    registered = true;
}

static void GDInstanceSelection_initFields(GDInstanceSelection* this) {
    J_S(J_SET(this->members, J_X(IdentityHashMap_new())));
}

void GDInstanceSelection_init(GDInstanceSelection* this) {
    GDInstanceSelection_register();
    GDInstanceSelection_staticInit();
    GDInstanceSelection_initFields(this);
}

GDInstanceSelection* GDInstanceSelection_new(void) {
    GDInstanceSelection* this = JAVA_NEW(GDInstanceSelection);
    GDInstanceSelection_init(this);
    return this;
}


void GDInstanceSelection_reset(GDInstanceSelection* this) {
        J_S(IdentityHashMap_clear(J_F(this->members)));
}


void GDInstanceSelection_include(GDInstanceSelection* this, GDGameLayer* layer) {
        J_S(IdentityHashMap_put(J_F(this->members), layer, true));
}


bool GDInstanceSelection_includes(GDInstanceSelection* this, GDGameLayer* layer) {
        return J_X(J_X(Boolean_equals(true, J_X(IdentityHashMap_get(J_F(this->members), layer)))));
}


void GDInstanceSelection_consider(GDInstanceSelection* this, GDGameLayer* layer) {
        if (J_X(!J_X(IdentityHashMap_containsKey(J_F(this->members), layer)))) {
            J_S(IdentityHashMap_put(J_F(this->members), layer, false));
        }
}


void GDInstanceSelection_restrict(GDInstanceSelection* this, ArrayList* layers) {
        for (int32_t i = J_X(J_X(J_X(ArrayList_size(layers)) - 1)); i >= 0; i--) {
            J_VAR(GDGameLayer*, layer, J_X(ArrayList_get(layers, i)));
            if (J_X(Boolean_equals(false, J_X(IdentityHashMap_get(J_F(this->members), layer))))) {
                J_S(ArrayList_remove(layers, i));
            }
        }
}


// throws Exception
bool GDInstanceSelection_choose(GDInstanceSelection* this, ArrayList* layers, Random* random) {
        int32_t live = 0;
        {
            J_VAR(void*, java_iterable_7, (void*) (layers));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, layer, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            J_S(((typeof(&GDInstanceSelection_consider)) java_virtual_method(this, "consider", "consider(GDGameLayer|)", (void*) &GDInstanceSelection_consider))(this, layer));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                live++;
            }
            }
        }
        if (live == 0) {
            return false;
        }
        int32_t index = J_X(J_X(Random_nextInt(random, live)));
        {
            J_VAR(void*, java_iterable_7, (void*) (layers));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, layer, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) && index-- == 0)) {
                J_S(((typeof(&GDInstanceSelection_include)) java_virtual_method(this, "include", "include(GDGameLayer|)", (void*) &GDInstanceSelection_include))(this, layer));
                return true;
            }
            }
        }
        return false;
}


// throws Exception
bool GDInstanceSelection_facing(GDInstanceSelection* this, ArrayList* subjects, ArrayList* targets, double tolerance, bool inverted) {
        bool matched = false;
        if (!inverted) {
            {
                J_VAR(void*, java_iterable_10, (void*) (targets));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDGameLayer*, layer, java_iterator_10 == nullptr ? J_F(((GDGameLayer**) java_iterable_10)[java_index_10]) : (GDGameLayer*) java_iterator_next(java_iterator_10));
                J_S(((typeof(&GDInstanceSelection_consider)) java_virtual_method(this, "consider", "consider(GDGameLayer|)", (void*) &GDInstanceSelection_consider))(this, layer));
                }
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (subjects));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, first, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            J_S(((typeof(&GDInstanceSelection_consider)) java_virtual_method(this, "consider", "consider(GDGameLayer|)", (void*) &GDInstanceSelection_consider))(this, first));
            if (J_X(({ void* c23_receiver = (void*) (first); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                continue;
            }
            J_VAR(GDObject*, subject, J_F(first->gdObject));
            double x = J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (subject); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))) + J_X(((double) J_F(subject->width)) * 0.5)));
            double y = J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (subject); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))) + J_X(((double) J_F(subject->height)) * 0.5)));
            bool any = false;
            {
                J_VAR(void*, java_iterable_10, (void*) (targets));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDGameLayer*, second, java_iterator_10 == nullptr ? J_F(((GDGameLayer**) java_iterable_10)[java_index_10]) : (GDGameLayer*) java_iterator_next(java_iterator_10));
                if (J_X(first == second || J_X(({ void* c23_receiver = (void*) (second); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                    continue;
                }
                J_VAR(GDObject*, target, J_F(second->gdObject));
                double dx = J_X(J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (target); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))) + J_X(((double) J_F(target->width)) * 0.5)) - x));
                double dy = J_X(J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (target); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))) + J_X(((double) J_F(target->height)) * 0.5)) - y));
                double angle = J_X(J_X(((J_X(atan2(dy, dx))) * 180.0 / 3.14159265358979323846)));
                double delta = J_X(J_X(java_math_IEEEremainder(J_X(((double) J_X(({ void* c23_receiver = (void*) (subject); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) - angle), 360.0)));
                if (J_X(J_X(JAVA_ABS(delta)) <= tolerance * 0.5)) {
                    any = true;
                    if (!inverted) {
                        J_S(((typeof(&GDInstanceSelection_include)) java_virtual_method(this, "include", "include(GDGameLayer|)", (void*) &GDInstanceSelection_include))(this, second));
                    }
                }
                }
            }
            if (any != inverted) {
                J_S(((typeof(&GDInstanceSelection_include)) java_virtual_method(this, "include", "include(GDGameLayer|)", (void*) &GDInstanceSelection_include))(this, first));
                matched = true;
            }
            }
        }
        return matched;
}

