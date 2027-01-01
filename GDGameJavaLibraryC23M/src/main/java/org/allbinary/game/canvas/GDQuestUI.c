// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDQuestUI.h"
#include "javax/microedition/lcdui/Font.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif


typedef struct GDQuestUI_Task GDQuestUI_Task;
struct GDQuestUI_Task {
    const char* title;
    int32_t target;
    int32_t reward;
    int32_t progress;
    bool claimed;
};
extern const JavaRefs GDQuestUI_Task_refs;


GDQuestUI_Task* GDQuestUI_Task_new(const char* title, int32_t target, int32_t reward);
    
void GDQuestUI_Task_init(GDQuestUI_Task* this, const char* title, int32_t target, int32_t reward);
#define GDQuestUI_Task_new3 GDQuestUI_Task_new
#define GDQuestUI_Task_init3 GDQuestUI_Task_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDQuestUI_Task_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDQuestUI_Task_register(void);

    
typedef struct GDQuestUI_Item GDQuestUI_Item;
struct GDQuestUI_Item {
    const char* name;
    bool consumable;
    int32_t count;
    bool equipped;
};
extern const JavaRefs GDQuestUI_Item_refs;


GDQuestUI_Item* GDQuestUI_Item_new(const char* name, bool consumable);
    
void GDQuestUI_Item_init(GDQuestUI_Item* this, const char* name, bool consumable);
#define GDQuestUI_Item_new2 GDQuestUI_Item_new
#define GDQuestUI_Item_init2 GDQuestUI_Item_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDQuestUI_Item_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDQuestUI_Item_register(void);

    
    GDQuestUI_Panel* GDQuestUI_Panel_EMPTY;
    
    
static void GDQuestUI_Panel_show(GDQuestUI_Panel* this, GDInstructionState* state, bool open);
    
static void GDQuestUI_Panel_input(GDQuestUI_Panel* this, GDInstruction* data, GDGameLayer* layer);
    
static bool GDQuestUI_Panel_process(GDQuestUI_Panel* this, GDInstruction* data, GDGameLayer* layer, const char* op);
    
JAVA_REFS_OF(GDQuestUI, nullptr, JAVA_FIELD_OFFSET(GDQuestUI, items), JAVA_FIELD_OFFSET(GDQuestUI, enabled), -1);




static void GDQuestUI_quantity(GDQuestUI* this, GDInstruction* data, const char* inventory, const char* id, int32_t count);


static void GDQuestUI_staticInitBody(void) {
}

void GDQuestUI_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDQuestUI", GDQuestUI_staticInitBody);
}

void GDQuestUI_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDQuestUI", nullptr);
    java_register_class_name("GDQuestUI", "org.allbinary.game.canvas.GDQuestUI");
    java_register_method("GDQuestUI", "<new>", (void*) GDQuestUI_new);
    java_register_method("GDQuestUI", "panel", (void*) GDQuestUI_panel);
    java_register_method("GDQuestUI", "panel(String|String|String|int|int|)", (void*) GDQuestUI_panel);
    java_register_method("GDQuestUI", "panel@6", (void*) GDQuestUI_panel);
    java_register_method("GDQuestUI", "reset", (void*) GDQuestUI_reset);
    java_register_method("GDQuestUI", "reset()", (void*) GDQuestUI_reset);
    java_register_method("GDQuestUI", "reset@1", (void*) GDQuestUI_reset);
    java_register_method("GDQuestUI", "quantity", (void*) GDQuestUI_quantity);
    java_register_method("GDQuestUI", "quantity(GDInstruction|String|String|int|)", (void*) GDQuestUI_quantity);
    java_register_method("GDQuestUI", "quantity@5", (void*) GDQuestUI_quantity);
    java_register_method("GDQuestUI", "process", (void*) GDQuestUI_process);
    java_register_method("GDQuestUI", "process(GDInstruction|String|)", (void*) GDQuestUI_process);
    java_register_method("GDQuestUI", "process@3", (void*) GDQuestUI_process);
    registered = true;
}

static void GDQuestUI_initFields(GDQuestUI* this) {
    J_S(J_SET(this->items, J_X(LinkedHashMap_new())));
    
}

void GDQuestUI_init(GDQuestUI* this) {
    GDQuestUI_register();
    GDQuestUI_staticInit();
    GDQuestUI_initFields(this);
}

