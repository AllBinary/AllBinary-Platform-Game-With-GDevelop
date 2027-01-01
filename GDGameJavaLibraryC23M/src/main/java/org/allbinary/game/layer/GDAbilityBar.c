// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDAbilityBar.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "javax/microedition/lcdui/Image.h"
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif


typedef struct GDAbilityBar_Slot GDAbilityBar_Slot;
struct GDAbilityBar_Slot {
    const char* id;
    const char* name;
    const char* key;
    int32_t icon;
    int64_t interval;
    int64_t deadline;
    int32_t maximum;
    int32_t charges;
    bool locked;
    bool highlighted;
    bool triggered;
    bool held;
};
extern const JavaRefs GDAbilityBar_Slot_refs;


GDAbilityBar_Slot* GDAbilityBar_Slot_new(void);
void GDAbilityBar_Slot_init(GDAbilityBar_Slot* this);
#define GDAbilityBar_Slot_new0 GDAbilityBar_Slot_new
#define GDAbilityBar_Slot_init0 GDAbilityBar_Slot_init
    
void GDAbilityBar_Slot_reset(GDAbilityBar_Slot* this);
    
void GDAbilityBar_Slot_advance(GDAbilityBar_Slot* this, int64_t now);
    
void GDAbilityBar_Slot_trigger(GDAbilityBar_Slot* this, int64_t now);
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDAbilityBar_Slot_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDAbilityBar_Slot_register(void);

    
    
    
GDAbilityBar* GDAbilityBar_EMPTY;
JAVA_REFS_OF(GDAbilityBar, nullptr, JAVA_FIELD_OFFSET(GDAbilityBar, slots), JAVA_FIELD_OFFSET(GDAbilityBar, icons), JAVA_FIELD_OFFSET(GDAbilityBar, startX), JAVA_FIELD_OFFSET(GDAbilityBar, startY), JAVA_FIELD_OFFSET(GDAbilityBar, stepX), JAVA_FIELD_OFFSET(GDAbilityBar, stepY), JAVA_FIELD_OFFSET(GDAbilityBar, size), JAVA_FIELD_OFFSET(GDAbilityBar, width), JAVA_FIELD_OFFSET(GDAbilityBar, height), JAVA_FIELD_OFFSET(GDAbilityBar, stride), JAVA_FIELD_OFFSET(GDAbilityBar, pixels), JAVA_FIELD_OFFSET(GDAbilityBar, useKeys), JAVA_FIELD_OFFSET(GDAbilityBar, time), -1);




static GDAbilityBar_Slot* GDAbilityBar_slot(GDAbilityBar* this, const char* id);














static int32_t GDAbilityBar_at(GDAbilityBar* this, int32_t x, int32_t y);


static void GDAbilityBar_draw(GDAbilityBar* this, Graphics* graphics, int32_t index, int32_t x, int32_t y, int32_t rows);

static void GDAbilityBar_label(GDAbilityBar* this, Graphics* graphics, const char* value, int32_t kind, int32_t x, int32_t y);


static void GDAbilityBar_staticInitBody(void) {
    J_S(J_SET(GDAbilityBar_EMPTY, J_X(GDAbilityBar_new())));
}

void GDAbilityBar_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDAbilityBar", GDAbilityBar_staticInitBody);
}

