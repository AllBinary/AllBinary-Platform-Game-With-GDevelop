// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#include "javax/microedition/lcdui/Font.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h"
#include "org/json/me/JSONObject.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("javax/microedition/lcdui/Font.h")
#include "javax/microedition/lcdui/Font.h"
#endif
#if __has_include("javax/microedition/lcdui/Font.h")
#include "javax/microedition/lcdui/Font.h"
#endif


    
    
    
static GDSettingsDialog_Item* GDSettingsDialog_Values_registerMethod(GDSettingsDialog_Values* this, GDInstructionState* state, GDSettingsDialog* dialog, GDSettingsDialog_Item* item);
    
static void GDSettingsDialog_Values_write(GDSettingsDialog_Values* this, GDInstructionState* state, GDSettingsDialog* dialog, GDSettingsDialog_Item* item);
    
    
typedef struct GDSettingsDialog_Item GDSettingsDialog_Item;
struct GDSettingsDialog_Item {
    int32_t kind;
    const char* id;
    double low;
    double high;
    double step;
    double initial;
    const char** choices;
    const char* suffix;
    double value;
};
extern const JavaRefs GDSettingsDialog_Item_refs;


GDSettingsDialog_Item* GDSettingsDialog_Item_new(int32_t kind, const char* id, double low, double high, double step, double initial, const char** choices, const char* suffix);
    
void GDSettingsDialog_Item_init(GDSettingsDialog_Item* this, int32_t kind, const char* id, double low, double high, double step, double initial, const char** choices, const char* suffix);
    
void GDSettingsDialog_Item_assign(GDSettingsDialog_Item* this, double requested);
    
const char* GDSettingsDialog_Item_label(GDSettingsDialog_Item* this);
#define GDSettingsDialog_Item_new8 GDSettingsDialog_Item_new
#define GDSettingsDialog_Item_init8 GDSettingsDialog_Item_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSettingsDialog_Item_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSettingsDialog_Item_register(void);

    
    
    
typedef struct GDSettingsDialog_Row GDSettingsDialog_Row;
struct GDSettingsDialog_Row {
    GDSettingsDialog_Item* item;
    const char* caption;
    const char* category;
    const char* description;
};
extern const JavaRefs GDSettingsDialog_Row_refs;


GDSettingsDialog_Row* GDSettingsDialog_Row_new(GDSettingsDialog_Item* item, const char* caption, const char* category);
    
void GDSettingsDialog_Row_init(GDSettingsDialog_Row* this, GDSettingsDialog_Item* item, const char* caption, const char* category);
#define GDSettingsDialog_Row_new3 GDSettingsDialog_Row_new
#define GDSettingsDialog_Row_init3 GDSettingsDialog_Row_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSettingsDialog_Row_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSettingsDialog_Row_register(void);

    
GDSettingsDialog* GDSettingsDialog_EMPTY;
static constexpr int32_t GDSettingsDialog_SLIDER = 0;
static constexpr int32_t GDSettingsDialog_TOGGLE = 1;
static constexpr int32_t GDSettingsDialog_CHOICE = 2;
JAVA_REFS_OF(GDSettingsDialog, nullptr, JAVA_FIELD_OFFSET(GDSettingsDialog, pause), JAVA_FIELD_OFFSET(GDSettingsDialog, freeze), JAVA_FIELD_OFFSET(GDSettingsDialog, save), JAVA_FIELD_OFFSET(GDSettingsDialog, closeOnEscape), JAVA_FIELD_OFFSET(GDSettingsDialog, title), JAVA_FIELD_OFFSET(GDSettingsDialog, storage), JAVA_FIELD_OFFSET(GDSettingsDialog, resetLabel), JAVA_FIELD_OFFSET(GDSettingsDialog, bounds), JAVA_FIELD_OFFSET(GDSettingsDialog, buttons), JAVA_FIELD_OFFSET(GDSettingsDialog, rows), JAVA_FIELD_OFFSET(GDSettingsDialog, categories), JAVA_FIELD_OFFSET(GDSettingsDialog, page), JAVA_FIELD_OFFSET(GDSettingsDialog, selection), JAVA_FIELD_OFFSET(GDSettingsDialog, first), JAVA_FIELD_OFFSET(GDSettingsDialog, previousScale), JAVA_FIELD_OFFSET(GDSettingsDialog, lastInput), JAVA_FIELD_OFFSET(GDSettingsDialog, changed), JAVA_FIELD_OFFSET(GDSettingsDialog, moved), JAVA_FIELD_OFFSET(GDSettingsDialog, closed), JAVA_FIELD_OFFSET(GDSettingsDialog, clicked), -1);



static void GDSettingsDialog_add(GDSettingsDialog* this, GDInstructionState* state, GDSettingsDialog_Item* item, const char* caption, const char* category);







static void GDSettingsDialog_close(GDSettingsDialog* this, GDInstructionState* state, GDGameLayer* layer);







static int32_t GDSettingsDialog_count(GDSettingsDialog* this);

static GDSettingsDialog_Row* GDSettingsDialog_row(GDSettingsDialog* this, int32_t index);

static int32_t GDSettingsDialog_capacity(GDSettingsDialog* this);

static int32_t GDSettingsDialog_top(GDSettingsDialog* this, int32_t index);

static bool GDSettingsDialog_contains(int32_t* bounds, int32_t offset, int32_t x, int32_t y);

static void GDSettingsDialog_adjust(GDSettingsDialog* this, GDInstructionState* state, GDSettingsDialog_Item* item, double desired);

static void GDSettingsDialog_select(GDSettingsDialog* this, GDInstructionState* state, int32_t index);






static void GDSettingsDialog_staticInitBody(void) {
    J_S(J_SET(GDSettingsDialog_EMPTY, J_X(GDSettingsDialog_new(false, false, false, false, "", "", "", J_X(JAVA_ARRAY_NEW(int32_t, 0)), J_X(JAVA_ARRAY_NEW(const char*, 0))))));
}

void GDSettingsDialog_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDSettingsDialog", GDSettingsDialog_staticInitBody);
}