GDQuestUI* GDQuestUI_new(void) {
    GDQuestUI* this = JAVA_NEW(GDQuestUI);
    GDQuestUI_init(this);
    return this;
}


GDQuestUI_Panel* GDQuestUI_panel(GDQuestUI* this, const char* type, const char* title, const char* inventory, int32_t w, int32_t h) {
        J_S(J_SET(this->enabled, true));
        return J_X(J_X(GDQuestUI_Panel_new(this, type, title, inventory, w, h)));
}


void GDQuestUI_reset(GDQuestUI* this) {
        J_S(LinkedHashMap_clear(J_F(this->items)));
        J_S(J_SET(this->enabled, false));
}


// throws Exception
static void GDQuestUI_quantity(GDQuestUI* this, GDInstruction* data, const char* inventory, const char* id, int32_t count) {
        if (J_X(!J_X(HashMap_containsKey(J_F(this->items), id)))) {
            J_S(HashMap_put(J_F(this->items), id, J_X(GDQuestUI_Item_new(id, false))));
        }
        int32_t total = J_X(J_X(JAVA_MAX(0, count)));
        J_S(J_SET((J_X(((GDQuestUI_Item*) J_X(LinkedHashMap_get(J_F(this->items), id)))))->count, total));
        J_S(({ void* c23_receiver = (void*) (J_F(data->base.variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(data->base.scene), J_X(java_concat(J_X(java_concat(J_X(java_concat(J_X(java_concat("Inventories.", inventory)), ".")), id)), ".Count")), J_X(JAVA_BOX(total))); }));
}


// throws Exception
bool GDQuestUI_process(GDQuestUI* this, GDInstruction* data, const char* instruction) {
        if (J_X(java_string_equals("InventoryUI::DefineItem", instruction))) {
            J_S(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))); }))); HashMap_put(J_F(this->items), jo1, J_X(({ GDQuestUI_Item_staticInit(); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); }))); }))); GDQuestUI_Item_new(jo2, J_X(((bool) (java_string_equals("Consumable", J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 5); }))); }))))))); }))); }));
            return true;
        }
        if (J_X(java_string_equals("Inventories::SetItemCount", instruction))) {
            J_S(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 3); }))); }))); auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 4); }))); }))); GDQuestUI_quantity(this, data, jo3, jo4, J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); }))))); }));
            return true;
        }
        if (J_X(J_X(java_string_equals("InventoryUI::AddItems", instruction)) || J_X(java_string_equals("Inventories::RemoveItem", instruction)))) {
            J_VAR(const char*, id, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); }))); })));
            int32_t current = J_X(J_X((J_X(HashMap_containsKey(J_F(this->items), id)) ? J_L((J_X(((GDQuestUI_Item*) J_X(LinkedHashMap_get(J_F(this->items), id)))))->count) : 0)));
            J_S(({ auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))); }))); GDQuestUI_quantity(this, data, jo5, id, J_X(current + (J_X((J_X(java_string_endsWith(instruction, "RemoveItem")) ? -1 : J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 3); }))))))))); }));
            return true;
        }
        if (J_X(java_string_equals("Inventories::SetIsItemEquipped", instruction))) {
            J_VAR(GDQuestUI_Item*, item, J_X(LinkedHashMap_get(J_F(this->items), J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); }))); })))));
            if (item == nullptr) {
                return false;
            }
            J_S(J_SET(item->equipped, J_X(java_string_equalsIgnoreCase("yes", J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 3); }))))));
            return true;
        }
        J_S(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))); ({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, jo6, J_F(data->base.selection)); }); }));
        bool accepted = false;
        J_VAR(const char*, operation, J_X(java_substring_from(instruction, J_X(J_X(java_string_lastIndexOf(instruction, "::")) + 2))));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(data->base.selection)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDGameLayer*, layer, java_iterator_7 == nullptr ? J_F(((GDGameLayer**) java_iterable_7)[java_index_7]) : (GDGameLayer*) java_iterator_next(java_iterator_7));
            if (J_X(J_F(layer->questPanel) != J_LS(GDQuestUI_Panel_staticInit(), GDQuestUI_Panel_EMPTY))) {
                J_S(accepted |= J_X(GDQuestUI_Panel_process(JAVA_RECEIVER(J_F(layer->questPanel)), data, layer, operation)));
            }
            }
        }
        return accepted;
}