void GDAbilityBar_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDAbilityBar", nullptr);
    java_register_class_name("GDAbilityBar", "org.allbinary.game.layer.GDAbilityBar");
    java_register_method("GDAbilityBar", "<new>", (void*) GDAbilityBar_new);
    java_register_method("GDAbilityBar", "slot", (void*) GDAbilityBar_slot);
    java_register_method("GDAbilityBar", "slot(String|)", (void*) GDAbilityBar_slot);
    java_register_method("GDAbilityBar", "slot@2", (void*) GDAbilityBar_slot);
    java_register_method("GDAbilityBar", "add", (void*) GDAbilityBar_add);
    java_register_method("GDAbilityBar", "add(String|String|String|String|double|int|)", (void*) GDAbilityBar_add);
    java_register_method("GDAbilityBar", "add@7", (void*) GDAbilityBar_add);
    java_register_method("GDAbilityBar", "reset", (void*) GDAbilityBar_reset);
    java_register_method("GDAbilityBar", "reset()", (void*) GDAbilityBar_reset);
    java_register_method("GDAbilityBar", "reset@1", (void*) GDAbilityBar_reset);
    java_register_method("GDAbilityBar", "lock", (void*) GDAbilityBar_lock);
    java_register_method("GDAbilityBar", "lock(String|boolean|)", (void*) GDAbilityBar_lock);
    java_register_method("GDAbilityBar", "lock@3", (void*) GDAbilityBar_lock);
    java_register_method("GDAbilityBar", "highlight", (void*) GDAbilityBar_highlight);
    java_register_method("GDAbilityBar", "highlight(String|boolean|)", (void*) GDAbilityBar_highlight);
    java_register_method("GDAbilityBar", "highlight@3", (void*) GDAbilityBar_highlight);
    java_register_method("GDAbilityBar", "triggered", (void*) GDAbilityBar_triggered);
    java_register_method("GDAbilityBar", "triggered(String|)", (void*) GDAbilityBar_triggered);
    java_register_method("GDAbilityBar", "triggered@2", (void*) GDAbilityBar_triggered);
    java_register_method("GDAbilityBar", "locked", (void*) GDAbilityBar_locked);
    java_register_method("GDAbilityBar", "locked(String|)", (void*) GDAbilityBar_locked);
    java_register_method("GDAbilityBar", "locked@2", (void*) GDAbilityBar_locked);
    java_register_method("GDAbilityBar", "charges", (void*) GDAbilityBar_charges);
    java_register_method("GDAbilityBar", "charges(String|)", (void*) GDAbilityBar_charges);
    java_register_method("GDAbilityBar", "charges@2", (void*) GDAbilityBar_charges);
    java_register_method("GDAbilityBar", "count", (void*) GDAbilityBar_count);
    java_register_method("GDAbilityBar", "count()", (void*) GDAbilityBar_count);
    java_register_method("GDAbilityBar", "count@1", (void*) GDAbilityBar_count);
    java_register_method("GDAbilityBar", "key", (void*) GDAbilityBar_key);
    java_register_method("GDAbilityBar", "key(int|)", (void*) GDAbilityBar_key);
    java_register_method("GDAbilityBar", "key@2", (void*) GDAbilityBar_key);
    java_register_method("GDAbilityBar", "keys", (void*) GDAbilityBar_keys);
    java_register_method("GDAbilityBar", "keys()", (void*) GDAbilityBar_keys);
    java_register_method("GDAbilityBar", "keys@1", (void*) GDAbilityBar_keys);
    java_register_method("GDAbilityBar", "remaining", (void*) GDAbilityBar_remaining);
    java_register_method("GDAbilityBar", "remaining(String|)", (void*) GDAbilityBar_remaining);
    java_register_method("GDAbilityBar", "remaining@2", (void*) GDAbilityBar_remaining);
    java_register_method("GDAbilityBar", "begin", (void*) GDAbilityBar_begin);
    java_register_method("GDAbilityBar", "begin(long|)", (void*) GDAbilityBar_begin);
    java_register_method("GDAbilityBar", "begin@2", (void*) GDAbilityBar_begin);
    java_register_method("GDAbilityBar", "input", (void*) GDAbilityBar_input);
    java_register_method("GDAbilityBar", "input(int|boolean|boolean|)", (void*) GDAbilityBar_input);
    java_register_method("GDAbilityBar", "input@4", (void*) GDAbilityBar_input);
    java_register_method("GDAbilityBar", "at", (void*) GDAbilityBar_at);
    java_register_method("GDAbilityBar", "at(int|int|)", (void*) GDAbilityBar_at);
    java_register_method("GDAbilityBar", "at@3", (void*) GDAbilityBar_at);
    java_register_method("GDAbilityBar", "click", (void*) GDAbilityBar_click);
    java_register_method("GDAbilityBar", "click(int|int|int|int|)", (void*) GDAbilityBar_click);
    java_register_method("GDAbilityBar", "click@5", (void*) GDAbilityBar_click);
    java_register_method("GDAbilityBar", "draw", (void*) GDAbilityBar_draw);
    java_register_method("GDAbilityBar", "draw(Graphics|int|int|int|int|)", (void*) GDAbilityBar_draw);
    java_register_method("GDAbilityBar", "draw@6", (void*) GDAbilityBar_draw);
    java_register_method("GDAbilityBar", "label", (void*) GDAbilityBar_label);
    java_register_method("GDAbilityBar", "label(Graphics|String|int|int|int|)", (void*) GDAbilityBar_label);
    java_register_method("GDAbilityBar", "label@6", (void*) GDAbilityBar_label);
    java_register_method("GDAbilityBar", "paint", (void*) GDAbilityBar_paint);
    java_register_method("GDAbilityBar", "paint(Graphics|int|int|)", (void*) GDAbilityBar_paint);
    java_register_method("GDAbilityBar", "paint@4", (void*) GDAbilityBar_paint);
    registered = true;
}