void GDSettingsDialog_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSettingsDialog", nullptr);
    java_register_class_name("GDSettingsDialog", "org.allbinary.game.canvas.GDSettingsDialog");
    java_register_method("GDSettingsDialog", "add", (void*) GDSettingsDialog_add);
    java_register_method("GDSettingsDialog", "add(GDInstructionState|GDSettingsDialog_Item|String|String|)", (void*) GDSettingsDialog_add);
    java_register_method("GDSettingsDialog", "add@5", (void*) GDSettingsDialog_add);
    java_register_method("GDSettingsDialog", "slider", (void*) GDSettingsDialog_slider);
    java_register_method("GDSettingsDialog", "slider(GDInstructionState|String|String|double|double|double|double|String|String|)", (void*) GDSettingsDialog_slider);
    java_register_method("GDSettingsDialog", "slider@10", (void*) GDSettingsDialog_slider);
    java_register_method("GDSettingsDialog", "toggle", (void*) GDSettingsDialog_toggle);
    java_register_method("GDSettingsDialog", "toggle(GDInstructionState|String|String|boolean|String|)", (void*) GDSettingsDialog_toggle);
    java_register_method("GDSettingsDialog", "toggle@6", (void*) GDSettingsDialog_toggle);
    java_register_method("GDSettingsDialog", "choice", (void*) GDSettingsDialog_choice);
    java_register_method("GDSettingsDialog", "choice(GDInstructionState|String|String|String|int|String|)", (void*) GDSettingsDialog_choice);
    java_register_method("GDSettingsDialog", "choice@7", (void*) GDSettingsDialog_choice);
    java_register_method("GDSettingsDialog", "describe", (void*) GDSettingsDialog_describe);
    java_register_method("GDSettingsDialog", "describe(String|String|)", (void*) GDSettingsDialog_describe);
    java_register_method("GDSettingsDialog", "describe@3", (void*) GDSettingsDialog_describe);
    java_register_method("GDSettingsDialog", "reset", (void*) GDSettingsDialog_reset);
    java_register_method("GDSettingsDialog", "reset(GDGameLayer|)", (void*) GDSettingsDialog_reset);
    java_register_method("GDSettingsDialog", "reset@2", (void*) GDSettingsDialog_reset);
    java_register_method("GDSettingsDialog", "open", (void*) GDSettingsDialog_open);
    java_register_method("GDSettingsDialog", "open(GDInstructionState|GDGameLayer|)", (void*) GDSettingsDialog_open);
    java_register_method("GDSettingsDialog", "open@3", (void*) GDSettingsDialog_open);
    java_register_method("GDSettingsDialog", "close", (void*) GDSettingsDialog_close);
    java_register_method("GDSettingsDialog", "close(GDInstructionState|GDGameLayer|)", (void*) GDSettingsDialog_close);
    java_register_method("GDSettingsDialog", "close@3", (void*) GDSettingsDialog_close);
    java_register_method("GDSettingsDialog", "page", (void*) GDSettingsDialog_page);
    java_register_method("GDSettingsDialog", "page()", (void*) GDSettingsDialog_page);
    java_register_method("GDSettingsDialog", "page@1", (void*) GDSettingsDialog_page);
    java_register_method("GDSettingsDialog", "rowCount", (void*) GDSettingsDialog_rowCount);
    java_register_method("GDSettingsDialog", "rowCount()", (void*) GDSettingsDialog_rowCount);
    java_register_method("GDSettingsDialog", "rowCount@1", (void*) GDSettingsDialog_rowCount);
    java_register_method("GDSettingsDialog", "wasClosed", (void*) GDSettingsDialog_wasClosed);
    java_register_method("GDSettingsDialog", "wasClosed(long|)", (void*) GDSettingsDialog_wasClosed);
    java_register_method("GDSettingsDialog", "wasClosed@2", (void*) GDSettingsDialog_wasClosed);
    java_register_method("GDSettingsDialog", "moved", (void*) GDSettingsDialog_moved);
    java_register_method("GDSettingsDialog", "moved(long|)", (void*) GDSettingsDialog_moved);
    java_register_method("GDSettingsDialog", "moved@2", (void*) GDSettingsDialog_moved);
    java_register_method("GDSettingsDialog", "changed", (void*) GDSettingsDialog_changed);
    java_register_method("GDSettingsDialog", "changed(long|)", (void*) GDSettingsDialog_changed);
    java_register_method("GDSettingsDialog", "changed@2", (void*) GDSettingsDialog_changed);
    java_register_method("GDSettingsDialog", "clicked", (void*) GDSettingsDialog_clicked);
    java_register_method("GDSettingsDialog", "clicked(String|)", (void*) GDSettingsDialog_clicked);
    java_register_method("GDSettingsDialog", "clicked@2", (void*) GDSettingsDialog_clicked);
    java_register_method("GDSettingsDialog", "count", (void*) GDSettingsDialog_count);
    java_register_method("GDSettingsDialog", "count()", (void*) GDSettingsDialog_count);
    java_register_method("GDSettingsDialog", "count@1", (void*) GDSettingsDialog_count);
    java_register_method("GDSettingsDialog", "row", (void*) GDSettingsDialog_row);
    java_register_method("GDSettingsDialog", "row(int|)", (void*) GDSettingsDialog_row);
    java_register_method("GDSettingsDialog", "row@2", (void*) GDSettingsDialog_row);
    java_register_method("GDSettingsDialog", "capacity", (void*) GDSettingsDialog_capacity);
    java_register_method("GDSettingsDialog", "capacity()", (void*) GDSettingsDialog_capacity);
    java_register_method("GDSettingsDialog", "capacity@1", (void*) GDSettingsDialog_capacity);
    java_register_method("GDSettingsDialog", "top", (void*) GDSettingsDialog_top);
    java_register_method("GDSettingsDialog", "top(int|)", (void*) GDSettingsDialog_top);
    java_register_method("GDSettingsDialog", "top@2", (void*) GDSettingsDialog_top);
    java_register_method("GDSettingsDialog", "adjust", (void*) GDSettingsDialog_adjust);
    java_register_method("GDSettingsDialog", "adjust(GDInstructionState|GDSettingsDialog_Item|double|)", (void*) GDSettingsDialog_adjust);
    java_register_method("GDSettingsDialog", "adjust@4", (void*) GDSettingsDialog_adjust);
    java_register_method("GDSettingsDialog", "select", (void*) GDSettingsDialog_select);
    java_register_method("GDSettingsDialog", "select(GDInstructionState|int|)", (void*) GDSettingsDialog_select);
    java_register_method("GDSettingsDialog", "select@3", (void*) GDSettingsDialog_select);
    java_register_method("GDSettingsDialog", "input", (void*) GDSettingsDialog_input);
    java_register_method("GDSettingsDialog", "input(GDInstructionState|GDGameLayer|)", (void*) GDSettingsDialog_input);
    java_register_method("GDSettingsDialog", "input@3", (void*) GDSettingsDialog_input);
    java_register_method("GDSettingsDialog", "paint", (void*) GDSettingsDialog_paint);
    java_register_method("GDSettingsDialog", "paint(Graphics|int|int|)", (void*) GDSettingsDialog_paint);
    java_register_method("GDSettingsDialog", "paint@4", (void*) GDSettingsDialog_paint);
    registered = true;
}

static void GDSettingsDialog_initFields(GDSettingsDialog* this) {
    
    
    
    
    
    
    
    
    
    J_S(J_SET(this->rows, J_X(ArrayList_new())));
    J_S(J_SET(this->categories, J_X(ArrayList_new())));
    
    
    
    J_S(J_SET(this->previousScale, 1.0));
    J_S(J_SET(this->lastInput, ((int64_t) (-1))));
    J_S(J_SET(this->changed, ((int64_t) (-1))));
    J_S(J_SET(this->moved, ((int64_t) (-1))));
    J_S(J_SET(this->closed, ((int64_t) (-1))));
    J_S(J_SET(this->clicked, ""));
}


void GDSettingsDialog_init(GDSettingsDialog* this, bool pause, bool freeze, bool save, bool closeOnEscape, const char* title, const char* storage, const char* resetLabel, int32_t* bounds, const char** buttons) {
    GDSettingsDialog_register();
    GDSettingsDialog_staticInit();
    GDSettingsDialog_initFields(this);
        J_S(J_SET(this->pause, pause));
        J_S(J_SET(this->freeze, freeze));
        J_S(J_SET(this->save, save));
        J_S(J_SET(this->closeOnEscape, closeOnEscape));
        J_S(J_SET(this->title, title));
        J_S(J_SET(this->storage, storage));
        J_S(J_SET(this->resetLabel, resetLabel));
        J_S(J_SET(this->bounds, bounds));
        J_S(J_SET(this->buttons, buttons));
}