JAVA_REFS_OF(GDQuestUI_Task, nullptr, JAVA_FIELD_OFFSET(GDQuestUI_Task, title), JAVA_FIELD_OFFSET(GDQuestUI_Task, target), JAVA_FIELD_OFFSET(GDQuestUI_Task, reward), JAVA_FIELD_OFFSET(GDQuestUI_Task, progress), JAVA_FIELD_OFFSET(GDQuestUI_Task, claimed), -1);

    

static void GDQuestUI_Task_staticInitBody(void) {
}

void GDQuestUI_Task_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDQuestUI$Task", GDQuestUI_Task_staticInitBody);
}

void GDQuestUI_Task_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDQuestUI_Task", nullptr);
    java_register_class_name("GDQuestUI_Task", "org.allbinary.game.canvas.GDQuestUI$Task");
    registered = true;
}

static void GDQuestUI_Task_initFields(GDQuestUI_Task* this) {
        
        
        
        
        
}
    

    void GDQuestUI_Task_init(GDQuestUI_Task* this, const char* title, int32_t target, int32_t reward) {
    GDQuestUI_Task_register();
    GDQuestUI_Task_staticInit();
        GDQuestUI_Task_initFields(this);
            J_S(J_SET(this->title, title));
            J_S(J_SET(this->target, J_X(JAVA_MAX(1, target))));
            J_S(J_SET(this->reward, reward));
    }

    GDQuestUI_Task* GDQuestUI_Task_new(const char* title, int32_t target, int32_t reward) {
        GDQuestUI_Task* this = JAVA_NEW(GDQuestUI_Task);
        GDQuestUI_Task_init(this, title, target, reward);
        return this;
    }


JAVA_REFS_OF(GDQuestUI_Item, nullptr, JAVA_FIELD_OFFSET(GDQuestUI_Item, name), JAVA_FIELD_OFFSET(GDQuestUI_Item, consumable), JAVA_FIELD_OFFSET(GDQuestUI_Item, count), JAVA_FIELD_OFFSET(GDQuestUI_Item, equipped), -1);

    

static void GDQuestUI_Item_staticInitBody(void) {
}

void GDQuestUI_Item_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDQuestUI$Item", GDQuestUI_Item_staticInitBody);
}

void GDQuestUI_Item_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDQuestUI_Item", nullptr);
    java_register_class_name("GDQuestUI_Item", "org.allbinary.game.canvas.GDQuestUI$Item");
    registered = true;
}

static void GDQuestUI_Item_initFields(GDQuestUI_Item* this) {
        
        
        
        
}
    

    void GDQuestUI_Item_init(GDQuestUI_Item* this, const char* name, bool consumable) {
    GDQuestUI_Item_register();
    GDQuestUI_Item_staticInit();
        GDQuestUI_Item_initFields(this);
            J_S(J_SET(this->name, name));
            J_S(J_SET(this->consumable, consumable));
    }

    GDQuestUI_Item* GDQuestUI_Item_new(const char* name, bool consumable) {
        GDQuestUI_Item* this = JAVA_NEW(GDQuestUI_Item);
        GDQuestUI_Item_init(this, name, consumable);
        return this;
    }


JAVA_REFS_OF(GDQuestUI_Panel, nullptr, JAVA_FIELD_OFFSET(GDQuestUI_Panel, ui), JAVA_FIELD_OFFSET(GDQuestUI_Panel, type), JAVA_FIELD_OFFSET(GDQuestUI_Panel, title), JAVA_FIELD_OFFSET(GDQuestUI_Panel, inventory), JAVA_FIELD_OFFSET(GDQuestUI_Panel, width), JAVA_FIELD_OFFSET(GDQuestUI_Panel, height), JAVA_FIELD_OFFSET(GDQuestUI_Panel, tasks), JAVA_FIELD_OFFSET(GDQuestUI_Panel, opened), JAVA_FIELD_OFFSET(GDQuestUI_Panel, interactive), JAVA_FIELD_OFFSET(GDQuestUI_Panel, closed), JAVA_FIELD_OFFSET(GDQuestUI_Panel, used), JAVA_FIELD_OFFSET(GDQuestUI_Panel, claimed), JAVA_FIELD_OFFSET(GDQuestUI_Panel, sampled), JAVA_FIELD_OFFSET(GDQuestUI_Panel, banner), JAVA_FIELD_OFFSET(GDQuestUI_Panel, until), JAVA_FIELD_OFFSET(GDQuestUI_Panel, previousScale), JAVA_FIELD_OFFSET(GDQuestUI_Panel, markerX), JAVA_FIELD_OFFSET(GDQuestUI_Panel, markerY), JAVA_FIELD_OFFSET(GDQuestUI_Panel, pointing), -1);

    
    