static void GDAbilityBar_initFields(GDAbilityBar* this) {
    J_S(J_SET(this->slots, J_X(ArrayList_new())));
    J_S(J_SET(this->icons, J_X(ArrayList_new())));
    
    
    
    
    
    
    
    
    J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
}


void GDAbilityBar_init(GDAbilityBar* this) {
    GDAbilityBar_register();
    GDAbilityBar_staticInit();
    GDAbilityBar_initFields(this);
}

GDAbilityBar* GDAbilityBar_new(void) {
    GDAbilityBar* this = JAVA_NEW(GDAbilityBar);
    GDAbilityBar_init(this);
    return this;
}


void GDAbilityBar_init10(GDAbilityBar* this, const char* atlas, const char* names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys) {
    GDAbilityBar_register();
    GDAbilityBar_staticInit();
    GDAbilityBar_initFields(this);
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->startX, x));
        J_S(J_SET(this->startY, y));
        J_S(J_SET(this->size, size));
        J_S(J_SET(this->stepX, (vertical ? 0 : size + spacing)));
        J_S(J_SET(this->stepY, (vertical ? size + spacing : 0)));
        J_S(J_SET(this->useKeys, keys));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(java_string_split(names, ","))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char*, icon, java_iterator_7 == nullptr ? J_F(((const char**) java_iterable_7)[java_index_7]) : (const char*) java_iterator_next(java_iterator_7));
            J_S(ArrayList_add(J_F(this->icons), icon));
            }
        }
        J_VAR(Image*, image, J_X(GDWorldImage_load(atlas)));
        J_S(J_SET(this->stride, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); }))));
        J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, J_X(({ auto jo1 = J_X(J_F(this->stride)); jo1 * J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); })); }))))));
        J_S(({ auto jo2 = J_X(J_F(this->pixels)); auto jo3 = J_X(J_F(this->stride)); auto jo4 = J_X(J_F(this->stride)); ({ void* c23_receiver = (void*) (image); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, jo2, 0, jo3, 0, 0, jo4, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))); }); }));
}

GDAbilityBar* GDAbilityBar_new10(const char* atlas, const char* names, int32_t width, int32_t height, int32_t x, int32_t y, int32_t size, int32_t spacing, bool vertical, bool keys) {
    GDAbilityBar* this = JAVA_NEW(GDAbilityBar);
    GDAbilityBar_init10(this, atlas, names, width, height, x, y, size, spacing, vertical, keys);
    return this;
}


static GDAbilityBar_Slot* GDAbilityBar_slot(GDAbilityBar* this, const char* id) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->slots)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDAbilityBar_Slot*, slot, java_iterator_7 == nullptr ? J_F(((GDAbilityBar_Slot**) java_iterable_7)[java_index_7]) : (GDAbilityBar_Slot*) java_iterator_next(java_iterator_7));
            if (J_X(java_object_equals(J_F(slot->id), JAVA_BOX(id)))) {
                return J_X(slot);
            }
            }
        }
        java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Unknown ability ", id)))));
}