GDSettingsDialog* GDSettingsDialog_new(bool pause, bool freeze, bool save, bool closeOnEscape, const char* title, const char* storage, const char* resetLabel, int32_t* bounds, const char** buttons) {
    GDSettingsDialog* this = JAVA_NEW(GDSettingsDialog);
    GDSettingsDialog_init(this, pause, freeze, save, closeOnEscape, title, storage, resetLabel, bounds, buttons);
    return this;
}


// throws Exception
static void GDSettingsDialog_add(GDSettingsDialog* this, GDInstructionState* state, GDSettingsDialog_Item* item, const char* caption, const char* category) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->rows)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDSettingsDialog_Row*, row, java_iterator_7 == nullptr ? J_F(((GDSettingsDialog_Row**) java_iterable_7)[java_index_7]) : (GDSettingsDialog_Row*) java_iterator_next(java_iterator_7));
            if (J_X(java_object_equals(J_L(J_F(row->item)->id), JAVA_BOX(J_F(item->id))))) {
                return;
            }
            }
        }
        J_VAR(GDSettingsDialog_Item*, shared, J_X(GDSettingsDialog_Values_registerMethod(JAVA_RECEIVER(J_F(state->dialogs)), state, this, item)));
        J_S(ArrayList_add(J_F(this->rows), J_X(GDSettingsDialog_Row_new(shared, caption, category))));
        if (J_X(!J_X(ArrayList_contains(J_F(this->categories), category)))) {
            J_S(ArrayList_add(J_F(this->categories), category));
        }
}


// throws Exception
void GDSettingsDialog_slider(GDSettingsDialog* this, GDInstructionState* state, const char* id, const char* label, double low, double high, double initial, double step, const char* suffix, const char* group) {
        J_S(GDSettingsDialog_add(this, state, J_X(GDSettingsDialog_Item_new(J_F(GDSettingsDialog_SLIDER), id, low, high, step, initial, J_X(JAVA_ARRAY_NEW(const char*, 0)), suffix)), label, group));
}


// throws Exception
void GDSettingsDialog_toggle(GDSettingsDialog* this, GDInstructionState* state, const char* id, const char* label, bool on, const char* group) {
        J_S(GDSettingsDialog_add(this, state, J_X(GDSettingsDialog_Item_new(J_F(GDSettingsDialog_TOGGLE), id, 0, 1, 1, (on ? 1 : 0), J_X(JAVA_ARRAY_NEW(const char*, 0)), "")), label, group));
}


// throws Exception
void GDSettingsDialog_choice(GDSettingsDialog* this, GDInstructionState* state, const char* id, const char* label, const char* values, int32_t initial, const char* group) {
        J_VAR(const char**, options, J_X(java_string_split(values, ",")));
        J_S(GDSettingsDialog_add(this, state, J_X(GDSettingsDialog_Item_new(J_F(GDSettingsDialog_CHOICE), id, 0, J_X(J_X(java_array_length(options)) - 1), 1, initial, options, "")), label, group));
}


void GDSettingsDialog_describe(GDSettingsDialog* this, const char* id, const char* text) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->rows)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDSettingsDialog_Row*, row, java_iterator_7 == nullptr ? J_F(((GDSettingsDialog_Row**) java_iterable_7)[java_index_7]) : (GDSettingsDialog_Row*) java_iterator_next(java_iterator_7));
            if (J_X(java_object_equals(J_L(J_F(row->item)->id), JAVA_BOX(id)))) {
                J_S(J_SET(row->description, text));
            }
            }
        }
}


void GDSettingsDialog_reset(GDSettingsDialog* this, GDGameLayer* layer) {
        J_S(ArrayList_clear(J_F(this->rows)));
        J_S(ArrayList_clear(J_F(this->categories)));
        J_S(J_SET(this->lastInput, ((int64_t) (-1))));
        J_S(J_SET(this->closed, ((int64_t) (-1))));
        J_S(J_SET(this->moved, ((int64_t) (-1))));
        J_S(J_SET(this->changed, ((int64_t) (-1))));
        J_S(J_SET(this->clicked, ""));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_setVisible)) java_virtual_method(c23_receiver, "setVisible", "setVisible(boolean|)", (void*) &AllBinaryLayer_setVisible))(c23_receiver, false); }));
}


void GDSettingsDialog_open(GDSettingsDialog* this, GDInstructionState* state, GDGameLayer* layer) {
        if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))) && J_F(this->freeze))) {
            J_S(J_SET(this->previousScale, J_F(state->timeScale)));
            J_S(J_SET(state->timeScale, 0.0));
        }
        if (J_X(!J_F(this->pause))) {
            J_S(J_SET(J_F(state->dialogs)->active, J_F(this->storage)));
        }
        J_S(J_SET(this->page, 0));
        J_S(J_SET(this->selection, 0));
        J_S(J_SET(this->first, 0));
        J_S(J_SET(this->lastInput, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
        J_S(J_SET(this->closed, ((int64_t) (-1))));
        J_S(J_SET(this->clicked, ""));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_setVisible)) java_virtual_method(c23_receiver, "setVisible", "setVisible(boolean|)", (void*) &AllBinaryLayer_setVisible))(c23_receiver, true); }));
}


static void GDSettingsDialog_close(GDSettingsDialog* this, GDInstructionState* state, GDGameLayer* layer) {
        if (J_F(this->freeze)) {
            J_S(J_SET(state->timeScale, J_F(this->previousScale)));
        }
        J_S(J_SET(this->closed, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_setVisible)) java_virtual_method(c23_receiver, "setVisible", "setVisible(boolean|)", (void*) &AllBinaryLayer_setVisible))(c23_receiver, false); }));
}


int32_t GDSettingsDialog_page(GDSettingsDialog* this) {
        return J_X(J_F(this->page));
}


int32_t GDSettingsDialog_rowCount(GDSettingsDialog* this) {
        return J_X(J_X(ArrayList_size(J_F(this->rows))));
}


bool GDSettingsDialog_wasClosed(GDSettingsDialog* this, int64_t frame) {
        return J_X(J_X(J_F(this->closed) == frame));
}


bool GDSettingsDialog_moved(GDSettingsDialog* this, int64_t frame) {
        return J_X(J_X(J_F(this->moved) == frame));
}


bool GDSettingsDialog_changed(GDSettingsDialog* this, int64_t frame) {
        return J_X(J_X(J_F(this->changed) == frame));
}


bool GDSettingsDialog_clicked(GDSettingsDialog* this, const char* name) {
        return J_X(J_X(J_X(!J_X((name[0] == '\0'))) && J_X(java_string_equalsIgnoreCase(J_F(this->clicked), name))));
}


static int32_t GDSettingsDialog_count(GDSettingsDialog* this) {
        if (J_F(this->pause)) {
            return J_X(J_X(java_array_length(J_F(this->buttons))));
        }
        if (J_X(ArrayList_isEmpty(J_F(this->categories)))) {
            return 0;
        }
        int32_t count = 0;
        J_VAR(const char*, category, J_X(ArrayList_get(J_F(this->categories), J_F(this->page))));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->rows)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDSettingsDialog_Row*, row, java_iterator_7 == nullptr ? J_F(((GDSettingsDialog_Row**) java_iterable_7)[java_index_7]) : (GDSettingsDialog_Row*) java_iterator_next(java_iterator_7));
            if (J_X(java_object_equals(J_F(row->category), JAVA_BOX(category)))) {
                count++;
            }
            }
        }
        return count;
}


