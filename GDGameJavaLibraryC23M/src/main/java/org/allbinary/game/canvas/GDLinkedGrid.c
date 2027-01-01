// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDLinkedGrid.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstanceSelection.h")
#include "org/allbinary/game/canvas/GDInstanceSelection.h"
#endif


typedef struct GDLinkedGrid_Node GDLinkedGrid_Node;
struct GDLinkedGrid_Node {
    GDGameLayer* layer;
    double cost;
    int32_t depth;
};
extern const JavaRefs GDLinkedGrid_Node_refs;


GDLinkedGrid_Node* GDLinkedGrid_Node_new(GDGameLayer* layer, double cost, int32_t depth);
    
void GDLinkedGrid_Node_init(GDLinkedGrid_Node* this, GDGameLayer* layer, double cost, int32_t depth);
#define GDLinkedGrid_Node_new3 GDLinkedGrid_Node_new
#define GDLinkedGrid_Node_init3 GDLinkedGrid_Node_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDLinkedGrid_Node_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDLinkedGrid_Node_register(void);

    
    
    
    
    
const char* GDLinkedGrid_DISTANCE = "__linkTools.weightSum";
JAVA_REFS_OF(GDLinkedGrid, nullptr, -1);



static void GDLinkedGrid_enqueue(ArrayList* open, GDLinkedGrid_Node* node);





static bool GDLinkedGrid_inCell(double x, double y, double width, double height);

static void GDLinkedGrid_staticInitBody(void) {
}

void GDLinkedGrid_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDLinkedGrid", GDLinkedGrid_staticInitBody);
}

void GDLinkedGrid_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDLinkedGrid", nullptr);
    java_register_class_name("GDLinkedGrid", "org.allbinary.game.canvas.GDLinkedGrid");
    java_register_method("GDLinkedGrid", "<new>", (void*) GDLinkedGrid_new);
    registered = true;
}


void GDLinkedGrid_init(GDLinkedGrid* this) {
    GDLinkedGrid_register();
    GDLinkedGrid_staticInit();
}

GDLinkedGrid* GDLinkedGrid_new(void) {
    GDLinkedGrid* this = JAVA_NEW(GDLinkedGrid);
    GDLinkedGrid_init(this);
    return this;
}


static void GDLinkedGrid_enqueue(ArrayList* open, GDLinkedGrid_Node* node) {
    GDLinkedGrid_staticInit();
        int32_t left = 0;
        int32_t right = J_X(J_X(ArrayList_size(open)));
        while (left < right) {
            int32_t middle = (left + right) / 2;
            J_VAR(GDLinkedGrid_Node*, current, J_X(ArrayList_get(open, middle)));
            if (J_X(J_X(J_F(current->cost) < J_F(node->cost)) || (J_X(J_X(J_F(current->cost) == J_F(node->cost)) && J_X(J_F(current->depth) < J_F(node->depth)))))) {
                right = middle;
            } else {
                left = middle + 1;
            }
        }
        J_S(ArrayList_add(open, left, node));
}