void GDAbilityBar_add(GDAbilityBar* this, const char* id, const char* name, const char* icon, const char* key, double seconds, int32_t maximum) {
        if (J_X(this == J_LS(GDAbilityBar_staticInit(), GDAbilityBar_EMPTY))) {
            java_throw(J_X(java_exception_new("IllegalStateException", "Uninitialized ability bar")));
        }
        bool found = false;
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->slots)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDAbilityBar_Slot*, existing, java_iterator_7 == nullptr ? J_F(((GDAbilityBar_Slot**) java_iterable_7)[java_index_7]) : (GDAbilityBar_Slot*) java_iterator_next(java_iterator_7));
            if (J_X(java_object_equals(J_F(existing->id), JAVA_BOX(id)))) {
                found = true;
                break;
            }
            }
        }
        J_VAR(GDAbilityBar_Slot*, slot, J_X((found ? J_X(GDAbilityBar_slot(this, id)) : J_X(GDAbilityBar_Slot_new()))));
        J_S(J_SET(slot->id, id));
        J_S(J_SET(slot->name, name));
        J_S(J_SET(slot->key, key));
        J_S(J_SET(slot->icon, J_X(ArrayList_indexOf(J_F(this->icons), icon))));
        if (J_X(J_F(slot->icon) < 0)) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Missing ability icon ", icon)))));
        }
        J_S(J_SET(slot->interval, J_X(JAVA_MAX(0LL, J_X(JAVA_ROUND(seconds * 1000.0))))));
        J_S(J_SET(slot->maximum, J_X(JAVA_MAX(0, maximum))));
        J_S(({ void* c23_receiver = (void*) (slot); ((typeof(&GDAbilityBar_Slot_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDAbilityBar_Slot_reset))(c23_receiver); }));
        if (!found) {
            J_S(ArrayList_add(J_F(this->slots), slot));
        }
}


void GDAbilityBar_reset(GDAbilityBar* this) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->slots)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDAbilityBar_Slot*, item, java_iterator_7 == nullptr ? J_F(((GDAbilityBar_Slot**) java_iterable_7)[java_index_7]) : (GDAbilityBar_Slot*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (item); ((typeof(&GDAbilityBar_Slot_reset)) java_virtual_method(c23_receiver, "reset", "reset()", (void*) &GDAbilityBar_Slot_reset))(c23_receiver); }));
            }
        }
}


void GDAbilityBar_lock(GDAbilityBar* this, const char* id, bool locked) {
        J_S(({ auto jo1 = J_X(J_X(GDAbilityBar_slot(this, id))); J_SET(jo1->locked, locked); }));
}


void GDAbilityBar_highlight(GDAbilityBar* this, const char* id, bool active) {
        J_S(J_SET(J_X(GDAbilityBar_slot(this, id))->highlighted, active));
}


bool GDAbilityBar_triggered(GDAbilityBar* this, const char* id) {
        return J_X(J_L(J_X(GDAbilityBar_slot(this, id))->triggered));
}


bool GDAbilityBar_locked(GDAbilityBar* this, const char* id) {
        return J_X(J_L(J_X(GDAbilityBar_slot(this, id))->locked));
}


int32_t GDAbilityBar_charges(GDAbilityBar* this, const char* id) {
        return J_X(J_L(J_X(GDAbilityBar_slot(this, id))->charges));
}


int32_t GDAbilityBar_count(GDAbilityBar* this) {
        return J_X(J_X(ArrayList_size(J_F(this->slots))));
}


const char* GDAbilityBar_key(GDAbilityBar* this, int32_t index) {
        return J_X(J_L((J_X(((GDAbilityBar_Slot*) J_X(ArrayList_get(J_F(this->slots), index)))))->key));
}


bool GDAbilityBar_keys(GDAbilityBar* this) {
        return J_X(J_F(this->useKeys));
}