static void GDQuestUI_Panel_show(GDQuestUI_Panel* this, GDInstructionState* state, bool open);
    
static void GDQuestUI_Panel_input(GDQuestUI_Panel* this, GDInstruction* data, GDGameLayer* layer);
    
static bool GDQuestUI_Panel_process(GDQuestUI_Panel* this, GDInstruction* data, GDGameLayer* layer, const char* op);
    

static void GDQuestUI_Panel_staticInitBody(void) {
    J_S(J_SET(GDQuestUI_Panel_EMPTY, J_X(GDQuestUI_Panel_new(J_X(GDQuestUI_new()), "", "", "", 0, 0))));
}

void GDQuestUI_Panel_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDQuestUI$Panel", GDQuestUI_Panel_staticInitBody);
}

void GDQuestUI_Panel_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDQuestUI_Panel", nullptr);
    java_register_class_name("GDQuestUI_Panel", "org.allbinary.game.canvas.GDQuestUI$Panel");
    java_register_method("GDQuestUI_Panel", "show", (void*) GDQuestUI_Panel_show);
    java_register_method("GDQuestUI_Panel", "show(GDInstructionState|boolean|)", (void*) GDQuestUI_Panel_show);
    java_register_method("GDQuestUI_Panel", "show@3", (void*) GDQuestUI_Panel_show);
    java_register_method("GDQuestUI_Panel", "input", (void*) GDQuestUI_Panel_input);
    java_register_method("GDQuestUI_Panel", "input(GDInstruction|GDGameLayer|)", (void*) GDQuestUI_Panel_input);
    java_register_method("GDQuestUI_Panel", "input@3", (void*) GDQuestUI_Panel_input);
    java_register_method("GDQuestUI_Panel", "process", (void*) GDQuestUI_Panel_process);
    java_register_method("GDQuestUI_Panel", "process(GDInstruction|GDGameLayer|String|)", (void*) GDQuestUI_Panel_process);
    java_register_method("GDQuestUI_Panel", "process@4", (void*) GDQuestUI_Panel_process);
    java_register_method("GDQuestUI_Panel", "paint", (void*) GDQuestUI_Panel_paint);
    java_register_method("GDQuestUI_Panel", "paint(Graphics|int|int|)", (void*) GDQuestUI_Panel_paint);
    java_register_method("GDQuestUI_Panel", "paint@4", (void*) GDQuestUI_Panel_paint);
    registered = true;
}