static GDSettingsDialog_Row* GDSettingsDialog_row(GDSettingsDialog* this, int32_t index) {
        J_VAR(const char*, category, J_X(ArrayList_get(J_F(this->categories), J_F(this->page))));
        int32_t current = 0;
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->rows)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDSettingsDialog_Row*, row, java_iterator_7 == nullptr ? J_F(((GDSettingsDialog_Row**) java_iterable_7)[java_index_7]) : (GDSettingsDialog_Row*) java_iterator_next(java_iterator_7));
            if (J_X(J_X(java_object_equals(J_F(row->category), JAVA_BOX(category))) && current++ == index)) {
                return J_X(row);
            }
            }
        }
        java_throw(J_X(java_exception_new("IndexOutOfBoundsException", J_X(java_concat("Settings row ", java_string_of(index))))));
}


static int32_t GDSettingsDialog_capacity(GDSettingsDialog* this) {
        if (J_F(this->pause)) {
            return J_X(J_X(java_array_length(J_F(this->buttons))));
        }
        return J_X(J_X(JAVA_MAX(1, J_X(java_int32_divide((J_X(J_L((*JAVA_AT(J_F(this->bounds), 22))) + J_L((*JAVA_AT(J_F(this->bounds), 2))))), (J_X(J_L((*JAVA_AT(J_F(this->bounds), 6))) + J_L((*JAVA_AT(J_F(this->bounds), 2))))))))));
}


static int32_t GDSettingsDialog_top(GDSettingsDialog* this, int32_t index) {
        return J_X(J_X(J_L((*JAVA_AT(J_F(this->bounds), 4))) + J_X((J_X(index - J_F(this->first))) * (J_X(J_L((*JAVA_AT(J_F(this->bounds), 6))) + J_L((*JAVA_AT(J_F(this->bounds), 2))))))));
}


static bool GDSettingsDialog_contains(int32_t* bounds, int32_t offset, int32_t x, int32_t y) {
    GDSettingsDialog_staticInit();
        return J_X(J_X(J_X(J_X(J_X(x >= J_F((*JAVA_AT(bounds, offset)))) && J_X(y >= J_F((*JAVA_AT(bounds, offset + 1))))) && J_X(x < J_X(J_F((*JAVA_AT(bounds, offset))) + J_F((*JAVA_AT(bounds, offset + 2)))))) && J_X(y < J_X(J_F((*JAVA_AT(bounds, offset + 1))) + J_F((*JAVA_AT(bounds, offset + 3)))))));
}