int64_t GDAbilityBar_remaining(GDAbilityBar* this, const char* id) {
        return J_X(J_X(JAVA_MAX(0, J_X(({ auto jo1 = J_X(J_L(J_X(GDAbilityBar_slot(this, id))->deadline)); jo1 - J_F(this->time); })))));
}


void GDAbilityBar_begin(GDAbilityBar* this, int64_t now) {
        J_S(J_SET(this->time, now));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->slots)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDAbilityBar_Slot*, item, java_iterator_7 == nullptr ? J_F(((GDAbilityBar_Slot**) java_iterable_7)[java_index_7]) : (GDAbilityBar_Slot*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (item); ((typeof(&GDAbilityBar_Slot_advance)) java_virtual_method(c23_receiver, "advance", "advance(long|)", (void*) &GDAbilityBar_Slot_advance))(c23_receiver, now); }));
            }
        }
}


void GDAbilityBar_input(GDAbilityBar* this, int32_t index, bool held, bool pressed) {
        J_VAR(GDAbilityBar_Slot*, slot, J_X(ArrayList_get(J_F(this->slots), index)));
        if (J_X(pressed || (J_X(held && J_X(!J_F(slot->held)))))) {
            J_S(({ void* c23_receiver = (void*) (slot); ((typeof(&GDAbilityBar_Slot_trigger)) java_virtual_method(c23_receiver, "trigger", "trigger(long|)", (void*) &GDAbilityBar_Slot_trigger))(c23_receiver, J_F(this->time)); }));
        }
        J_S(J_SET(slot->held, held));
}


static int32_t GDAbilityBar_at(GDAbilityBar* this, int32_t x, int32_t y) {
        for (int32_t index = 0; J_X(index < J_X(ArrayList_size(J_F(this->slots)))); index++) {
            int32_t dx = J_X(J_X(J_X(x - J_F(this->startX)) - J_X(index * J_F(this->stepX))));
            int32_t dy = J_X(J_X(J_X(y - J_F(this->startY)) - J_X(index * J_F(this->stepY))));
            if (J_X(J_X(J_X(dx >= 0 && J_X(dx < J_F(this->size))) && dy >= 0) && J_X(dy < J_F(this->size)))) {
                return index;
            }
        }
        return -1;
}


void GDAbilityBar_click(GDAbilityBar* this, int32_t x1, int32_t y1, int32_t x2, int32_t y2) {
        int32_t index = J_X(J_X(GDAbilityBar_at(this, x1, y1)));
        if (J_X(index >= 0 && J_X(index == J_X(GDAbilityBar_at(this, x2, y2))))) {
            J_S(JAVA_ORDERED_CALL({ auto jo1 = J_X(J_X(ArrayList_get(J_F(this->slots), index))); JAVA_CALL(jo1, trigger, J_F(this->time)); }));
        }
}


static void GDAbilityBar_draw(GDAbilityBar* this, Graphics* graphics, int32_t index, int32_t x, int32_t y, int32_t rows) {
        int32_t start = J_X(J_X(J_F(this->size) - rows));
        if (rows > 0) {
            int32_t offset = J_X(J_X(J_X((J_X(J_X(J_F(this->height) + J_X(index / 4 * J_F(this->size))) + start)) * J_F(this->stride)) + J_X(index % 4 * J_F(this->size))));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), offset, J_F(this->stride), x, y + start, J_F(this->size), rows, true); }));
        }
}


static void GDAbilityBar_label(GDAbilityBar* this, Graphics* graphics, const char* value, int32_t kind, int32_t x, int32_t y) {
        int32_t first = J_X(J_X(({ auto jo1 = J_X(J_F(this->height)); jo1 + J_X(({ auto jo2 = J_X(J_F(this->size)); jo2 * (J_X((J_X(J_X(ArrayList_size(J_F(this->icons))) + 6)) / 4)); })); })));
        for (int32_t i = 0; J_X(i < J_X(((int32_t) strlen(value)))); i++) {
            int32_t glyph = J_X(J_X(java_string_indexOf("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", J_X(((uint16_t) toupper(J_X(java_string_charAt(value, i))))))));
            if (glyph < 0) {
                continue;
            }
            int32_t offset = J_X(J_X(J_X((first + (kind + glyph / 10) * 30) * J_F(this->stride)) + glyph % 10 * 28));
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), offset, J_F(this->stride), x + i * 16, y, 28, 30, true); }));
        }
}