// throws Exception
bool GDLinkedGrid_pathAction(GDInstruction* data, const char* operation) {
    GDLinkedGrid_staticInit();
        J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))); ({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, jo1, J_F(data->base.selection)); }); }));
        J_VAR(ArrayList*, terrain, J_X(ArrayList_new()));
        J_VAR(ArrayList*, destinations, J_X(ArrayList_new()));
        if (J_X(java_string_equals(operation, "MoveTo"))) {
            J_S(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); })), terrain); }));
            J_S(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 3); })), destinations); }));
        }
        bool result = false;
        for (J_S(J_SET(data->base.selected, 0)); J_X(({ auto jo2 = J_X(J_F(data->base.selected)); (bool) (jo2 < J_X(ArrayList_size(J_F(data->base.selection)))); })); data->base.selected++) {
            J_VAR(GDGameLayer*, actor, J_X(ArrayList_get(J_F(data->base.selection), J_F(data->base.selected))));
            if (J_X(({ void* c23_receiver = (void*) (actor); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                continue;
            }
            if (J_X(java_string_equals(operation, "MoveTo"))) {
                J_VAR(GDLinkedGrid_Motion*, motion, J_X(GDLinkedGrid_Motion_new()));
                if (J_X(({ void* c23_receiver = (void*) (motion); ((typeof(&GDLinkedGrid_Motion_route)) java_virtual_method(c23_receiver, "route", "route(GDInstruction|GDGameLayer|ArrayList|ArrayList|String|)", (void*) &GDLinkedGrid_Motion_route))(c23_receiver, data, actor, terrain, destinations, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 4); }))); }))); }))) {
                    J_S(WeakHashMap_put(J_L(J_F(data->base.state)->linkMotion), actor, motion));
                    result = true;
                } else {
                    J_S(WeakHashMap_remove(J_L(J_F(data->base.state)->linkMotion), actor));
                }
                continue;
            }
            J_VAR(GDLinkedGrid_Motion*, motion, J_X(WeakHashMap_get(J_L(J_F(data->base.state)->linkMotion), actor)));
            if (motion == nullptr) {
                continue;
            }
            if (J_X(java_string_equals(operation, "ForgetPath"))) {
                J_S(WeakHashMap_remove(J_L(J_F(data->base.state)->linkMotion), actor));
                result = true;
            } else if (J_X(J_X(J_X(J_X(java_string_equals(operation, "HasReachedNode")) && J_F(motion->atNode)) || J_X(J_X(java_string_equals(operation, "HasReachedDestination")) && J_X(({ void* c23_receiver = (void*) (motion); ((typeof(&GDLinkedGrid_Motion_arrived)) java_virtual_method(c23_receiver, "arrived", "arrived()", (void*) &GDLinkedGrid_Motion_arrived))(c23_receiver); })))) || J_X(J_X(java_string_equals(operation, "IsMoving")) && J_X(({ void* c23_receiver = (void*) (motion); ((typeof(&GDLinkedGrid_Motion_moving)) java_virtual_method(c23_receiver, "moving", "moving()", (void*) &GDLinkedGrid_Motion_moving))(c23_receiver); }))))) {
                result = true;
            }
        }
        return result;
}