// throws Exception
static void GDSettingsDialog_adjust(GDSettingsDialog* this, GDInstructionState* state, GDSettingsDialog_Item* item, double desired) {
        double previous = J_X(J_F(item->value));
        J_S(({ void* c23_receiver = (void*) (item); ((typeof(&GDSettingsDialog_Item_assign)) java_virtual_method(c23_receiver, "assign", "assign(double|)", (void*) &GDSettingsDialog_Item_assign))(c23_receiver, desired); }));
        if (J_X(previous != J_F(item->value))) {
            J_S(J_SET(this->changed, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
            J_S(GDSettingsDialog_Values_write(JAVA_RECEIVER(J_F(state->dialogs)), state, this, item));
        }
}


static void GDSettingsDialog_select(GDSettingsDialog* this, GDInstructionState* state, int32_t index) {
        if (J_X(J_F(this->selection) != index)) {
            J_S(J_SET(this->moved, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
        }
        J_S(J_SET(this->selection, index));
        J_S(J_SET(this->first, J_X(JAVA_MAX(0, J_X(JAVA_MIN(J_F(this->first), index))))));
        if (J_X(index >= J_X(({ auto jo1 = J_X(J_F(this->first)); jo1 + J_X(GDSettingsDialog_capacity(this)); })))) {
            J_S(J_SET(this->first, J_X(J_X(index - J_X(GDSettingsDialog_capacity(this))) + 1)));
        }
}


// throws Exception
void GDSettingsDialog_input(GDSettingsDialog* this, GDInstructionState* state, GDGameLayer* layer) {
        int64_t frame = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); })));
        if (J_X(J_F(this->lastInput) == frame)) {
            return;
        }
        J_S(J_SET(this->lastInput, frame));
        J_S(J_SET(this->clicked, ""));
        if (J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); })))) {
            return;
        }
        int32_t px = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_dialogCoordinate)) java_virtual_method(c23_receiver, "dialogCoordinate", "dialogCoordinate(GDGameLayer|boolean|)", (void*) &GDInstructionState_dialogCoordinate))(c23_receiver, layer, true); })));
        int32_t py = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_dialogCoordinate)) java_virtual_method(c23_receiver, "dialogCoordinate", "dialogCoordinate(GDGameLayer|boolean|)", (void*) &GDInstructionState_dialogCoordinate))(c23_receiver, layer, false); })));
        if (J_X((J_X(J_F(this->closeOnEscape) && J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Escape"); })))) || (J_X(J_X(!J_F(this->pause)) && J_X(GDSettingsDialog_contains(J_F(this->bounds), 11, px, py)))))) {
            J_S(GDSettingsDialog_close(this, state, layer));
            return;
        }
        if (J_X(!J_F(this->pause))) {
            if (J_X(GDSettingsDialog_contains(J_F(this->bounds), 15, px, py))) {
                {
                    J_VAR(void*, java_iterable_13, (void*) (J_F(this->rows)));
                    J_VAR(void*, java_iterator_13, java_is_array(java_iterable_13) ? nullptr : java_iterator_of(java_iterable_13));
                    const int32_t java_length_13 = java_iterator_13 == nullptr ? java_array_length(java_iterable_13) : 0;
                    for (int32_t java_index_13 = 0; java_iterator_13 == nullptr ? java_index_13 < java_length_13 : java_iterator_hasNext(java_iterator_13); java_index_13++) {
                        J_VAR(GDSettingsDialog_Row*, row, java_iterator_13 == nullptr ? J_F(((GDSettingsDialog_Row**) java_iterable_13)[java_index_13]) : (GDSettingsDialog_Row*) java_iterator_next(java_iterator_13));
                    J_S(GDSettingsDialog_adjust(this, state, J_F(row->item), J_L(J_F(row->item)->initial)));
                    }
                }
                return;
            }
            if (J_X(J_X(J_X(J_X(J_X(ArrayList_size(J_F(this->categories))) > 1) && J_X(py >= J_L((*JAVA_AT(J_F(this->bounds), 8))))) && J_X(py < J_X(J_L((*JAVA_AT(J_F(this->bounds), 8))) + J_L((*JAVA_AT(J_F(this->bounds), 10)))))) && J_X(px >= J_L((*JAVA_AT(J_F(this->bounds), 7)))))) {
                int32_t requested = J_X(J_X(java_int32_divide((J_X(px - J_L((*JAVA_AT(J_F(this->bounds), 7))))), (J_X(J_L((*JAVA_AT(J_F(this->bounds), 9))) + J_L((*JAVA_AT(J_F(this->bounds), 2))))))));
                if (J_X(J_X(requested < J_X(ArrayList_size(J_F(this->categories)))) && J_X(requested != J_F(this->page)))) {
                    J_S(J_SET(this->page, requested));
                    J_S(J_SET(this->first, 0));
                    J_S(J_SET(this->selection, 0));
                    J_S(J_SET(this->moved, frame));
                }
                return;
            }
        }
        int32_t count = J_X(J_X(GDSettingsDialog_count(this)));
        if (count == 0) {
            return;
        }
        if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Up"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "w"); })))) {
            J_S(GDSettingsDialog_select(this, state, J_X(java_int32_remainder((J_X(J_X(J_F(this->selection) + count) - 1)), count))));
        }
        if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Down"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "s"); })))) {
            J_S(GDSettingsDialog_select(this, state, J_X(java_int32_remainder((J_X(J_F(this->selection) + 1)), count))));
        }
        int32_t left = J_X(J_L((*JAVA_AT(J_F(this->bounds), 3))));
        int32_t width = J_X(J_L((*JAVA_AT(J_F(this->bounds), 5))));
        bool hit = false;
        if (px >= left && px < left + width) {
            for (int32_t i = J_X(J_F(this->first)); J_X(i < J_X(JAVA_MIN(count, J_X(({ auto jo1 = J_X(J_F(this->first)); jo1 + J_X(GDSettingsDialog_capacity(this)); }))))); i++) {
                if (J_X(J_X(py >= J_X(GDSettingsDialog_top(this, i))) && J_X(py < J_X(J_X(GDSettingsDialog_top(this, i)) + J_L((*JAVA_AT(J_F(this->bounds), 6))))))) {
                    J_S(GDSettingsDialog_select(this, state, i));
                    hit = true;
                    break;
                }
            }
        }
        bool confirm = J_X(J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Return"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Space"); }))));
        if (J_F(this->pause)) {
            if (hit || confirm) {
                J_S(J_SET(this->clicked, J_L((*JAVA_AT(J_F(this->buttons), J_F(this->selection))))));
                J_S(GDSettingsDialog_close(this, state, layer));
            }
            return;
        }
        bool previous = J_X(J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Left"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "a"); }))));
        bool next = J_X(J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Right"); })) || J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "d"); }))));
        if (!hit && !previous && !next && !confirm) {
            return;
        }
        J_VAR(GDSettingsDialog_Item*, item, J_L(J_X(GDSettingsDialog_row(this, J_F(this->selection)))->item));
        if (J_X(J_F(item->kind) == J_F(GDSettingsDialog_TOGGLE))) {
            J_S(GDSettingsDialog_adjust(this, state, item, J_X((J_X(J_F(item->value) >= 0.5) ? 0 : 1))));
        } else if (J_X(J_F(item->kind) == J_F(GDSettingsDialog_CHOICE))) {
            int32_t step = (previous || hit && px < left + width * 3 / 5 ? -1 : 1);
            int32_t size = J_X(J_X(java_array_length(J_F(item->choices))));
            if (size > 0) {
                J_S(GDSettingsDialog_adjust(this, state, item, J_X(java_int32_remainder((J_X(J_X(J_X(JAVA_TO_INT32(J_F(item->value))) + size) + step)), size))));
            }
        } else if (hit) {
            int32_t sliderLeft = left + width / 2;
            double fraction = J_X(J_X(((double) (px - sliderLeft)) / J_X(((double) J_X(JAVA_MAX(1, width / 2 - 100))))));
            J_S(GDSettingsDialog_adjust(this, state, item, J_X(J_F(item->low) + J_X((J_X(J_F(item->high) - J_F(item->low))) * J_X(JAVA_MAX(0, J_X(JAVA_MIN(1, fraction))))))));
        } else if (!confirm) {
            J_S(GDSettingsDialog_adjust(this, state, item, J_X(J_F(item->value) + (J_X((previous ? J_X(-J_F(item->step)) : J_F(item->step)))))));
        }
}


void GDSettingsDialog_box(Graphics* g, int32_t left, int32_t top, int32_t w, int32_t h, int32_t color) {
    GDSettingsDialog_staticInit();
        if (w <= 0 || h <= 0) {
            return;
        }
        J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, ((int32_t) 0xff000000u) | color); }));
        if (w < 12 || h < 12) {
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, left, top, w, h); }));
            return;
        }
        J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, left, top + 4, w, h - 8); }));
        J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, left + 1, top + 2, w - 2, 2); }));
        J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, left + 1, top + h - 4, w - 2, 2); }));
        J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, left + 2, top + 1, w - 4, 1); }));
        J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, left + 2, top + h - 2, w - 4, 1); }));
        J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, left + 4, top, w - 8, 1); }));
        J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_fillRect)) java_virtual_method(c23_receiver, "fillRect", "fillRect(int|int|int|int|)", (void*) &Graphics_fillRect))(c23_receiver, left + 4, top + h - 1, w - 8, 1); }));
}


void GDSettingsDialog_text(Graphics* g, const char* label, int32_t left, int32_t middle, int32_t color) {
    GDSettingsDialog_staticInit();
        J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, ((int32_t) 0xff000000u) | color); }));
        J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_drawString)) java_virtual_method(c23_receiver, "drawString", "drawString(String|int|int|int|)", (void*) &Graphics_drawString))(c23_receiver, label, left, J_X(middle - J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); }))); ((typeof(&Font_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Font_getHeight))(c23_receiver); })) / 2)), J_X(J_LS(Graphics_staticInit(), Graphics_TOP) | J_LS(Graphics_staticInit(), Graphics_LEFT))); }));
}


void GDSettingsDialog_center(Graphics* g, const char* label, int32_t x, int32_t middle) {
    GDSettingsDialog_staticInit();
        J_S(GDSettingsDialog_text(g, label, J_X(x - J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); }))); ((typeof(&Font_stringWidth)) java_virtual_method(c23_receiver, "stringWidth", "stringWidth(String|)", (void*) &Font_stringWidth))(c23_receiver, label); })) / 2)), middle, 0xffffff));
}