void GDAbilityBar_paint(GDAbilityBar* this, Graphics* graphics, int32_t x, int32_t y) {
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), 0, J_F(this->stride), x, y, J_F(this->width), J_F(this->height), true); }));
        for (int32_t index = 0; J_X(index < J_X(ArrayList_size(J_F(this->slots)))); index++) {
            J_VAR(GDAbilityBar_Slot*, slot, J_X(ArrayList_get(J_F(this->slots), index)));
            int32_t left = J_X(J_X(J_X(x + J_F(this->startX)) + J_X(index * J_F(this->stepX))));
            int32_t top = J_X(J_X(J_X(y + J_F(this->startY)) + J_X(index * J_F(this->stepY))));
            J_S(GDAbilityBar_draw(this, graphics, J_F(slot->icon), left, top, J_F(this->size)));
            if (J_F(slot->highlighted)) {
                J_S(({ auto jo1 = J_X(J_X(J_X(ArrayList_size(J_F(this->icons))) + 1)); GDAbilityBar_draw(this, graphics, jo1, left, top, J_F(this->size)); }));
            }
            if (J_F(slot->locked)) {
                J_S(({ auto jo2 = J_X(J_X(ArrayList_size(J_F(this->icons)))); GDAbilityBar_draw(this, graphics, jo2, left, top, J_F(this->size)); }));
            }
            int64_t remaining = J_X(J_X(JAVA_MAX(0, J_X(J_F(slot->deadline) - J_F(this->time)))));
            if (J_X(remaining > 0LL && J_X(J_F(slot->interval) > 0))) {
                J_S(({ auto jo3 = J_X(J_X(J_X(ArrayList_size(J_F(this->icons))) + 2)); GDAbilityBar_draw(this, graphics, jo3, left, top, J_X(JAVA_TO_INT32(J_X(JAVA_MIN(J_F(this->size), J_X(JAVA_DIVIDE(J_X(remaining * ((int64_t) J_F(this->size))), J_F(slot->interval)))))))); }));
                J_S(GDAbilityBar_label(this, graphics, J_X(java_string_of((remaining + 999LL) / 1000LL)), 5, J_X(J_X(left + J_X(J_F(this->size) / 2)) - 14), J_X(J_X(top + J_X(J_F(this->size) / 2)) - 12)));
            }
            if (J_F(this->useKeys)) {
                J_S(GDAbilityBar_label(this, graphics, J_F(slot->key), 0, left, top - 3));
            }
            if (J_X(J_F(slot->maximum) > 0)) {
                J_S(GDAbilityBar_label(this, graphics, J_X(java_string_of(J_F(slot->charges))), 4, J_X(J_X(left + J_F(this->size)) - 29), J_X(J_X(top + J_F(this->size)) - 31)));
            }
        }
}


JAVA_REFS_OF(GDAbilityBar_Slot, nullptr, JAVA_FIELD_OFFSET(GDAbilityBar_Slot, id), JAVA_FIELD_OFFSET(GDAbilityBar_Slot, name), JAVA_FIELD_OFFSET(GDAbilityBar_Slot, key), JAVA_FIELD_OFFSET(GDAbilityBar_Slot, icon), JAVA_FIELD_OFFSET(GDAbilityBar_Slot, interval), JAVA_FIELD_OFFSET(GDAbilityBar_Slot, deadline), JAVA_FIELD_OFFSET(GDAbilityBar_Slot, maximum), JAVA_FIELD_OFFSET(GDAbilityBar_Slot, charges), JAVA_FIELD_OFFSET(GDAbilityBar_Slot, locked), JAVA_FIELD_OFFSET(GDAbilityBar_Slot, highlighted), JAVA_FIELD_OFFSET(GDAbilityBar_Slot, triggered), JAVA_FIELD_OFFSET(GDAbilityBar_Slot, held), -1);

    
    
    