static void GDQuestUI_Panel_initFields(GDQuestUI_Panel* this) {
        
        
        
        
        
        
        J_S(J_SET(this->tasks, J_X(LinkedHashMap_new())));
        
        J_S(J_SET(this->interactive, true));
        J_S(J_SET(this->closed, ((int64_t) (-1))));
        J_S(J_SET(this->used, ((int64_t) (-1))));
        J_S(J_SET(this->claimed, ((int64_t) (-1))));
        J_S(J_SET(this->sampled, ((int64_t) (-1))));
        J_S(J_SET(this->banner, ""));
        
        J_S(J_SET(this->previousScale, 1.0));
        
        
        
}
    

    void GDQuestUI_Panel_init(GDQuestUI_Panel* this, GDQuestUI* ui, const char* type, const char* title, const char* inventory, int32_t width, int32_t height) {
    GDQuestUI_Panel_register();
    GDQuestUI_Panel_staticInit();
        GDQuestUI_Panel_initFields(this);
            J_S(J_SET(this->ui, ui));
            J_S(J_SET(this->type, type));
            J_S(J_SET(this->title, title));
            J_S(J_SET(this->inventory, inventory));
            J_S(J_SET(this->width, width));
            J_S(J_SET(this->height, height));
    }

    GDQuestUI_Panel* GDQuestUI_Panel_new(GDQuestUI* ui, const char* type, const char* title, const char* inventory, int32_t width, int32_t height) {
        GDQuestUI_Panel* this = JAVA_NEW(GDQuestUI_Panel);
        GDQuestUI_Panel_init(this, ui, type, title, inventory, width, height);
        return this;
    }
    

    static void GDQuestUI_Panel_show(GDQuestUI_Panel* this, GDInstructionState* state, bool open) {
            if (J_X(J_F(this->opened) == open)) {
                return;
            }
            if (J_X(java_string_equals("PauseDialog", J_F(this->type)))) {
                if (open) {
                    J_S(J_SET(this->previousScale, J_F(state->timeScale)));
                }
                J_S(J_SET(state->timeScale, J_X((open ? 0 : J_F(this->previousScale)))));
            }
            J_S(J_SET(this->opened, open));
            if (!open) {
                J_S(J_SET(this->closed, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
            }
    }
    

    // throws Exception
    static void GDQuestUI_Panel_input(GDQuestUI_Panel* this, GDInstruction* data, GDGameLayer* layer) {
            J_VAR(GDInstructionState*, state, J_F(data->base.state));
            int64_t frame = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); })));
            if (J_X(frame == J_F(this->sampled))) {
                return;
            }
            J_S(J_SET(this->sampled, frame));
            if (J_X(J_X(J_F(this->opened) && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Escape"); }))) && J_X(!J_X(java_string_equals("PauseDialog", J_F(this->type)))))) {
                J_S(GDQuestUI_Panel_show(this, state, false));
            }
            if (J_X(J_X(!J_F(this->opened)) && J_X(!J_X(java_string_equals("InventoryBar", J_F(this->type)))))) {
                return;
            }
            if (J_X(java_string_equals("MissionsDialog", J_F(this->type)))) {
                int32_t row = 0;
                {
                    J_VAR(void*, java_iterable_12, (void*) (J_X(LinkedHashMap_values(J_F(this->tasks)))));
                    J_VAR(void*, java_iterator_12, java_is_array(java_iterable_12) ? nullptr : java_iterator_of(java_iterable_12));
                    const int32_t java_length_12 = java_iterator_12 == nullptr ? java_array_length(java_iterable_12) : 0;
                    for (int32_t java_index_12 = 0; java_iterator_12 == nullptr ? java_index_12 < java_length_12 : java_iterator_hasNext(java_iterator_12); java_index_12++) {
                        J_VAR(GDQuestUI_Task*, task, java_iterator_12 == nullptr ? J_F(((GDQuestUI_Task**) java_iterable_12)[java_index_12]) : (GDQuestUI_Task*) java_iterator_next(java_iterator_12));
                    if (J_X(J_X(J_X(!J_F(task->claimed)) && J_X(J_F(task->progress) >= J_F(task->target))) && J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_titleHit)) java_virtual_method(c23_receiver, "titleHit", "titleHit(GDGameLayer|int[]|)", (void*) &GDInstructionState_titleHit))(c23_receiver, layer, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 6, (int32_t[]){ J_F(this->width), J_F(this->height), 12, 54 + row * 44, J_X(J_F(this->width) - 24), 40 })))); })) == 0))) {
                        J_S(J_SET(this->claimed, frame));
                        J_S(J_SET(task->claimed, true));
                        J_S(({ void* c23_receiver = (void*) (J_F(data->base.variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(layer->gdObject), "ClaimedAmount", J_X(JAVA_BOX(J_F(task->reward)))); }));
                    }
                    row++;
                    }
                }
            } else if (J_X(java_string_equals("PauseDialog", J_F(this->type)))) {
                if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_titleHit)) java_virtual_method(c23_receiver, "titleHit", "titleHit(GDGameLayer|int[]|)", (void*) &GDInstructionState_titleHit))(c23_receiver, layer, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 6, (int32_t[]){ J_F(this->width), J_F(this->height), 0, 50, J_F(this->width), J_X(J_F(this->height) - 50) })))); })) == 0)) {
                    J_S(GDQuestUI_Panel_show(this, state, false));
                }
            } else if (J_F(this->interactive)) {
                int32_t slot = 0;
                {
                    J_VAR(void*, java_iterable_14, (void*) (J_X(LinkedHashMap_keySet(J_L(J_F(this->ui)->items)))));
                    J_VAR(void*, java_iterator_14, java_is_array(java_iterable_14) ? nullptr : java_iterator_of(java_iterable_14));
                    const int32_t java_length_14 = java_iterator_14 == nullptr ? java_array_length(java_iterable_14) : 0;
                    for (int32_t java_index_14 = 0; java_iterator_14 == nullptr ? java_index_14 < java_length_14 : java_iterator_hasNext(java_iterator_14); java_index_14++) {
                        J_VAR(const char*, key, java_iterator_14 == nullptr ? J_F(((const char**) java_iterable_14)[java_index_14]) : (const char*) java_iterator_next(java_iterator_14));
                    J_VAR(GDQuestUI_Item*, item, J_X(LinkedHashMap_get(J_L(J_F(this->ui)->items), key)));
                    if (J_X(J_F(item->count) < 1)) {
                        continue;
                    }
                    bool bar = J_X(J_X(java_string_equals("InventoryBar", J_F(this->type))));
                    int32_t x = (bar ? slot * 84 : 12);
                    int32_t y = (bar ? 8 : 54 + slot * 44);
                    int32_t w = J_X(J_X((bar ? 80 : J_X(J_F(this->width) - 24))));
                    if (J_X(J_F(item->consumable) && (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, J_X(java_concat("Num", java_string_of((slot + 1))))); })) || J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_titleHit)) java_virtual_method(c23_receiver, "titleHit", "titleHit(GDGameLayer|int[]|)", (void*) &GDInstructionState_titleHit))(c23_receiver, layer, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 6, (int32_t[]){ J_F(this->width), J_F(this->height), x, y, w, (bar ? 88 : 40) })))); })) == 0))))) {
                        J_S(GDQuestUI_quantity(JAVA_RECEIVER(J_F(this->ui)), data, J_F(this->inventory), key, J_X(J_F(item->count) - 1)));
                        J_S(J_SET(this->used, frame));
                        break;
                    }
                    slot++;
                    }
                }
            }
    }
    

    // throws Exception
    static bool GDQuestUI_Panel_process(GDQuestUI_Panel* this, GDInstruction* data, GDGameLayer* layer, const char* op) {
            J_VAR(GDInstructionState*, state, J_F(data->base.state));
            J_S(GDQuestUI_Panel_input(this, data, layer));
            {
                J_VAR(const char*, c23Text1, op);
                { J_VAR0(GDQuestUI_Task*, task); J_VAR0(ArrayList*, targets); switch (J_X((J_X(java_string_equals(c23Text1, "IsOpen")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "WasClosed")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "WasItemUsed")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "WasRewardClaimed")) ? 3 : J_X((J_X(java_string_equals(c23Text1, "Toggle")) ? 4 : J_X((J_X(java_string_equals(c23Text1, "Open")) ? 5 : J_X((J_X(java_string_equals(c23Text1, "Close")) ? 6 : J_X((J_X(java_string_equals(c23Text1, "SetInteractive")) ? 7 : J_X((J_X(java_string_equals(c23Text1, "StartMission")) ? 8 : J_X((J_X(java_string_equals(c23Text1, "CompleteMission")) ? 9 : J_X((J_X(java_string_equals(c23Text1, "AddMission")) ? 10 : J_X((J_X(java_string_equals(c23Text1, "AddObjective")) ? 11 : J_X((J_X(java_string_equals(c23Text1, "AddObjectiveProgress")) ? 12 : J_X((J_X(java_string_equals(c23Text1, "CompleteObjective")) ? 13 : J_X((J_X(java_string_equals(c23Text1, "SetMissionProgress")) ? 14 : J_X((J_X(java_string_equals(c23Text1, "AddMissionProgress")) ? 15 : J_X((J_X(java_string_equals(c23Text1, "PointToObject")) ? 16 : J_X((J_X(java_string_equals(c23Text1, "ClearTarget")) ? 17 : -1))))))))))))))))))))))))))))))))))))) {
                    case 0:
                        return J_X(J_F(this->opened));
                    case 1:
                        return J_X(J_X(J_F(this->closed) == J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
                    case 2:
                        return J_X(J_X(J_F(this->used) == J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
                    case 3:
                        return J_X(J_X(J_F(this->claimed) == J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
                    case 4:
                        J_S(GDQuestUI_Panel_show(this, state, J_X(((bool) ((bool) (!J_F(this->opened)))))));
                        break;
                    case 5:
                        J_S(GDQuestUI_Panel_show(this, state, true));
                        break;
                    case 6:
                        J_S(GDQuestUI_Panel_show(this, state, false));
                        break;
                    case 7:
                        J_S(J_SET(this->interactive, J_X(java_string_equalsIgnoreCase("yes", J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))))));
                        break;
                    case 8:
                        J_S(J_SET(this->banner, J_X(({ auto jo1 = J_X(J_X(java_concat(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))); })), "  -  "))); java_concat(jo1, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); }))); }))); }))));
                        J_S(J_SET(this->until, J_X(J_X(java_current_time_millis()) + 4000LL)));
                        break;
                    case 9:
                        J_S(J_SET(this->banner, "Mission complete!"));
                        J_S(J_SET(this->until, J_X(J_X(java_current_time_millis()) + 4000LL)));
                        break;
                    case 10:
                    case 11:
                        bool mission = J_X(J_X(java_string_equals(op, "AddMission")));
                        J_S(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))); }))); HashMap_put(J_F(this->tasks), jo2, J_X(({ GDQuestUI_Task_staticInit(); auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); }))); }))); auto jo4 = J_X(J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, (mission ? 4 : 3)); }))))); GDQuestUI_Task_new(jo3, jo4, J_X((mission ? J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 5); })))) : 0))); }))); }));
                        break;
                    case 12:
                    case 13:
                    case 14:
                    case 15:
                        J_S(J_SETV(task, J_X(LinkedHashMap_get(J_F(this->tasks), J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))); }))))));
                        if (task == nullptr) {
                            return false;
                        }
                        if (J_X(java_string_equals(op, "CompleteObjective"))) {
                            J_S(J_SET(task->progress, J_F(task->target)));
                        } else if (J_X(java_string_equals(op, "SetMissionProgress"))) {
                            J_S(J_SET(task->progress, J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); }))))));
                        } else {
                            J_S(({ auto jold = J_L(task->progress); task->progress = (typeof_unqual(task->progress)) (jold + (J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 2); })))))); }));
                        }
                        break;
                    case 16:
                        J_S(J_SETV(targets, J_X(ArrayList_new())));
                        J_S(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstructionOperands_collect)) java_virtual_method(c23_receiver, "collect", "collect(String|ArrayList|)", (void*) &GDInstructionOperands_collect))(c23_receiver, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 2); })), targets); }));
                        J_S(J_SET(this->pointing, J_X(!J_X(ArrayList_isEmpty(targets)))));
                        if (J_F(this->pointing)) {
                            J_S(J_SET(this->markerX, J_X(({ void* c23_receiver = (void*) (J_L((J_X(((GDGameLayer*) J_X(ArrayList_get(targets, 0)))))->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); }))));
                            J_S(J_SET(this->markerY, J_X(J_X(({ void* c23_receiver = (void*) (J_L((J_X(((GDGameLayer*) J_X(ArrayList_get(targets, 0)))))->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) - 16)));
                        }
                        break;
                    case 17:
                        J_S(J_SET(this->pointing, false));
                        break;
                    default:
                        return false;
                } }
            }
            return true;
    }
    

    void GDQuestUI_Panel_paint(GDQuestUI_Panel* this, Graphics* graphics, int32_t x, int32_t y) {
            if (J_X(J_X(java_string_endsWith(J_F(this->type), "Dialog")) && J_X(!J_F(this->opened)))) {
                return;
            }
            J_VAR(Font*, oldFont, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); })));
            int32_t oldColor = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
            {
            JAVA_TRY_BEGIN(jtry1);
            volatile int32_t jexit1 = 0;
            if (setjmp(jtry1.jumpBuffer) == 0) {
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), 16))); }));
                if (J_X(java_string_equals(J_F(this->type), "ObjectiveMarker"))) {
                    if (J_F(this->pointing)) {
                        J_S(GDSettingsDialog_center(graphics, "V", J_F(this->markerX), J_F(this->markerY)));
                    }
                    { jexit1 = 1; goto jfinally1; }
                }
                if (J_X(java_string_equals(J_F(this->type), "MissionBanner"))) {
                    if (J_X(({ auto jo1 = J_X(J_X(java_current_time_millis())); (bool) (jo1 < J_F(this->until)); }))) {
                        J_S(GDSettingsDialog_box(graphics, x, y, J_F(this->width), 46, 0x263e5b));
                        J_S(GDSettingsDialog_center(graphics, J_F(this->banner), J_X(x + J_X(J_F(this->width) / 2)), y + 23));
                    }
                    { jexit1 = 1; goto jfinally1; }
                }
                J_S(GDSettingsDialog_box(graphics, x, y, J_F(this->width), J_F(this->height), 0x162840));
                J_S(GDSettingsDialog_center(graphics, J_F(this->title), J_X(x + J_X(J_F(this->width) / 2)), y + 18));
                if (J_X(java_string_equals(J_F(this->type), "PauseDialog"))) {
                    J_S(GDSettingsDialog_center(graphics, "Resume", J_X(x + J_X(J_F(this->width) / 2)), J_X(y + J_X(J_F(this->height) / 2))));
                } else if (J_X(java_string_startsWith(J_F(this->type), "Inventory"))) {
                    int32_t slot = 0;
                    {
                        J_VAR(void*, java_iterable_16, (void*) (J_X(LinkedHashMap_values(J_L(J_F(this->ui)->items)))));
                        J_VAR(void*, java_iterator_16, java_is_array(java_iterable_16) ? nullptr : java_iterator_of(java_iterable_16));
                        const int32_t java_length_16 = java_iterator_16 == nullptr ? java_array_length(java_iterable_16) : 0;
                        for (int32_t java_index_16 = 0; java_iterator_16 == nullptr ? java_index_16 < java_length_16 : java_iterator_hasNext(java_iterator_16); java_index_16++) {
                            J_VAR(GDQuestUI_Item*, item, java_iterator_16 == nullptr ? J_F(((GDQuestUI_Item**) java_iterable_16)[java_index_16]) : (GDQuestUI_Item*) java_iterator_next(java_iterator_16));
                        if (J_X(J_F(item->count) < 1)) {
                            continue;
                        }
                        bool bar = J_X(J_X(java_string_equals(J_F(this->type), "InventoryBar")));
                        int32_t left = (bar ? x + slot * 84 + 2 : x + 12);
                        int32_t top = (bar ? y + 10 : y + 54 + slot * 44);
                        int32_t w = J_X(J_X((bar ? 80 : J_X(J_F(this->width) - 24))));
                        J_S(GDSettingsDialog_box(graphics, left, top, w, (bar ? 86 : 40), J_X((J_F(item->equipped) ? 0x236e72 : 0x34516c))));
                        J_S(GDSettingsDialog_center(graphics, J_F(item->name), left + w / 2, top + ((bar ? 26 : 20))));
                        if (bar) {
                            J_S(GDSettingsDialog_center(graphics, J_X(java_concat("x", java_string_of(J_F(item->count)))), left + w / 2, top + 60));
                        }
                        slot++;
                        }
                    }
                } else {
                    int32_t row = 0;
                    {
                        J_VAR(void*, java_iterable_16, (void*) (J_X(LinkedHashMap_values(J_F(this->tasks)))));
                        J_VAR(void*, java_iterator_16, java_is_array(java_iterable_16) ? nullptr : java_iterator_of(java_iterable_16));
                        const int32_t java_length_16 = java_iterator_16 == nullptr ? java_array_length(java_iterable_16) : 0;
                        for (int32_t java_index_16 = 0; java_iterator_16 == nullptr ? java_index_16 < java_length_16 : java_iterator_hasNext(java_iterator_16); java_index_16++) {
                            J_VAR(GDQuestUI_Task*, task, java_iterator_16 == nullptr ? J_F(((GDQuestUI_Task**) java_iterable_16)[java_index_16]) : (GDQuestUI_Task*) java_iterator_next(java_iterator_16));
                        J_VAR(const char*, progress, J_X(java_concat(J_X(java_concat(java_string_of(J_X(JAVA_MIN(J_F(task->progress), J_F(task->target)))), " / ")), java_string_of(J_F(task->target)))));
                        bool done = J_X(J_X(J_F(task->progress) >= J_F(task->target)));
                        bool claim = J_X(J_X(J_X(J_X(!J_F(task->claimed)) && done) && J_X(J_F(task->reward) > 0)));
                        J_S(GDSettingsDialog_text(graphics, J_X(java_concat(J_X(java_concat(J_F(task->title), "   ")), (J_X((claim ? J_X(java_concat("Claim ", java_string_of(J_F(task->reward)))) : progress))))), x + 15, J_X(y + (J_X((J_F(this->opened) ? 74 + 44 * row : 45 + 25 * row)))), (done ? 0x8ce6aa : 0xe4edf4)));
                        row++;
                        }
                    }
                }
            }
            jfinally1:
            java_try_leave(&jtry1);
            {
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, oldFont); }));
                J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, oldColor); }));
            }
            java_try_rethrow(&jtry1);
            if (jexit1 == 1) { return; }
            }
    }