void GDSettingsDialog_paint(GDSettingsDialog* this, Graphics* graphics, int32_t x, int32_t y) {
        J_VAR(Font*, original, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); })));
        int32_t color = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
        int32_t width = J_X(J_L((*JAVA_AT(J_F(this->bounds), 0))));
        int32_t height = J_X(J_L((*JAVA_AT(J_F(this->bounds), 1))));
        int32_t accent = J_X(J_X((J_F(this->pause) ? 0x9959ba : 0x316eaf)));
        {
        JAVA_TRY_BEGIN(jtry1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            J_S(GDSettingsDialog_box(graphics, x + 16, y + 16, width - 32, height - 32, 0x172640));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), 30))); }));
            J_S(GDSettingsDialog_center(graphics, J_F(this->title), x + width / 2, y + 58));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), 22))); }));
            if (J_X(!J_F(this->pause))) {
                J_S(GDSettingsDialog_box(graphics, J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 11)))), J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 12)))), J_L((*JAVA_AT(J_F(this->bounds), 13))), J_L((*JAVA_AT(J_F(this->bounds), 14))), 0x953a64));
                J_S(GDSettingsDialog_center(graphics, "X", J_X(J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 11)))) + J_X(J_L((*JAVA_AT(J_F(this->bounds), 13))) / 2)), J_X(J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 12)))) + J_X(J_L((*JAVA_AT(J_F(this->bounds), 14))) / 2))));
                if (J_X(J_X(ArrayList_size(J_F(this->categories))) > 1)) {
                    for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->categories)))); i++) {
                        int32_t left = J_X(J_X(J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 7)))) + J_X(i * (J_X(J_L((*JAVA_AT(J_F(this->bounds), 9))) + J_L((*JAVA_AT(J_F(this->bounds), 2))))))));
                        J_S(GDSettingsDialog_box(graphics, left, J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 8)))), J_L((*JAVA_AT(J_F(this->bounds), 9))), J_L((*JAVA_AT(J_F(this->bounds), 10))), J_X((J_X(i == J_F(this->page)) ? accent : 0x324763))));
                        J_S(({ auto jo1 = J_X(J_X(ArrayList_get(J_F(this->categories), i))); GDSettingsDialog_center(graphics, jo1, J_X(left + J_X(J_L((*JAVA_AT(J_F(this->bounds), 9))) / 2)), J_X(J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 8)))) + J_X(J_L((*JAVA_AT(J_F(this->bounds), 10))) / 2))); }));
                    }
                }
                J_S(GDSettingsDialog_box(graphics, J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 15)))), J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 16)))), J_L((*JAVA_AT(J_F(this->bounds), 17))), J_L((*JAVA_AT(J_F(this->bounds), 18))), 0x804666));
                J_S(GDSettingsDialog_center(graphics, J_F(this->resetLabel), J_X(J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 15)))) + J_X(J_L((*JAVA_AT(J_F(this->bounds), 17))) / 2)), J_X(J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 16)))) + J_X(J_L((*JAVA_AT(J_F(this->bounds), 18))) / 2))));
                if (J_X(J_X(J_X(J_X(GDSettingsDialog_count(this)) > 0) && J_X(!J_X(((J_L(J_X(GDSettingsDialog_row(this, J_F(this->selection)))->description))[0] == '\0')))) && width > 700)) {
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_PLAIN), 18))); }));
                    J_S(({ auto jo2 = J_X(J_L(J_X(GDSettingsDialog_row(this, J_F(this->selection)))->description)); GDSettingsDialog_text(graphics, jo2, J_X(J_X(J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 15)))) + J_L((*JAVA_AT(J_F(this->bounds), 17)))) + 14), J_X(J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 16)))) + J_X(J_L((*JAVA_AT(J_F(this->bounds), 18))) / 2)), 0xbbcde4); }));
                    J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), 22))); }));
                }
            }
            int32_t left = J_X(J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 3)))));
            int32_t w = J_X(J_L((*JAVA_AT(J_F(this->bounds), 5))));
            int32_t h = J_X(J_L((*JAVA_AT(J_F(this->bounds), 6))));
            for (int32_t i = J_X(J_F(this->first)); J_X(i < J_X(({ auto jo3 = J_X(J_X(GDSettingsDialog_count(this))); JAVA_MIN(jo3, J_X(({ auto jo4 = J_X(J_F(this->first)); jo4 + J_X(GDSettingsDialog_capacity(this)); }))); }))); i++) {
                int32_t top = J_X(J_X(y + J_X(GDSettingsDialog_top(this, i))));
                int32_t middle = top + h / 2;
                J_S(GDSettingsDialog_box(graphics, left, top, w, h, J_X((J_X(i == J_F(this->selection)) ? accent : 0x2a415e))));
                if (J_F(this->pause)) {
                    J_S(GDSettingsDialog_center(graphics, J_L((*JAVA_AT(J_F(this->buttons), i))), left + w / 2, middle));
                } else {
                    J_VAR(GDSettingsDialog_Row*, row, J_X(GDSettingsDialog_row(this, i)));
                    J_VAR(GDSettingsDialog_Item*, item, J_F(row->item));
                    J_S(GDSettingsDialog_text(graphics, J_F(row->caption), left + 16, middle, 0xffffff));
                    if (J_X(J_F(item->kind) == J_F(GDSettingsDialog_SLIDER))) {
                        int32_t track = left + w / 2;
                        int32_t range = w / 2 - 100;
                        int32_t fill = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(JAVA_DIVIDE(J_X(range * (J_X(J_F(item->value) - J_F(item->low)))), J_X(JAVA_MAX(0.000001, J_X(J_F(item->high) - J_F(item->low)))))))))));
                        J_S(GDSettingsDialog_box(graphics, track, middle - 4, range, 8, 0x101c2b));
                        if (fill > 0) {
                            J_S(GDSettingsDialog_box(graphics, track, middle - 4, fill, 8, 0x88d9ed));
                        }
                        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, ((int32_t) 0xffffffffu)); }));
                        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_fillArc)) java_virtual_method(c23_receiver, "fillArc", "fillArc(int|int|int|int|int|int|)", (void*) &Graphics_fillArc))(c23_receiver, track + fill - 8, middle - 8, 16, 16, 0, 360); }));
                        J_S(GDSettingsDialog_center(graphics, J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDSettingsDialog_Item_label)) java_virtual_method(c23_receiver, "label", "label()", (void*) &GDSettingsDialog_Item_label))(c23_receiver); })), left + w - 51, middle));
                    } else if (J_X(J_F(item->kind) == J_F(GDSettingsDialog_TOGGLE))) {
                        J_S(GDSettingsDialog_box(graphics, left + w - 108, top + 14, 90, h - 28, J_X((J_X(J_F(item->value) >= 0.5) ? 0x267958 : 0x536079))));
                        J_S(GDSettingsDialog_center(graphics, J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDSettingsDialog_Item_label)) java_virtual_method(c23_receiver, "label", "label()", (void*) &GDSettingsDialog_Item_label))(c23_receiver); })), left + w - 63, middle));
                    } else {
                        J_S(GDSettingsDialog_center(graphics, J_X(java_concat(J_X(java_concat("<  ", J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDSettingsDialog_Item_label)) java_virtual_method(c23_receiver, "label", "label()", (void*) &GDSettingsDialog_Item_label))(c23_receiver); })))), "  >")), left + 3 * w / 4, middle));
                    }
                }
            }
        }
        java_try_leave(&jtry1);
        {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, original); }));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, color); }));
        }
        java_try_rethrow(&jtry1);
        }
}


JAVA_REFS_OF(GDSettingsDialog_Values, nullptr, JAVA_FIELD_OFFSET(GDSettingsDialog_Values, settings), JAVA_FIELD_OFFSET(GDSettingsDialog_Values, active), JAVA_FIELD_OFFSET(GDSettingsDialog_Values, client), -1);

    
    
    
static GDSettingsDialog_Item* GDSettingsDialog_Values_registerMethod(GDSettingsDialog_Values* this, GDInstructionState* state, GDSettingsDialog* dialog, GDSettingsDialog_Item* item);
    
static void GDSettingsDialog_Values_write(GDSettingsDialog_Values* this, GDInstructionState* state, GDSettingsDialog* dialog, GDSettingsDialog_Item* item);
    
    

static void GDSettingsDialog_Values_staticInitBody(void) {
}