static void GDAbilityBar_Slot_staticInitBody(void) {
}

void GDAbilityBar_Slot_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDAbilityBar$Slot", GDAbilityBar_Slot_staticInitBody);
}

void GDAbilityBar_Slot_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDAbilityBar_Slot", nullptr);
    java_register_class_name("GDAbilityBar_Slot", "org.allbinary.game.layer.GDAbilityBar$Slot");
    java_register_method("GDAbilityBar_Slot", "<new>", (void*) GDAbilityBar_Slot_new);
    java_register_method("GDAbilityBar_Slot", "reset", (void*) GDAbilityBar_Slot_reset);
    java_register_method("GDAbilityBar_Slot", "reset()", (void*) GDAbilityBar_Slot_reset);
    java_register_method("GDAbilityBar_Slot", "reset@1", (void*) GDAbilityBar_Slot_reset);
    java_register_method("GDAbilityBar_Slot", "advance", (void*) GDAbilityBar_Slot_advance);
    java_register_method("GDAbilityBar_Slot", "advance(long|)", (void*) GDAbilityBar_Slot_advance);
    java_register_method("GDAbilityBar_Slot", "advance@2", (void*) GDAbilityBar_Slot_advance);
    java_register_method("GDAbilityBar_Slot", "trigger", (void*) GDAbilityBar_Slot_trigger);
    java_register_method("GDAbilityBar_Slot", "trigger(long|)", (void*) GDAbilityBar_Slot_trigger);
    java_register_method("GDAbilityBar_Slot", "trigger@2", (void*) GDAbilityBar_Slot_trigger);
    registered = true;
}

static void GDAbilityBar_Slot_initFields(GDAbilityBar_Slot* this) {
        J_S(J_SET(this->id, ""));
        J_S(J_SET(this->name, ""));
        J_S(J_SET(this->key, ""));
        
        
        
        
        
        
        
        
        
}

void GDAbilityBar_Slot_init(GDAbilityBar_Slot* this) {
    GDAbilityBar_Slot_register();
    GDAbilityBar_Slot_staticInit();
    GDAbilityBar_Slot_initFields(this);
}

GDAbilityBar_Slot* GDAbilityBar_Slot_new(void) {
    GDAbilityBar_Slot* this = JAVA_NEW(GDAbilityBar_Slot);
    GDAbilityBar_Slot_init(this);
    return this;
}
    

    void GDAbilityBar_Slot_reset(GDAbilityBar_Slot* this) {
            J_S(J_SET(this->deadline, 0LL));
            J_S(J_SET(this->charges, J_F(this->maximum)));
    }
    

    void GDAbilityBar_Slot_advance(GDAbilityBar_Slot* this, int64_t now) {
            J_S(J_SET(this->triggered, false));
            if (J_X(J_X(J_F(this->deadline) == 0LL) || J_X(J_F(this->deadline) > now))) {
                return;
            }
            if (J_X(J_X(J_F(this->maximum) > 0) && J_X(J_F(this->charges) < J_F(this->maximum)))) {
                this->charges++;
            }
            J_S(J_SET(this->deadline, J_X((J_X(J_F(this->charges) < J_F(this->maximum)) ? J_X(now + J_F(this->interval)) : 0))));
    }
    

    void GDAbilityBar_Slot_trigger(GDAbilityBar_Slot* this, int64_t now) {
            if (J_X(J_X(J_F(this->locked) || J_F(this->triggered)) || (J_X(((bool) (J_X(J_F(this->maximum) == 0) ? J_X(J_F(this->deadline) > now) : J_X(J_F(this->charges) == 0))))))) {
                return;
            }
            if (J_X(J_F(this->maximum) > 0)) {
                this->charges--;
            }
            if (J_X(J_X(J_F(this->interval) > 0LL) && J_X(J_F(this->deadline) == 0LL))) {
                J_S(J_SET(this->deadline, J_X(now + J_F(this->interval))));
            }
            J_S(J_SET(this->triggered, true));
    }