// throws Exception
bool GDLinkedGrid_reach(GDInstruction* data, int32_t node, bool weighted) {
    GDLinkedGrid_staticInit();
        J_VAR(GDInstanceSelection*, matches, J_X(({ void* c23_receiver = (void*) (J_F(data->base.state)); ((typeof(&GDInstructionState_picks)) java_virtual_method(c23_receiver, "picks", "picks(int|)", (void*) &GDInstructionState_picks))(c23_receiver, node); })));
        J_S(({ void* c23_receiver = (void*) (matches); ((typeof(&GDInstanceSelection_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDInstanceSelection_reset))(c23_receiver); }));
        J_VAR(ArrayList*, candidates, J_X(ArrayList_new()));
        J_S(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collectScene)) java_virtual_method(c23_receiver, "collectScene", "collectScene(String|ArrayList|)", (void*) &GDInstructionOperands_collectScene))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); })), candidates); }));
        {
            J_VAR(void*, java_iterable_7, (void*) (candidates));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, layer, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (matches); ((typeof(&GDInstanceSelection_consider)) java_virtual_method(c23_receiver, "consider", "consider(GDGameLayer|)", (void*) &GDInstanceSelection_consider))(c23_receiver, layer); }));
            }
        }
        J_S(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); })), candidates); }));
        J_VAR(IdentityHashMap*, available, J_X(IdentityHashMap_new()));
        {
            J_VAR(void*, java_iterable_7, (void*) (candidates));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, layer, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                J_S(IdentityHashMap_put(available, layer, true));
            }
            }
        }
        J_VAR(ArrayList*, targets, J_X(ArrayList_new()));
        J_S(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); })), targets); }));
        if (J_X(J_X(ArrayList_isEmpty(targets)) || J_X(IdentityHashMap_isEmpty(available)))) {
            return false;
        }
        J_VAR(const char*, initial, J_X((weighted ? J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 3); }))); })) : "")));
        double limit = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, (weighted ? 4 : 3)); })));
        J_VAR(const char*, costClass, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, (weighted ? 5 : 4)); }))); })));
        double maxDepth = J_X(J_X((weighted ? J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 6); })) : J_X((Integer_staticInit(), Integer_MAX_VALUE)))));
        bool skipFirst = J_X(J_X(weighted && (J_X(J_X(java_string_equalsIgnoreCase("yes", J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 7); })))) || J_X(java_string_equalsIgnoreCase("true", J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 7); }))))))));
        J_VAR(const char*, path, J_X(java_concat("linktools_Cost.", costClass)));
        J_VAR(ArrayList*, open, J_X(ArrayList_new()));
        {
            J_VAR(void*, java_iterable_7, (void*) (targets));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, target, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(({ void* c23_receiver = (void*) (target); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                continue;
            }
            double start = J_X(J_X((J_X((initial[0] == '\0')) ? 0 : J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(c23_receiver, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(c23_receiver, J_F(target->gdObject), initial); })))));
            J_S(({ void* c23_receiver = (void*) (J_F(data->base.variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(target->gdObject), J_F(GDLinkedGrid_DISTANCE), J_X(JAVA_BOX(start))); }));
            J_S(GDLinkedGrid_enqueue(open, J_X(GDLinkedGrid_Node_new(target, start, 0))));
            }
        }
        bool found = false;
        while (J_X(!J_X(ArrayList_isEmpty(open)))) {
            J_VAR(GDLinkedGrid_Node*, current, J_X(ArrayList_remove(open, J_X(J_X(ArrayList_size(open)) - 1))));
            if (J_X(J_F(current->depth) >= maxDepth)) {
                continue;
            }
            J_VAR(BasicArrayList*, links, J_L(J_F(current->layer)->linkedGDGameLayerList));
            for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (links); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
                J_VAR(GDGameLayer*, next, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (links); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
                if (J_X(!J_X(IdentityHashMap_containsKey(available, next)))) {
                    continue;
                }
                if (J_X(J_X(!J_X((costClass[0] == '\0'))) && J_X(!J_X(({ void* c23_receiver = (void*) (J_F(data->base.variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, J_F(next->gdObject), path); }))))) {
                    continue;
                }
                double terrain = J_X(J_X((J_X((costClass[0] == '\0')) ? 1 : J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(c23_receiver, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(c23_receiver, J_F(next->gdObject), path); })))));
                double cost = (terrain == 0.0 || weighted ? terrain : 1);
                if (J_X(J_X(J_F(current->cost) + cost) > limit)) {
                    continue;
                }
                double sum = J_X(J_X((J_X(skipFirst && J_X(J_F(current->depth) == 0)) ? J_F(current->cost) : J_X(J_F(current->cost) + cost))));
                J_S(IdentityHashMap_remove(available, next));
                J_S(({ void* c23_receiver = (void*) (matches); ((typeof(&GDInstanceSelection_include)) java_virtual_method(c23_receiver, "include", "include(GDGameLayer|)", (void*) &GDInstanceSelection_include))(c23_receiver, next); }));
                found = true;
                J_S(({ void* c23_receiver = (void*) (J_F(data->base.variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(next->gdObject), J_F(GDLinkedGrid_DISTANCE), J_X(JAVA_BOX(sum))); }));
                J_S(GDLinkedGrid_enqueue(open, J_X(GDLinkedGrid_Node_new(next, sum, J_X(J_F(current->depth) + 1)))));
            }
        }
        return found;
}


// throws Exception
bool GDLinkedGrid_snap(GDInstruction* data) {
    GDLinkedGrid_staticInit();
        double width = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); })));
        double height = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 3); })));
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        double offsetX = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 4); })));
        double offsetY = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 5); })));
        J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))); ({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, jo1, J_F(data->base.selection)); }); }));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(data->base.selection)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, layer, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                continue;
            }
            double x = J_X(J_X((J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))) - offsetX)) / width));
            double y = J_X(J_X((J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))) - offsetY)) / height));
            int64_t col = J_X(J_X(JAVA_ROUND(2.0 * x)));
            int64_t row = J_X(J_X(JAVA_ROUND(2.0 * y)));
            if ((col + row) % 2LL != 0LL) {
                double dx = x - ((double) col) * 0.5;
                double dy = y - ((double) row) * 0.5;
                if (J_X(J_X(JAVA_ABS(dx)) > J_X(JAVA_ABS(dy)))) {
                    col += (dx > 0.0 ? 1 : -1);
                } else {
                    row += (dy > 0.0 ? 1 : -1);
                }
            }
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(offsetX + ((double) col) * 0.5 * width)))), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(offsetY + ((double) row) * 0.5 * height)))), J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }));
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
            }
        }
        return true;
}