void GDSettingsDialog_Values_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDSettingsDialog$Values", GDSettingsDialog_Values_staticInitBody);
}

void GDSettingsDialog_Values_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSettingsDialog_Values", nullptr);
    java_register_class_name("GDSettingsDialog_Values", "org.allbinary.game.canvas.GDSettingsDialog$Values");
    java_register_method("GDSettingsDialog_Values", "<new>", (void*) GDSettingsDialog_Values_new);
    java_register_method("GDSettingsDialog_Values", "bind", (void*) GDSettingsDialog_Values_bind);
    java_register_method("GDSettingsDialog_Values", "bind(AbeClientInformationInterface|)", (void*) GDSettingsDialog_Values_bind);
    java_register_method("GDSettingsDialog_Values", "bind@2", (void*) GDSettingsDialog_Values_bind);
    java_register_method("GDSettingsDialog_Values", "clear", (void*) GDSettingsDialog_Values_clear);
    java_register_method("GDSettingsDialog_Values", "clear()", (void*) GDSettingsDialog_Values_clear);
    java_register_method("GDSettingsDialog_Values", "clear@1", (void*) GDSettingsDialog_Values_clear);
    java_register_method("GDSettingsDialog_Values", "register", (void*) GDSettingsDialog_Values_registerMethod);
    java_register_method("GDSettingsDialog_Values", "register(GDInstructionState|GDSettingsDialog|GDSettingsDialog_Item|)", (void*) GDSettingsDialog_Values_registerMethod);
    java_register_method("GDSettingsDialog_Values", "register@4", (void*) GDSettingsDialog_Values_registerMethod);
    java_register_method("GDSettingsDialog_Values", "write", (void*) GDSettingsDialog_Values_write);
    java_register_method("GDSettingsDialog_Values", "write(GDInstructionState|GDSettingsDialog|GDSettingsDialog_Item|)", (void*) GDSettingsDialog_Values_write);
    java_register_method("GDSettingsDialog_Values", "write@4", (void*) GDSettingsDialog_Values_write);
    java_register_method("GDSettingsDialog_Values", "number", (void*) GDSettingsDialog_Values_number);
    java_register_method("GDSettingsDialog_Values", "number(String|)", (void*) GDSettingsDialog_Values_number);
    java_register_method("GDSettingsDialog_Values", "number@2", (void*) GDSettingsDialog_Values_number);
    java_register_method("GDSettingsDialog_Values", "label", (void*) GDSettingsDialog_Values_label);
    java_register_method("GDSettingsDialog_Values", "label(String|)", (void*) GDSettingsDialog_Values_label);
    java_register_method("GDSettingsDialog_Values", "label@2", (void*) GDSettingsDialog_Values_label);
    registered = true;
}

static void GDSettingsDialog_Values_initFields(GDSettingsDialog_Values* this) {
        J_S(J_SET(this->settings, J_X(HashMap_new())));
        J_S(J_SET(this->active, ""));
        
}

void GDSettingsDialog_Values_init(GDSettingsDialog_Values* this) {
    GDSettingsDialog_Values_register();
    GDSettingsDialog_Values_staticInit();
    GDSettingsDialog_Values_initFields(this);
}

GDSettingsDialog_Values* GDSettingsDialog_Values_new(void) {
    GDSettingsDialog_Values* this = JAVA_NEW(GDSettingsDialog_Values);
    GDSettingsDialog_Values_init(this);
    return this;
}
    

    void GDSettingsDialog_Values_bind(GDSettingsDialog_Values* this, AbeClientInformationInterface* client) {
            J_S(J_SET(this->client, client));
    }
    

    void GDSettingsDialog_Values_clear(GDSettingsDialog_Values* this) {
            J_S(HashMap_clear(J_F(this->settings)));
            J_S(J_SET(this->active, ""));
    }
    

    // throws Exception
    static GDSettingsDialog_Item* GDSettingsDialog_Values_registerMethod(GDSettingsDialog_Values* this, GDInstructionState* state, GDSettingsDialog* dialog, GDSettingsDialog_Item* item) {
            J_S(J_SET(this->active, J_F(dialog->storage)));
            J_VAR(const char*, key, J_X(java_concat(J_X(java_concat(J_F(this->active), "/")), J_F(item->id))));
            if (J_X(HashMap_containsKey(J_F(this->settings), key))) {
                return J_X(J_X(HashMap_get(J_F(this->settings), key)));
            }
            if (J_X(J_F(dialog->save) && J_X(!J_X((J_F(this->active)[0] == '\0'))))) {
                J_VAR(JSONObject*, record, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_load)) java_virtual_method(c23_receiver, "load", "load(String|AbeClientInformationInterface|boolean|)", (void*) &GDInstructionState_load))(c23_receiver, J_F(this->active), J_F(this->client), true); })));
                if (J_X(({ void* c23_receiver = (void*) (record); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(item->id)); }))) {
                    J_VAR(void*, entry, J_X(({ void* c23_receiver = (void*) (record); ((typeof(&JSONObject_get)) java_virtual_method(c23_receiver, "get", "get(String|)", (void*) &JSONObject_get))(c23_receiver, J_F(item->id)); })));
                    J_VAR(void*, number, J_X((J_X(java_instanceof(entry, "JSONObject")) ? J_X(({ void* c23_receiver = (void*) ((((JSONObject*) entry))); ((typeof(&JSONObject_get)) java_virtual_method(c23_receiver, "get", "get(String|)", (void*) &JSONObject_get))(c23_receiver, "value"); })) : entry)));
                    J_S(({ void* c23_receiver = (void*) (item); ((typeof(&GDSettingsDialog_Item_assign)) java_virtual_method(c23_receiver, "assign", "assign(double|)", (void*) &GDSettingsDialog_Item_assign))(c23_receiver, J_X(java_parse_double(J_X(java_to_string(number))))); }));
                }
            }
            J_S(HashMap_put(J_F(this->settings), key, item));
            return J_X(item);
    }
    

    // throws Exception
    static void GDSettingsDialog_Values_write(GDSettingsDialog_Values* this, GDInstructionState* state, GDSettingsDialog* dialog, GDSettingsDialog_Item* item) {
            J_S(J_SET(this->active, J_F(dialog->storage)));
            if (J_X(J_F(dialog->save) && J_X(!J_X((J_F(this->active)[0] == '\0'))))) {
                J_S(({ auto jo1 = J_X(J_F(this->active)); auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_load)) java_virtual_method(c23_receiver, "load", "load(String|AbeClientInformationInterface|boolean|)", (void*) &GDInstructionState_load))(c23_receiver, J_F(this->active), J_F(this->client), false); }))); ({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_storeValue)) java_virtual_method(c23_receiver, "storeValue", "storeValue(String|JSONObject|String|Any|AbeClientInformationInterface|)", (void*) &GDInstructionState_storeValue))(c23_receiver, jo1, jo2, J_F(item->id), J_X(JAVA_BOX(J_F(item->value))), J_F(this->client)); }); }));
            }
    }
    

    double GDSettingsDialog_Values_number(GDSettingsDialog_Values* this, const char* id) {
            J_VAR(const char*, key, J_X(java_concat(J_X(java_concat(J_F(this->active), "/")), id)));
            return J_X(J_X((J_X(HashMap_containsKey(J_F(this->settings), key)) ? J_L((J_X(((GDSettingsDialog_Item*) J_X(HashMap_get(J_F(this->settings), key)))))->value) : 0)));
    }
    

    const char* GDSettingsDialog_Values_label(GDSettingsDialog_Values* this, const char* id) {
            J_VAR(const char*, key, J_X(java_concat(J_X(java_concat(J_F(this->active), "/")), id)));
            return J_X(J_X((J_X(HashMap_containsKey(J_F(this->settings), key)) ? J_X(JAVA_CALL(J_X(HashMap_get(J_F(this->settings), key)), label)) : "")));
    }


JAVA_REFS_OF(GDSettingsDialog_Item, nullptr, JAVA_FIELD_OFFSET(GDSettingsDialog_Item, kind), JAVA_FIELD_OFFSET(GDSettingsDialog_Item, id), JAVA_FIELD_OFFSET(GDSettingsDialog_Item, low), JAVA_FIELD_OFFSET(GDSettingsDialog_Item, high), JAVA_FIELD_OFFSET(GDSettingsDialog_Item, step), JAVA_FIELD_OFFSET(GDSettingsDialog_Item, initial), JAVA_FIELD_OFFSET(GDSettingsDialog_Item, choices), JAVA_FIELD_OFFSET(GDSettingsDialog_Item, suffix), JAVA_FIELD_OFFSET(GDSettingsDialog_Item, value), -1);

    
    
    

static void GDSettingsDialog_Item_staticInitBody(void) {
}

void GDSettingsDialog_Item_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDSettingsDialog$Item", GDSettingsDialog_Item_staticInitBody);
}

void GDSettingsDialog_Item_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSettingsDialog_Item", nullptr);
    java_register_class_name("GDSettingsDialog_Item", "org.allbinary.game.canvas.GDSettingsDialog$Item");
    java_register_method("GDSettingsDialog_Item", "assign", (void*) GDSettingsDialog_Item_assign);
    java_register_method("GDSettingsDialog_Item", "assign(double|)", (void*) GDSettingsDialog_Item_assign);
    java_register_method("GDSettingsDialog_Item", "assign@2", (void*) GDSettingsDialog_Item_assign);
    java_register_method("GDSettingsDialog_Item", "label", (void*) GDSettingsDialog_Item_label);
    java_register_method("GDSettingsDialog_Item", "label()", (void*) GDSettingsDialog_Item_label);
    java_register_method("GDSettingsDialog_Item", "label@1", (void*) GDSettingsDialog_Item_label);
    registered = true;
}

static void GDSettingsDialog_Item_initFields(GDSettingsDialog_Item* this) {
        
        
        
        
        
        
        
        
        
}
    

    void GDSettingsDialog_Item_init(GDSettingsDialog_Item* this, int32_t kind, const char* id, double low, double high, double step, double initial, const char** choices, const char* suffix) {
    GDSettingsDialog_Item_register();
    GDSettingsDialog_Item_staticInit();
        GDSettingsDialog_Item_initFields(this);
            J_S(J_SET(this->kind, kind));
            J_S(J_SET(this->id, id));
            J_S(J_SET(this->low, low));
            J_S(J_SET(this->high, J_X(JAVA_MAX(low, high))));
            J_S(J_SET(this->step, (step > 0.0 ? step : 1)));
            J_S(J_SET(this->initial, initial));
            J_S(J_SET(this->choices, choices));
            J_S(J_SET(this->suffix, suffix));
            J_S(((typeof(&GDSettingsDialog_Item_assign)) java_virtual_method(this, "assign", "assign(double|)", (void*) &GDSettingsDialog_Item_assign))(this, initial));
    }

    GDSettingsDialog_Item* GDSettingsDialog_Item_new(int32_t kind, const char* id, double low, double high, double step, double initial, const char** choices, const char* suffix) {
        GDSettingsDialog_Item* this = JAVA_NEW(GDSettingsDialog_Item);
        GDSettingsDialog_Item_init(this, kind, id, low, high, step, initial, choices, suffix);
        return this;
    }
    

    void GDSettingsDialog_Item_assign(GDSettingsDialog_Item* this, double requested) {
            double snapped = J_X(J_X(J_F(this->low) + J_X(J_X(JAVA_ROUND(J_X((J_X(requested - J_F(this->low))) / J_F(this->step)))) * J_F(this->step))));
            J_S(J_SET(this->value, J_X(JAVA_MAX(J_F(this->low), J_X(JAVA_MIN(J_F(this->high), J_X(J_X(JAVA_ROUND(snapped * 1000000.0)) / 1000000.0)))))));
    }
    

    const char* GDSettingsDialog_Item_label(GDSettingsDialog_Item* this) {
            if (J_X(J_F(this->kind) == J_LS(GDSettingsDialog_staticInit(), GDSettingsDialog_TOGGLE))) {
                return J_X(J_X((J_X(J_F(this->value) >= 0.5) ? "On" : "Off")));
            }
            if (J_X(J_X(J_F(this->kind) == J_LS(GDSettingsDialog_staticInit(), GDSettingsDialog_CHOICE)) && J_X(J_X(java_array_length(J_F(this->choices))) > 0))) {
                return J_X(J_X(java_string_trim(J_L((*JAVA_AT(J_F(this->choices), J_X(java_double_to_int32(J_F(this->value)))))))));
            }
            return J_X(J_X(java_concat((J_X((J_X(J_F(this->value) == ((double) (J_X(java_double_to_int64(J_F(this->value)))))) ? J_X(java_string_of(J_X(java_double_to_int64(J_F(this->value))))) : J_X(java_string_of(J_F(this->value)))))), J_F(this->suffix))));
    }


JAVA_REFS_OF(GDSettingsDialog_Row, nullptr, JAVA_FIELD_OFFSET(GDSettingsDialog_Row, item), JAVA_FIELD_OFFSET(GDSettingsDialog_Row, caption), JAVA_FIELD_OFFSET(GDSettingsDialog_Row, category), JAVA_FIELD_OFFSET(GDSettingsDialog_Row, description), -1);

    

static void GDSettingsDialog_Row_staticInitBody(void) {
}

void GDSettingsDialog_Row_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDSettingsDialog$Row", GDSettingsDialog_Row_staticInitBody);
}

void GDSettingsDialog_Row_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSettingsDialog_Row", nullptr);
    java_register_class_name("GDSettingsDialog_Row", "org.allbinary.game.canvas.GDSettingsDialog$Row");
    registered = true;
}

static void GDSettingsDialog_Row_initFields(GDSettingsDialog_Row* this) {
        
        
        
        J_S(J_SET(this->description, ""));
}
    

    void GDSettingsDialog_Row_init(GDSettingsDialog_Row* this, GDSettingsDialog_Item* item, const char* caption, const char* category) {
    GDSettingsDialog_Row_register();
    GDSettingsDialog_Row_staticInit();
        GDSettingsDialog_Row_initFields(this);
            J_S(J_SET(this->item, item));
            J_S(J_SET(this->caption, caption));
            J_S(J_SET(this->category, category));
    }

    GDSettingsDialog_Row* GDSettingsDialog_Row_new(GDSettingsDialog_Item* item, const char* caption, const char* category) {
        GDSettingsDialog_Row* this = JAVA_NEW(GDSettingsDialog_Row);
        GDSettingsDialog_Row_init(this, item, caption, category);
        return this;
    }