// throws Exception
bool GDLinkedGrid_linkIsometric(GDInstruction* data) {
    GDLinkedGrid_staticInit();
        double width = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 3); })));
        double height = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 4); })));
        if (!(width > 0.0 && height > 0.0)) {
            return false;
        }
        bool diagonal = J_X(J_X(J_X(java_string_equalsIgnoreCase("yes", J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 5); })))) || J_X(java_string_equalsIgnoreCase("true", J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 5); }))))));
        J_VAR(ArrayList*, neighbors, J_X(ArrayList_new()));
        J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))); ({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, jo1, J_F(data->base.selection)); }); }));
        J_S(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); })), neighbors); }));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(data->base.selection)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, source, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(({ void* c23_receiver = (void*) (source); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                continue;
            }
            {
                J_VAR(void*, java_iterable_10, (void*) (neighbors));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDGameLayer*, neighbor, java_iterator_10 == nullptr ? J_F(((GDGameLayer**) java_iterable_10)[java_index_10]) : (GDGameLayer*) java_iterator_next(java_iterator_10));
                if (J_X(source == neighbor || J_X(({ void* c23_receiver = (void*) (neighbor); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                    continue;
                }
                double x = J_X(J_X(JAVA_ABS(J_X(J_X(({ void* c23_receiver = (void*) (J_F(source->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(neighbor->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))))));
                double y = J_X(J_X(JAVA_ABS(J_X(J_X(({ void* c23_receiver = (void*) (J_F(source->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(neighbor->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))))));
                if (J_X(J_X(GDLinkedGrid_inCell(x - width * 0.5, y - height * 0.5, width, height)) || (J_X(diagonal && (J_X(J_X(GDLinkedGrid_inCell(x - width, y, width, height)) || J_X(GDLinkedGrid_inCell(x, y - height, width, height)))))))) {
                    J_S(GDInstruction_link(source, neighbor));
                }
                }
            }
            }
        }
        return true;
}


static bool GDLinkedGrid_inCell(double x, double y, double width, double height) {
    GDLinkedGrid_staticInit();
        return J_X(J_X(J_X(J_X(J_X(JAVA_ABS(x)) / width) + J_X(J_X(JAVA_ABS(y)) / height)) < 0.5));
}


JAVA_REFS_OF(GDLinkedGrid_Node, nullptr, JAVA_FIELD_OFFSET(GDLinkedGrid_Node, layer), JAVA_FIELD_OFFSET(GDLinkedGrid_Node, cost), JAVA_FIELD_OFFSET(GDLinkedGrid_Node, depth), -1);

    

static void GDLinkedGrid_Node_staticInitBody(void) {
}

void GDLinkedGrid_Node_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDLinkedGrid$Node", GDLinkedGrid_Node_staticInitBody);
}

void GDLinkedGrid_Node_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDLinkedGrid_Node", nullptr);
    java_register_class_name("GDLinkedGrid_Node", "org.allbinary.game.canvas.GDLinkedGrid$Node");
    registered = true;
}

static void GDLinkedGrid_Node_initFields(GDLinkedGrid_Node* this) {
        
        
        
}
    

    void GDLinkedGrid_Node_init(GDLinkedGrid_Node* this, GDGameLayer* layer, double cost, int32_t depth) {
    GDLinkedGrid_Node_register();
    GDLinkedGrid_Node_staticInit();
        GDLinkedGrid_Node_initFields(this);
            J_S(J_SET(this->layer, layer));
            J_S(J_SET(this->cost, cost));
            J_S(J_SET(this->depth, depth));
    }

    GDLinkedGrid_Node* GDLinkedGrid_Node_new(GDGameLayer* layer, double cost, int32_t depth) {
        GDLinkedGrid_Node* this = JAVA_NEW(GDLinkedGrid_Node);
        GDLinkedGrid_Node_init(this, layer, cost, depth);
        return this;
    }


JAVA_REFS_OF(GDLinkedGrid_Motion, nullptr, JAVA_FIELD_OFFSET(GDLinkedGrid_Motion, path), JAVA_FIELD_OFFSET(GDLinkedGrid_Motion, next), JAVA_FIELD_OFFSET(GDLinkedGrid_Motion, x), JAVA_FIELD_OFFSET(GDLinkedGrid_Motion, y), JAVA_FIELD_OFFSET(GDLinkedGrid_Motion, speed), JAVA_FIELD_OFFSET(GDLinkedGrid_Motion, atNode), -1);

    
    
    
    

static void GDLinkedGrid_Motion_staticInitBody(void) {
}

void GDLinkedGrid_Motion_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDLinkedGrid$Motion", GDLinkedGrid_Motion_staticInitBody);
}

void GDLinkedGrid_Motion_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDLinkedGrid_Motion", nullptr);
    java_register_class_name("GDLinkedGrid_Motion", "org.allbinary.game.canvas.GDLinkedGrid$Motion");
    java_register_method("GDLinkedGrid_Motion", "<new>", (void*) GDLinkedGrid_Motion_new);
    java_register_method("GDLinkedGrid_Motion", "moving", (void*) GDLinkedGrid_Motion_moving);
    java_register_method("GDLinkedGrid_Motion", "moving()", (void*) GDLinkedGrid_Motion_moving);
    java_register_method("GDLinkedGrid_Motion", "moving@1", (void*) GDLinkedGrid_Motion_moving);
    java_register_method("GDLinkedGrid_Motion", "arrived", (void*) GDLinkedGrid_Motion_arrived);
    java_register_method("GDLinkedGrid_Motion", "arrived()", (void*) GDLinkedGrid_Motion_arrived);
    java_register_method("GDLinkedGrid_Motion", "arrived@1", (void*) GDLinkedGrid_Motion_arrived);
    java_register_method("GDLinkedGrid_Motion", "route", (void*) GDLinkedGrid_Motion_route);
    java_register_method("GDLinkedGrid_Motion", "route(GDInstruction|GDGameLayer|ArrayList|ArrayList|String|)", (void*) GDLinkedGrid_Motion_route);
    java_register_method("GDLinkedGrid_Motion", "route@6", (void*) GDLinkedGrid_Motion_route);
    java_register_method("GDLinkedGrid_Motion", "step", (void*) GDLinkedGrid_Motion_step);
    java_register_method("GDLinkedGrid_Motion", "step(GDGameLayer|long|double|double|boolean|double|double|)", (void*) GDLinkedGrid_Motion_step);
    java_register_method("GDLinkedGrid_Motion", "step@8", (void*) GDLinkedGrid_Motion_step);
    registered = true;
}

static void GDLinkedGrid_Motion_initFields(GDLinkedGrid_Motion* this) {
        J_S(J_SET(this->path, J_X(ArrayList_new())));
        
        
        
        
        
}

void GDLinkedGrid_Motion_init(GDLinkedGrid_Motion* this) {
    GDLinkedGrid_Motion_register();
    GDLinkedGrid_Motion_staticInit();
    GDLinkedGrid_Motion_initFields(this);
}

GDLinkedGrid_Motion* GDLinkedGrid_Motion_new(void) {
    GDLinkedGrid_Motion* this = JAVA_NEW(GDLinkedGrid_Motion);
    GDLinkedGrid_Motion_init(this);
    return this;
}
    

    bool GDLinkedGrid_Motion_moving(GDLinkedGrid_Motion* this) {
            return J_X(J_X(({ auto jo1 = J_X(J_F(this->next)); (bool) (jo1 < J_X(ArrayList_size(J_F(this->path)))); })));
    }
    

    bool GDLinkedGrid_Motion_arrived(GDLinkedGrid_Motion* this) {
            return J_X(J_X(J_F(this->atNode) && J_X(!J_X(((typeof(&GDLinkedGrid_Motion_moving)) java_virtual_method(this, "moving", "moving()", (void*) &GDLinkedGrid_Motion_moving))(this)))));
    }
    

    // throws Exception
    bool GDLinkedGrid_Motion_route(GDLinkedGrid_Motion* this, GDInstruction* data, GDGameLayer* actor, ArrayList* terrain, ArrayList* destinations, const char* costClass) {
            J_S(ArrayList_clear(J_F(this->path)));
            J_S(J_SET(this->next, 0));
            J_S(J_SET(this->atNode, false));
            J_S(J_SET(this->speed, 0.0));
            J_S(J_SET(this->x, ((double) J_X(({ void* c23_receiver = (void*) (J_F(actor->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })))));
            J_S(J_SET(this->y, ((double) J_X(({ void* c23_receiver = (void*) (J_F(actor->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })))));
            J_VAR(IdentityHashMap*, toward, J_X(IdentityHashMap_new()));
            J_VAR(IdentityHashMap*, available, J_X(IdentityHashMap_new()));
            {
                J_VAR(void*, java_iterable_9, (void*) (terrain));
                J_VAR(void*, java_iterator_9, java_is_array(java_iterable_9) ? nullptr : java_iterator_of(java_iterable_9));
                const int32_t java_length_9 = java_iterator_9 == nullptr ? java_array_length(java_iterable_9) : 0;
                for (int32_t java_index_9 = 0; java_iterator_9 == nullptr ? java_index_9 < java_length_9 : java_iterator_hasNext(java_iterator_9); java_index_9++) {
                    J_VAR(GDGameLayer*, cell, java_iterator_9 == nullptr ? J_F(((GDGameLayer**) java_iterable_9)[java_index_9]) : (GDGameLayer*) java_iterator_next(java_iterator_9));
                if (J_X(!J_X(({ void* c23_receiver = (void*) (cell); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                    J_S(IdentityHashMap_put(available, cell, true));
                }
                }
            }
            J_VAR(ArrayList*, open, J_X(ArrayList_new()));
            {
                J_VAR(void*, java_iterable_9, (void*) (destinations));
                J_VAR(void*, java_iterator_9, java_is_array(java_iterable_9) ? nullptr : java_iterator_of(java_iterable_9));
                const int32_t java_length_9 = java_iterator_9 == nullptr ? java_array_length(java_iterable_9) : 0;
                for (int32_t java_index_9 = 0; java_iterator_9 == nullptr ? java_index_9 < java_length_9 : java_iterator_hasNext(java_iterator_9); java_index_9++) {
                    J_VAR(GDGameLayer*, destination, java_iterator_9 == nullptr ? J_F(((GDGameLayer**) java_iterable_9)[java_index_9]) : (GDGameLayer*) java_iterator_next(java_iterator_9));
                if (J_X(!J_X(({ void* c23_receiver = (void*) (destination); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); })))) {
                    J_S(ArrayList_add(open, J_X(GDLinkedGrid_Node_new(destination, 0, 0))));
                    J_S(IdentityHashMap_remove(available, destination));
                }
                }
            }
            J_VAR(const char*, field, J_X(java_concat("linktools_Cost.", costClass)));
            while (J_X(J_X(!J_X(ArrayList_isEmpty(open))) && J_X(!J_X(IdentityHashMap_containsKey(toward, actor))))) {
                J_VAR(GDLinkedGrid_Node*, current, J_X(ArrayList_remove(open, J_X(J_X(ArrayList_size(open)) - 1))));
                J_VAR(BasicArrayList*, linked, J_L(J_F(current->layer)->linkedGDGameLayerList));
                for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (linked); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
                    J_VAR(GDGameLayer*, adjacent, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (linked); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
                    if (adjacent == actor) {
                        J_S(IdentityHashMap_put(toward, actor, J_F(current->layer)));
                        break;
                    }
                    if (J_X(J_X(IdentityHashMap_remove(available, adjacent)) == nullptr)) {
                        continue;
                    }
                    if (J_X(J_X(!J_X((costClass[0] == '\0'))) && J_X(!J_X(({ void* c23_receiver = (void*) (J_F(data->base.variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, J_F(adjacent->gdObject), field); }))))) {
                        continue;
                    }
                    double weight = J_X(J_X((J_X((costClass[0] == '\0')) ? 1 : J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_numericVariable)) java_virtual_method(c23_receiver, "numericVariable", "numericVariable(Any|String|)", (void*) &GDInstructionOperands_numericVariable))(c23_receiver, J_F(adjacent->gdObject), field); })))));
                    J_S(IdentityHashMap_put(toward, adjacent, J_F(current->layer)));
                    J_S(GDLinkedGrid_enqueue(open, J_X(GDLinkedGrid_Node_new(adjacent, J_X(J_F(current->cost) + weight), J_X(J_F(current->depth) + 1)))));
                }
            }
            J_VAR(GDGameLayer*, step, actor);
            while (J_X(IdentityHashMap_containsKey(toward, step))) {
                J_VAR(GDGameLayer*, destination, J_X(IdentityHashMap_get(toward, step)));
                if (J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(destination->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) != J_X(({ void* c23_receiver = (void*) (J_F(step->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))) || J_X(J_X(({ void* c23_receiver = (void*) (J_F(destination->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) != J_X(({ void* c23_receiver = (void*) (J_F(step->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))))) {
                    J_S(ArrayList_add(J_F(this->path), J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 2, (int32_t[]){ J_X(({ void* c23_receiver = (void*) (J_F(destination->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (J_F(destination->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) })))));
                }
                J_S(J_SETV(step, destination));
            }
            return J_X(J_X(((typeof(&GDLinkedGrid_Motion_moving)) java_virtual_method(this, "moving", "moving()", (void*) &GDLinkedGrid_Motion_moving))(this)));
    }
    

    // throws Exception
    void GDLinkedGrid_Motion_step(GDLinkedGrid_Motion* this, GDGameLayer* actor, int64_t millis, double acceleration, double maximum, bool rotate, double rotationSpeed, double offset) {
            if (J_X(!J_X(((typeof(&GDLinkedGrid_Motion_moving)) java_virtual_method(this, "moving", "moving()", (void*) &GDLinkedGrid_Motion_moving))(this)))) {
                return;
            }
            double dt = ((double) millis) / 1000.0;
            J_S(J_SET(this->speed, J_X(JAVA_MIN(maximum, J_X(J_F(this->speed) + acceleration * dt)))));
            J_VAR(int32_t*, target, J_X(ArrayList_get(J_F(this->path), J_F(this->next))));
            double dx = J_X(J_X(((double) J_F((*JAVA_AT(target, 0)))) - J_F(this->x)));
            double dy = J_X(J_X(((double) J_F((*JAVA_AT(target, 1)))) - J_F(this->y)));
            double remaining = J_X(J_X(hypot(dx, dy)));
            double travel = J_X(J_X(J_F(this->speed) * dt));
            J_S(J_SET(this->atNode, remaining <= travel));
            if (J_F(this->atNode)) {
                J_S(J_SET(this->x, ((double) J_F((*JAVA_AT(target, 0))))));
                J_S(J_SET(this->y, ((double) J_F((*JAVA_AT(target, 1))))));
                this->next++;
                if (J_X(!J_X(((typeof(&GDLinkedGrid_Motion_moving)) java_virtual_method(this, "moving", "moving()", (void*) &GDLinkedGrid_Motion_moving))(this)))) {
                    J_S(J_SET(this->speed, 0.0));
                }
            } else {
                this->x += dx * travel / remaining;
                this->y += dy * travel / remaining;
            }
            if (rotate) {
                double heading = J_X(J_X(J_X(((J_X(atan2(dy, dx))) * 180.0 / 3.14159265358979323846)) + offset));
                double angle = J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(actor->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))));
                double turn = J_X(J_X(java_math_IEEEremainder(heading - angle, 360)));
                double maxTurn = rotationSpeed * dt;
                J_S(({ void* c23_receiver = (void*) (J_F(actor->gdObject)); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_X((int16_t) JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(angle + J_X(JAVA_MAX(-maxTurn, J_X(JAVA_MIN(maxTurn, turn))))))))), actor); }));
            }
            J_S(({ auto jo1 = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(this->x)))))); auto jo2 = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(this->y)))))); ({ void* c23_receiver = (void*) (actor); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, jo1, jo2, J_X(({ void* c23_receiver = (void*) (actor); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }); }));
            J_S(({ void* c23_receiver = (void*) (actor); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
    }

