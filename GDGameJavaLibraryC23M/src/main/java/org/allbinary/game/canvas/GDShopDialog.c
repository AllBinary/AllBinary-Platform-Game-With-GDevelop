// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDShopDialog.h"
#include "javax/microedition/lcdui/Font.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/GDWorldImage.h"
#include "org/json/me/JSONObject.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSettingsDialog.h")
#include "org/allbinary/game/canvas/GDSettingsDialog.h"
#endif
#if __has_include("javax/microedition/lcdui/Font.h")
#include "javax/microedition/lcdui/Font.h"
#endif


    
    
    
GDShopDialog* GDShopDialog_EMPTY;
JAVA_REFS_OF(GDShopDialog, nullptr, JAVA_FIELD_OFFSET(GDShopDialog, items), JAVA_FIELD_OFFSET(GDShopDialog, groups), JAVA_FIELD_OFFSET(GDShopDialog, byId), JAVA_FIELD_OFFSET(GDShopDialog, equipped), JAVA_FIELD_OFFSET(GDShopDialog, balances), JAVA_FIELD_OFFSET(GDShopDialog, icons), JAVA_FIELD_OFFSET(GDShopDialog, bounds), JAVA_FIELD_OFFSET(GDShopDialog, title), JAVA_FIELD_OFFSET(GDShopDialog, counter), JAVA_FIELD_OFFSET(GDShopDialog, autoEquip), JAVA_FIELD_OFFSET(GDShopDialog, page), JAVA_FIELD_OFFSET(GDShopDialog, offset), JAVA_FIELD_OFFSET(GDShopDialog, amount), JAVA_FIELD_OFFSET(GDShopDialog, last), JAVA_FIELD_OFFSET(GDShopDialog, closed), JAVA_FIELD_OFFSET(GDShopDialog, bought), JAVA_FIELD_OFFSET(GDShopDialog, failure), -1);























static void GDShopDialog_spendTokens(GDShopDialog* this, GDShopDialog_Item* item);

static bool GDShopDialog_current(GDShopDialog* this, GDShopDialog_Item* item);

static int32_t GDShopDialog_columns(GDShopDialog* this);

static int32_t GDShopDialog_rowHeight(GDShopDialog* this);

static int32_t GDShopDialog_capacity(GDShopDialog* this);

static int32_t GDShopDialog_left(GDShopDialog* this, int32_t index);

static int32_t GDShopDialog_top(GDShopDialog* this, int32_t index);

static int32_t GDShopDialog_visibleCount(GDShopDialog* this);


static void GDShopDialog_glyph(GDShopDialog* this, Graphics* g, const char* key, int32_t x, int32_t y, int32_t size);

static void GDShopDialog_paintRow(GDShopDialog* this, Graphics* g, GDShopDialog_Item* item, int32_t left, int32_t top);



static void GDShopDialog_staticInitBody(void) {
    J_S(J_SET(GDShopDialog_EMPTY, J_X(GDShopDialog_new("", false, false, J_X(JAVA_ARRAY_NEW(int32_t, 0))))));
}

void GDShopDialog_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDShopDialog", GDShopDialog_staticInitBody);
}

void GDShopDialog_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDShopDialog", nullptr);
    java_register_class_name("GDShopDialog", "org.allbinary.game.canvas.GDShopDialog");
    java_register_method("GDShopDialog", "icon", (void*) GDShopDialog_icon);
    java_register_method("GDShopDialog", "icon(String|GDWorldImage[]|)", (void*) GDShopDialog_icon);
    java_register_method("GDShopDialog", "icon@3", (void*) GDShopDialog_icon);
    java_register_method("GDShopDialog", "money", (void*) GDShopDialog_money2);
    java_register_method("GDShopDialog", "money(String|)", (void*) GDShopDialog_money2);
    java_register_method("GDShopDialog", "money@2", (void*) GDShopDialog_money2);
    java_register_method("GDShopDialog", "amount", (void*) GDShopDialog_amount1);
    java_register_method("GDShopDialog", "amount()", (void*) GDShopDialog_amount1);
    java_register_method("GDShopDialog", "amount@1", (void*) GDShopDialog_amount1);
    java_register_method("GDShopDialog", "count", (void*) GDShopDialog_count);
    java_register_method("GDShopDialog", "count()", (void*) GDShopDialog_count);
    java_register_method("GDShopDialog", "count@1", (void*) GDShopDialog_count);
    java_register_method("GDShopDialog", "level", (void*) GDShopDialog_level);
    java_register_method("GDShopDialog", "level(String|)", (void*) GDShopDialog_level);
    java_register_method("GDShopDialog", "level@2", (void*) GDShopDialog_level);
    java_register_method("GDShopDialog", "image", (void*) GDShopDialog_image);
    java_register_method("GDShopDialog", "image(String|)", (void*) GDShopDialog_image);
    java_register_method("GDShopDialog", "image@2", (void*) GDShopDialog_image);
    java_register_method("GDShopDialog", "equipped", (void*) GDShopDialog_equipped);
    java_register_method("GDShopDialog", "equipped(String|)", (void*) GDShopDialog_equipped);
    java_register_method("GDShopDialog", "equipped@2", (void*) GDShopDialog_equipped);
    java_register_method("GDShopDialog", "failure", (void*) GDShopDialog_failure);
    java_register_method("GDShopDialog", "failure()", (void*) GDShopDialog_failure);
    java_register_method("GDShopDialog", "failure@1", (void*) GDShopDialog_failure);
    java_register_method("GDShopDialog", "bought", (void*) GDShopDialog_bought);
    java_register_method("GDShopDialog", "bought()", (void*) GDShopDialog_bought);
    java_register_method("GDShopDialog", "bought@1", (void*) GDShopDialog_bought);
    java_register_method("GDShopDialog", "closed", (void*) GDShopDialog_closed);
    java_register_method("GDShopDialog", "closed(long|)", (void*) GDShopDialog_closed);
    java_register_method("GDShopDialog", "closed@2", (void*) GDShopDialog_closed);
    java_register_method("GDShopDialog", "known", (void*) GDShopDialog_known);
    java_register_method("GDShopDialog", "known(String|)", (void*) GDShopDialog_known);
    java_register_method("GDShopDialog", "known@2", (void*) GDShopDialog_known);
    java_register_method("GDShopDialog", "item", (void*) GDShopDialog_item);
    java_register_method("GDShopDialog", "item(String|)", (void*) GDShopDialog_item);
    java_register_method("GDShopDialog", "item@2", (void*) GDShopDialog_item);
    java_register_method("GDShopDialog", "money(String|int|)", (void*) GDShopDialog_money3);
    java_register_method("GDShopDialog", "money@3", (void*) GDShopDialog_money3);
    java_register_method("GDShopDialog", "amount(int|)", (void*) GDShopDialog_amount2);
    java_register_method("GDShopDialog", "amount@2", (void*) GDShopDialog_amount2);
    java_register_method("GDShopDialog", "reset", (void*) GDShopDialog_reset);
    java_register_method("GDShopDialog", "reset(GDGameLayer|)", (void*) GDShopDialog_reset);
    java_register_method("GDShopDialog", "reset@2", (void*) GDShopDialog_reset);
    java_register_method("GDShopDialog", "add", (void*) GDShopDialog_add);
    java_register_method("GDShopDialog", "add(String|String|String|int|String|String|)", (void*) GDShopDialog_add);
    java_register_method("GDShopDialog", "add@7", (void*) GDShopDialog_add);
    java_register_method("GDShopDialog", "equip", (void*) GDShopDialog_equip);
    java_register_method("GDShopDialog", "equip(GDShopDialog_Item|)", (void*) GDShopDialog_equip);
    java_register_method("GDShopDialog", "equip@2", (void*) GDShopDialog_equip);
    java_register_method("GDShopDialog", "save", (void*) GDShopDialog_save);
    java_register_method("GDShopDialog", "save()", (void*) GDShopDialog_save);
    java_register_method("GDShopDialog", "save@1", (void*) GDShopDialog_save);
    java_register_method("GDShopDialog", "load", (void*) GDShopDialog_load);
    java_register_method("GDShopDialog", "load(String|)", (void*) GDShopDialog_load);
    java_register_method("GDShopDialog", "load@2", (void*) GDShopDialog_load);
    java_register_method("GDShopDialog", "open", (void*) GDShopDialog_open);
    java_register_method("GDShopDialog", "open(GDGameLayer|long|)", (void*) GDShopDialog_open);
    java_register_method("GDShopDialog", "open@3", (void*) GDShopDialog_open);
    java_register_method("GDShopDialog", "spendTokens", (void*) GDShopDialog_spendTokens);
    java_register_method("GDShopDialog", "spendTokens(GDShopDialog_Item|)", (void*) GDShopDialog_spendTokens);
    java_register_method("GDShopDialog", "spendTokens@2", (void*) GDShopDialog_spendTokens);
    java_register_method("GDShopDialog", "current", (void*) GDShopDialog_current);
    java_register_method("GDShopDialog", "current(GDShopDialog_Item|)", (void*) GDShopDialog_current);
    java_register_method("GDShopDialog", "current@2", (void*) GDShopDialog_current);
    java_register_method("GDShopDialog", "columns", (void*) GDShopDialog_columns);
    java_register_method("GDShopDialog", "columns()", (void*) GDShopDialog_columns);
    java_register_method("GDShopDialog", "columns@1", (void*) GDShopDialog_columns);
    java_register_method("GDShopDialog", "rowHeight", (void*) GDShopDialog_rowHeight);
    java_register_method("GDShopDialog", "rowHeight()", (void*) GDShopDialog_rowHeight);
    java_register_method("GDShopDialog", "rowHeight@1", (void*) GDShopDialog_rowHeight);
    java_register_method("GDShopDialog", "capacity", (void*) GDShopDialog_capacity);
    java_register_method("GDShopDialog", "capacity()", (void*) GDShopDialog_capacity);
    java_register_method("GDShopDialog", "capacity@1", (void*) GDShopDialog_capacity);
    java_register_method("GDShopDialog", "left", (void*) GDShopDialog_left);
    java_register_method("GDShopDialog", "left(int|)", (void*) GDShopDialog_left);
    java_register_method("GDShopDialog", "left@2", (void*) GDShopDialog_left);
    java_register_method("GDShopDialog", "top", (void*) GDShopDialog_top);
    java_register_method("GDShopDialog", "top(int|)", (void*) GDShopDialog_top);
    java_register_method("GDShopDialog", "top@2", (void*) GDShopDialog_top);
    java_register_method("GDShopDialog", "visibleCount", (void*) GDShopDialog_visibleCount);
    java_register_method("GDShopDialog", "visibleCount()", (void*) GDShopDialog_visibleCount);
    java_register_method("GDShopDialog", "visibleCount@1", (void*) GDShopDialog_visibleCount);
    java_register_method("GDShopDialog", "input", (void*) GDShopDialog_input);
    java_register_method("GDShopDialog", "input(GDInstructionState|GDGameLayer|)", (void*) GDShopDialog_input);
    java_register_method("GDShopDialog", "input@3", (void*) GDShopDialog_input);
    java_register_method("GDShopDialog", "glyph", (void*) GDShopDialog_glyph);
    java_register_method("GDShopDialog", "glyph(Graphics|String|int|int|int|)", (void*) GDShopDialog_glyph);
    java_register_method("GDShopDialog", "glyph@6", (void*) GDShopDialog_glyph);
    java_register_method("GDShopDialog", "paintRow", (void*) GDShopDialog_paintRow);
    java_register_method("GDShopDialog", "paintRow(Graphics|GDShopDialog_Item|int|int|)", (void*) GDShopDialog_paintRow);
    java_register_method("GDShopDialog", "paintRow@5", (void*) GDShopDialog_paintRow);
    java_register_method("GDShopDialog", "paint", (void*) GDShopDialog_paint);
    java_register_method("GDShopDialog", "paint(Graphics|int|int|)", (void*) GDShopDialog_paint);
    java_register_method("GDShopDialog", "paint@4", (void*) GDShopDialog_paint);
    registered = true;
}

static void GDShopDialog_initFields(GDShopDialog* this) {
    J_S(J_SET(this->items, J_X(ArrayList_new())));
    J_S(J_SET(this->groups, J_X(ArrayList_new())));
    J_S(J_SET(this->byId, J_X(HashMap_new())));
    J_S(J_SET(this->equipped, J_X(HashMap_new())));
    J_S(J_SET(this->balances, J_X(HashMap_new())));
    J_S(J_SET(this->icons, J_X(HashMap_new())));
    
    
    
    
    
    
    
    J_S(J_SET(this->last, ((int64_t) (-1))));
    J_S(J_SET(this->closed, ((int64_t) (-1))));
    J_S(J_SET(this->bought, ""));
    J_S(J_SET(this->failure, ""));
}


void GDShopDialog_init(GDShopDialog* this, const char* title, bool counter, bool autoEquip, int32_t* bounds) {
    GDShopDialog_register();
    GDShopDialog_staticInit();
    GDShopDialog_initFields(this);
        J_S(J_SET(this->title, title));
        J_S(J_SET(this->counter, counter));
        J_S(J_SET(this->autoEquip, autoEquip));
        J_S(J_SET(this->bounds, bounds));
}

GDShopDialog* GDShopDialog_new(const char* title, bool counter, bool autoEquip, int32_t* bounds) {
    GDShopDialog* this = JAVA_NEW(GDShopDialog);
    GDShopDialog_init(this, title, counter, autoEquip, bounds);
    return this;
}


void GDShopDialog_icon(GDShopDialog* this, const char* key, GDWorldImage** texture) {
        J_S(HashMap_put(J_F(this->icons), key, texture));
}


int32_t GDShopDialog_money2(GDShopDialog* this, const char* currency) {
        return J_X(J_X(((int32_t) java_unbox_int64_nullable(J_X(HashMap_getOrDefault(J_F(this->balances), currency, 0))))));
}


int32_t GDShopDialog_amount1(GDShopDialog* this) {
        return J_X(J_F(this->amount));
}


int32_t GDShopDialog_count(GDShopDialog* this) {
        return J_X(J_X(ArrayList_size(J_F(this->items))));
}


int32_t GDShopDialog_level(GDShopDialog* this, const char* id) {
        return J_X(J_X((J_X(HashMap_containsKey(J_F(this->byId), id)) ? J_L((J_X(((GDShopDialog_Item*) J_X(HashMap_get(J_F(this->byId), id)))))->level) : 0)));
}


const char* GDShopDialog_image(GDShopDialog* this, const char* id) {
        return J_X(J_X((J_X(HashMap_containsKey(J_F(this->byId), id)) ? J_L((J_X(((GDShopDialog_Item*) J_X(HashMap_get(J_F(this->byId), id)))))->icon) : "")));
}


const char* GDShopDialog_equipped(GDShopDialog* this, const char* group) {
        return J_X(J_X(HashMap_getOrDefault(J_F(this->equipped), group, "")));
}


const char* GDShopDialog_failure(GDShopDialog* this) {
        return J_X(J_F(this->failure));
}


const char* GDShopDialog_bought(GDShopDialog* this) {
        return J_X(J_F(this->bought));
}


bool GDShopDialog_closed(GDShopDialog* this, int64_t frame) {
        return J_X(J_X(J_F(this->closed) == frame));
}


bool GDShopDialog_known(GDShopDialog* this, const char* id) {
        return J_X(J_X(HashMap_containsKey(J_F(this->byId), id)));
}


GDShopDialog_Item* GDShopDialog_item(GDShopDialog* this, const char* id) {
        return J_X(J_X(HashMap_get(J_F(this->byId), id)));
}


// Java overloaded method: C needs a different name
void GDShopDialog_money3(GDShopDialog* this, const char* currency, int32_t total) {
        J_S(HashMap_put(J_F(this->balances), currency, J_X(JAVA_MAX(0, total))));
}


// Java overloaded method: C needs a different name
void GDShopDialog_amount2(GDShopDialog* this, int32_t total) {
        J_S(J_SET(this->amount, J_X(JAVA_MAX(0, total))));
}


void GDShopDialog_reset(GDShopDialog* this, GDGameLayer* layer) {
        J_S(ArrayList_clear(J_F(this->items)));
        J_S(ArrayList_clear(J_F(this->groups)));
        J_S(HashMap_clear(J_F(this->byId)));
        J_S(HashMap_clear(J_F(this->equipped)));
        J_S(HashMap_clear(J_F(this->balances)));
        J_S(J_SET(this->amount, 0));
        J_S(J_SET(this->closed, ((int64_t) (-1))));
        J_S(J_SET(this->last, ((int64_t) (-1))));
        J_S(J_SET(this->bought, ""));
        J_S(J_SET(this->failure, ""));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_setVisible)) java_virtual_method(c23_receiver, "setVisible", "setVisible(boolean|)", (void*) &AllBinaryLayer_setVisible))(c23_receiver, J_F(this->counter)); }));
}


void GDShopDialog_add(GDShopDialog* this, const char* id, const char* title, const char* description, int32_t price, const char* icon, const char* category) {
        if (J_X(J_X((id[0] == '\0')) || J_X(HashMap_containsKey(J_F(this->byId), id)))) {
            return;
        }
        J_VAR(GDShopDialog_Item*, item, J_X(GDShopDialog_Item_new(id, title, description, price, icon, category)));
        J_S(ArrayList_add(J_F(this->items), item));
        J_S(HashMap_put(J_F(this->byId), id, item));
        if (J_X(!J_X(ArrayList_contains(J_F(this->groups), category)))) {
            J_S(ArrayList_add(J_F(this->groups), category));
        }
}


void GDShopDialog_equip(GDShopDialog* this, GDShopDialog_Item* item) {
        if (J_X(J_F(item->equip) && J_X(J_F(item->level) > 0))) {
            J_S(HashMap_put(J_F(this->equipped), J_F(item->category), J_F(item->id)));
        }
}


// throws Exception
const char* GDShopDialog_save(GDShopDialog* this) {
        J_VAR(JSONObject*, data, J_X(JSONObject_new()));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->items)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDShopDialog_Item*, item, java_iterator_7 == nullptr ? J_F(((GDShopDialog_Item**) java_iterable_7)[java_index_7]) : (GDShopDialog_Item*) java_iterator_next(java_iterator_7));
            if (J_X(J_F(item->level) <= 0)) {
                continue;
            }
            J_VAR(JSONObject*, state, J_X(JSONObject_new()));
            J_S(JSONObject_put(state, "level", J_F(item->level)));
            J_S(JSONObject_put(state, "equipped", J_X(({ auto jo1 = J_X(J_F(item->id)); java_object_equals(jo1, JAVA_BOX(J_X(((typeof(&GDShopDialog_equipped)) java_virtual_method(this, "equipped", "equipped(String|)", (void*) &GDShopDialog_equipped))(this, J_F(item->category))))); }))));
            J_S(JSONObject_put(data, J_F(item->id), J_X(JAVA_BOX(state))));
            }
        }
        return J_X(J_X(java_to_string(data)));
}


// throws Exception
void GDShopDialog_load(GDShopDialog* this, const char* saved) {
        if (J_X((saved[0] == '\0'))) {
            return;
        }
        J_VAR(JSONObject*, data, J_X(JSONObject_new1_3(saved)));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->items)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDShopDialog_Item*, item, java_iterator_7 == nullptr ? J_F(((GDShopDialog_Item**) java_iterable_7)[java_index_7]) : (GDShopDialog_Item*) java_iterator_next(java_iterator_7));
            if (J_X(!J_X(({ void* c23_receiver = (void*) (data); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(item->id)); })))) {
                continue;
            }
            J_VAR(JSONObject*, fields, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, J_F(item->id)); })));
            J_S(J_SET(item->level, J_X(JAVA_MAX(0, J_X(({ void* c23_receiver = (void*) (fields); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, "level"); }))))));
            if (J_X(({ void* c23_receiver = (void*) (fields); ((typeof(&JSONObject_getBoolean)) java_virtual_method(c23_receiver, "getBoolean", "getBoolean(String|)", (void*) &JSONObject_getBoolean))(c23_receiver, "equipped"); }))) {
                J_S(((typeof(&GDShopDialog_equip)) java_virtual_method(this, "equip", "equip(GDShopDialog_Item|)", (void*) &GDShopDialog_equip))(this, item));
            }
            }
        }
}


void GDShopDialog_open(GDShopDialog* this, GDGameLayer* layer, int64_t frame) {
        J_S(J_SET(this->page, 0));
        J_S(J_SET(this->offset, 0));
        J_S(J_SET(this->bought, ""));
        J_S(J_SET(this->failure, ""));
        J_S(J_SET(this->last, frame));
        J_S(J_SET(this->closed, ((int64_t) (-1))));
        J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_setVisible)) java_virtual_method(c23_receiver, "setVisible", "setVisible(boolean|)", (void*) &AllBinaryLayer_setVisible))(c23_receiver, true); }));
}


static void GDShopDialog_spendTokens(GDShopDialog* this, GDShopDialog_Item* item) {
        if (J_F(item->locked)) {
            J_S(J_SET(this->failure, "Locked"));
            return;
        }
        if (J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDShopDialog_Item_maxed)) java_virtual_method(c23_receiver, "maxed", "maxed()", (void*) &GDShopDialog_Item_maxed))(c23_receiver); }))) {
            if (J_F(item->equip)) {
                J_S(((typeof(&GDShopDialog_equip)) java_virtual_method(this, "equip", "equip(GDShopDialog_Item|)", (void*) &GDShopDialog_equip))(this, item));
            } else {
                J_S(J_SET(this->failure, "MaxLevel"));
            }
            return;
        }
        int32_t funds = J_X(J_X(((typeof(&GDShopDialog_money2)) java_virtual_method(this, "money@2", "money(String|)", (void*) &GDShopDialog_money2))(this, J_F(item->currency))));
        int32_t price = J_X(J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDShopDialog_Item_price)) java_virtual_method(c23_receiver, "price", "price()", (void*) &GDShopDialog_Item_price))(c23_receiver); })));
        if (funds < price) {
            J_S(J_SET(this->failure, "NotEnoughMoney"));
            return;
        }
        J_S(((typeof(&GDShopDialog_money3)) java_virtual_method(this, "money@3", "money(String|int|)", (void*) &GDShopDialog_money3))(this, J_F(item->currency), funds - price));
        item->level++;
        if (J_F(this->autoEquip)) {
            J_S(((typeof(&GDShopDialog_equip)) java_virtual_method(this, "equip", "equip(GDShopDialog_Item|)", (void*) &GDShopDialog_equip))(this, item));
        }
        J_S(J_SET(this->bought, J_F(item->id)));
}


static bool GDShopDialog_current(GDShopDialog* this, GDShopDialog_Item* item) {
        return J_X(J_X(J_X(ArrayList_isEmpty(J_F(this->groups))) || J_X(({ auto jo1 = J_X(J_X(ArrayList_get(J_F(this->groups), J_F(this->page)))); java_object_equals(jo1, JAVA_BOX(J_F(item->category))); }))));
}


static int32_t GDShopDialog_columns(GDShopDialog* this) {
        return J_X(J_X(JAVA_MAX(1, J_L((*JAVA_AT(J_F(this->bounds), 2))))));
}


static int32_t GDShopDialog_rowHeight(GDShopDialog* this) {
        return J_X(J_X((J_X(J_X(GDShopDialog_columns(this)) > 1) ? J_X(JAVA_MIN(J_L((*JAVA_AT(J_F(this->bounds), 8))), J_X((J_X(J_L((*JAVA_AT(J_F(this->bounds), 20))) - J_L((*JAVA_AT(J_F(this->bounds), 3))))) / 2))) : J_L((*JAVA_AT(J_F(this->bounds), 8))))));
}


static int32_t GDShopDialog_capacity(GDShopDialog* this) {
        return J_X(J_X(J_X(GDShopDialog_columns(this)) * J_X(JAVA_MAX(1, J_X(java_int32_divide((J_X(J_L((*JAVA_AT(J_F(this->bounds), 20))) + J_L((*JAVA_AT(J_F(this->bounds), 3))))), (J_X(J_X(GDShopDialog_rowHeight(this)) + J_L((*JAVA_AT(J_F(this->bounds), 3)))))))))));
}


static int32_t GDShopDialog_left(GDShopDialog* this, int32_t index) {
        return J_X(J_X(J_L((*JAVA_AT(J_F(this->bounds), 5))) + J_X(J_X(java_int32_remainder(index, J_X(GDShopDialog_columns(this)))) * (J_X(J_L((*JAVA_AT(J_F(this->bounds), 7))) + J_L((*JAVA_AT(J_F(this->bounds), 4))))))));
}


static int32_t GDShopDialog_top(GDShopDialog* this, int32_t index) {
        return J_X(J_X(J_L((*JAVA_AT(J_F(this->bounds), 6))) + J_X(J_X(java_int32_divide(index, J_X(GDShopDialog_columns(this)))) * (J_X(J_X(GDShopDialog_rowHeight(this)) + J_L((*JAVA_AT(J_F(this->bounds), 3))))))));
}


static int32_t GDShopDialog_visibleCount(GDShopDialog* this) {
        int32_t size = 0;
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->items)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDShopDialog_Item*, item, java_iterator_7 == nullptr ? J_F(((GDShopDialog_Item**) java_iterable_7)[java_index_7]) : (GDShopDialog_Item*) java_iterator_next(java_iterator_7));
            if (J_X(GDShopDialog_current(this, item))) {
                size++;
            }
            }
        }
        return size;
}


void GDShopDialog_input(GDShopDialog* this, GDInstructionState* state, GDGameLayer* layer) {
        if (J_X(J_F(this->counter) || J_X(J_F(this->last) == J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))))) {
            return;
        }
        J_S(J_SET(this->last, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
        J_S(J_SET(this->bought, ""));
        J_S(J_SET(this->failure, ""));
        if (J_X(!J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); })))) {
            return;
        }
        int32_t x = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_dialogCoordinate)) java_virtual_method(c23_receiver, "dialogCoordinate", "dialogCoordinate(GDGameLayer|boolean|)", (void*) &GDInstructionState_dialogCoordinate))(c23_receiver, layer, true); })));
        int32_t y = J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_dialogCoordinate)) java_virtual_method(c23_receiver, "dialogCoordinate", "dialogCoordinate(GDGameLayer|boolean|)", (void*) &GDInstructionState_dialogCoordinate))(c23_receiver, layer, false); })));
        if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Escape"); })) || (J_X(J_X(J_X(J_X(x >= J_L((*JAVA_AT(J_F(this->bounds), 13)))) && J_X(x < J_X(J_L((*JAVA_AT(J_F(this->bounds), 13))) + J_L((*JAVA_AT(J_F(this->bounds), 15)))))) && J_X(y >= J_L((*JAVA_AT(J_F(this->bounds), 14))))) && J_X(y < J_X(J_L((*JAVA_AT(J_F(this->bounds), 14))) + J_L((*JAVA_AT(J_F(this->bounds), 16))))))))) {
            J_S(J_SET(this->closed, J_F(this->last)));
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_setVisible)) java_virtual_method(c23_receiver, "setVisible", "setVisible(boolean|)", (void*) &AllBinaryLayer_setVisible))(c23_receiver, false); }));
            return;
        }
        if (J_X(J_X(J_X(J_X(J_X(ArrayList_size(J_F(this->groups))) > 1) && J_X(x >= J_L((*JAVA_AT(J_F(this->bounds), 9))))) && J_X(y >= J_L((*JAVA_AT(J_F(this->bounds), 10))))) && J_X(y < J_X(J_L((*JAVA_AT(J_F(this->bounds), 10))) + J_L((*JAVA_AT(J_F(this->bounds), 12))))))) {
            int32_t tab = J_X(J_X(java_int32_divide((J_X(x - J_L((*JAVA_AT(J_F(this->bounds), 9))))), (J_X(J_L((*JAVA_AT(J_F(this->bounds), 11))) + J_L((*JAVA_AT(J_F(this->bounds), 4))))))));
            if (J_X(tab < J_X(ArrayList_size(J_F(this->groups))))) {
                J_S(J_SET(this->page, tab));
                J_S(J_SET(this->offset, 0));
            }
            return;
        }
        int32_t size = J_X(J_X(GDShopDialog_visibleCount(this)));
        if (J_X(size > J_X(GDShopDialog_capacity(this)))) {
            bool edge = J_X(J_X(J_X(J_X(x >= J_X(J_L((*JAVA_AT(J_F(this->bounds), 0))) - 66)) && J_X(x < J_L((*JAVA_AT(J_F(this->bounds), 0))))) && J_X(y >= J_L((*JAVA_AT(J_F(this->bounds), 6))))));
            if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Up"); })) || (J_X(edge && J_X(y < J_X(J_L((*JAVA_AT(J_F(this->bounds), 1))) / 2)))))) {
                J_S(J_SET(this->offset, J_X(JAVA_MAX(0, J_X(J_F(this->offset) - J_X(GDShopDialog_columns(this)))))));
                return;
            }
            if (J_X(J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_justPressed)) java_virtual_method(c23_receiver, "justPressed", "justPressed(String|)", (void*) &GDInstructionState_justPressed))(c23_receiver, "Down"); })) || edge)) {
                if (J_X(J_X(({ auto jo1 = J_X(J_F(this->offset)); jo1 + J_X(GDShopDialog_capacity(this)); })) < size)) {
                    J_S(this->offset += J_X(GDShopDialog_columns(this)));
                }
                return;
            }
        }
        if (x < 0 || y < 0) {
            return;
        }
        int32_t available = 0;
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->items)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDShopDialog_Item*, item, java_iterator_7 == nullptr ? J_F(((GDShopDialog_Item**) java_iterable_7)[java_index_7]) : (GDShopDialog_Item*) java_iterator_next(java_iterator_7));
            if (J_X(!J_X(GDShopDialog_current(this, item)))) {
                continue;
            }
            int32_t index = J_X(J_X(available++ - J_F(this->offset)));
            if (index < 0) {
                continue;
            }
            if (J_X(index >= J_X(GDShopDialog_capacity(this)))) {
                break;
            }
            int32_t left = J_X(J_X(GDShopDialog_left(this, index)));
            int32_t top = J_X(J_X(GDShopDialog_top(this, index)));
            if (J_X(J_X(J_X(x >= left && J_X(x < J_X(left + J_L((*JAVA_AT(J_F(this->bounds), 7)))))) && y >= top) && J_X(y < J_X(top + J_X(GDShopDialog_rowHeight(this)))))) {
                J_S(GDShopDialog_spendTokens(this, item));
                return;
            }
            }
        }
}


static void GDShopDialog_glyph(GDShopDialog* this, Graphics* g, const char* key, int32_t x, int32_t y, int32_t size) {
        if (J_X(HashMap_containsKey(J_F(this->icons), key))) {
            J_S(JAVA_CALL(J_L((*JAVA_AT((J_X(((GDWorldImage**) J_X(HashMap_get(J_F(this->icons), key))))), 0))), draw, g, x, y, 0, size, size));
        }
}


static void GDShopDialog_paintRow(GDShopDialog* this, Graphics* g, GDShopDialog_Item* item, int32_t left, int32_t top) {
        int32_t w = J_X(J_L((*JAVA_AT(J_F(this->bounds), 7))));
        int32_t h = J_X(J_X(GDShopDialog_rowHeight(this)));
        J_S(GDSettingsDialog_box(g, left, top, w, h, J_X((J_F(item->locked) ? 0x503b54 : 0x283f5e))));
        J_VAR(const char*, state, J_X((J_F(item->locked) ? J_F(item->lockReason) : J_X((J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDShopDialog_Item_maxed)) java_virtual_method(c23_receiver, "maxed", "maxed()", (void*) &GDShopDialog_Item_maxed))(c23_receiver); })) ? (J_X((J_X(({ auto jo1 = J_X(J_F(item->id)); java_object_equals(jo1, JAVA_BOX(J_X(((typeof(&GDShopDialog_equipped)) java_virtual_method(this, "equipped", "equipped(String|)", (void*) &GDShopDialog_equipped))(this, J_F(item->category))))); })) ? "Equipped" : J_X((J_F(item->equip) ? "Equip" : "Owned"))))) : J_X(java_concat(J_X(java_concat(java_string_of(J_X(({ void* c23_receiver = (void*) (item); ((typeof(&GDShopDialog_Item_price)) java_virtual_method(c23_receiver, "price", "price()", (void*) &GDShopDialog_Item_price))(c23_receiver); }))), " ")), J_F(item->currency))))))));
        if (J_X(J_X(GDShopDialog_columns(this)) == 1)) {
            J_S(GDShopDialog_glyph(this, g, J_F(item->icon), left + 14, top + (h - 54) / 2, 54));
            J_S(GDSettingsDialog_text(g, J_X(java_concat(J_F(item->title), (J_X((J_X(J_F(item->max) > 1) ? J_X(java_concat(J_X(java_concat(J_X(java_concat("   ", java_string_of(J_F(item->level)))), "/")), java_string_of(J_F(item->max)))) : ""))))), left + 86, top + h / 3, 0xffffff));
            J_S(GDSettingsDialog_text(g, J_F(item->description), left + 86, top + 2 * h / 3, 0x99c4ef));
            J_S(GDSettingsDialog_box(g, left + w - 177, top + 16, 158, h - 32, J_X((J_F(item->locked) ? 0x7e4863 : 0x1b7260))));
            J_S(GDSettingsDialog_center(g, state, left + w - 98, top + h / 2));
        } else {
            int32_t center = left + w / 2;
            J_S(GDShopDialog_glyph(this, g, J_F(item->icon), center - 40, top + 22, 80));
            J_S(GDSettingsDialog_center(g, J_F(item->title), center, top + 122));
            J_S(GDSettingsDialog_box(g, left + 8, top + h - 63, w - 16, 50, 0x1b7260));
            J_S(GDSettingsDialog_center(g, state, center, top + h - 38));
        }
}


void GDShopDialog_paintNotice(Graphics* g, int32_t x, int32_t y, const char* message) {
    GDShopDialog_staticInit();
        J_VAR(Font*, font, J_X(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); })));
        int32_t color = J_X(J_X(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
        {
        JAVA_TRY_BEGIN(jtry1);
        if (setjmp(jtry1.jumpBuffer) == 0) {
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), 26))); }));
            int32_t w = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); }))); ((typeof(&Font_stringWidth)) java_virtual_method(c23_receiver, "stringWidth", "stringWidth(String|)", (void*) &Font_stringWidth))(c23_receiver, message); })) + 22));
            J_S(GDSettingsDialog_box(g, x - w / 2, y - 20, w, 40, 0x18354e));
            J_S(GDSettingsDialog_center(g, message, x, y));
        }
        java_try_leave(&jtry1);
        {
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, font); }));
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, color); }));
        }
        java_try_rethrow(&jtry1);
        }
}


void GDShopDialog_paint(GDShopDialog* this, Graphics* g, int32_t x, int32_t y) {
        J_VAR(Font*, original, J_X(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_getFont)) java_virtual_method(c23_receiver, "getFont", "getFont()", (void*) &Graphics_getFont))(c23_receiver); })));
        int32_t color = J_X(J_X(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_getColor)) java_virtual_method(c23_receiver, "getColor", "getColor()", (void*) &Graphics_getColor))(c23_receiver); })));
        int32_t width = J_X(J_L((*JAVA_AT(J_F(this->bounds), 0))));
        int32_t height = J_X(J_L((*JAVA_AT(J_F(this->bounds), 1))));
        {
        JAVA_TRY_BEGIN(jtry2);
        volatile int32_t jexit2 = 0;
        if (setjmp(jtry2.jumpBuffer) == 0) {
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), 22))); }));
            if (J_F(this->counter)) {
                J_S(GDSettingsDialog_box(g, x + 5, y + 5, width - 10, height - 10, 0x162944));
                J_S(GDShopDialog_glyph(this, g, J_F(this->title), x + 13, y + 7, 32));
                J_S(GDSettingsDialog_text(g, J_X(java_string_of(J_F(this->amount))), x + 51, y + height / 2, 0xffffff));
                { jexit2 = 1; goto jfinally2; }
            }
            J_S(GDSettingsDialog_box(g, x + 15, y + 15, width - 30, height - 30, 0x18263a));
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), 30))); }));
            J_S(GDSettingsDialog_text(g, J_F(this->title), J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 5)))), y + 64, 0xffffff));
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, J_X(Font_getFont(J_LS(Font_staticInit(), Font_FACE_SYSTEM), J_LS(Font_staticInit(), Font_STYLE_BOLD), 22))); }));
            J_S(GDSettingsDialog_text(g, J_X(({ auto jo1 = J_X(J_X(java_concat(J_X(java_concat("Coins ", java_string_of(J_X(((typeof(&GDShopDialog_money2)) java_virtual_method(this, "money@2", "money(String|)", (void*) &GDShopDialog_money2))(this, "Coins"))))), "     Gems "))); java_concat(jo1, java_string_of(J_X(((typeof(&GDShopDialog_money2)) java_virtual_method(this, "money@2", "money(String|)", (void*) &GDShopDialog_money2))(this, "Gems")))); })), x + width / 2, y + 64, 0xfadb77));
            J_S(GDSettingsDialog_box(g, J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 13)))), J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 14)))), J_L((*JAVA_AT(J_F(this->bounds), 15))), J_L((*JAVA_AT(J_F(this->bounds), 16))), 0x9b4564));
            J_S(GDSettingsDialog_center(g, "X", J_X(J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 13)))) + J_X(J_L((*JAVA_AT(J_F(this->bounds), 15))) / 2)), J_X(J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 14)))) + J_X(J_L((*JAVA_AT(J_F(this->bounds), 16))) / 2))));
            if (J_X(J_X(ArrayList_size(J_F(this->groups))) > 1)) {
                for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->groups)))); i++) {
                    int32_t tab = J_X(J_X(J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 9)))) + J_X(i * (J_X(J_L((*JAVA_AT(J_F(this->bounds), 11))) + J_L((*JAVA_AT(J_F(this->bounds), 4))))))));
                    J_S(GDSettingsDialog_box(g, tab, J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 10)))), J_L((*JAVA_AT(J_F(this->bounds), 11))), J_L((*JAVA_AT(J_F(this->bounds), 12))), J_X((J_X(J_F(this->page) == i) ? 0x3574aa : 0x324763))));
                    J_S(({ auto jo2 = J_X(J_X(ArrayList_get(J_F(this->groups), i))); GDSettingsDialog_center(g, jo2, J_X(tab + J_X(J_L((*JAVA_AT(J_F(this->bounds), 11))) / 2)), J_X(J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 10)))) + J_X(J_L((*JAVA_AT(J_F(this->bounds), 12))) / 2))); }));
                }
            }
            int32_t available = 0;
            {
                J_VAR(void*, java_iterable_10, (void*) (J_F(this->items)));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDShopDialog_Item*, item, java_iterator_10 == nullptr ? J_F(((GDShopDialog_Item**) java_iterable_10)[java_index_10]) : (GDShopDialog_Item*) java_iterator_next(java_iterator_10));
                if (J_X(!J_X(GDShopDialog_current(this, item)))) {
                    continue;
                }
                int32_t index = J_X(J_X(available++ - J_F(this->offset)));
                if (index < 0) {
                    continue;
                }
                if (J_X(index >= J_X(GDShopDialog_capacity(this)))) {
                    break;
                }
                J_S(({ auto jo3 = J_X(J_X(x + J_X(GDShopDialog_left(this, index)))); GDShopDialog_paintRow(this, g, item, jo3, J_X(y + J_X(GDShopDialog_top(this, index)))); }));
                }
            }
            int32_t count = J_X(J_X(GDShopDialog_visibleCount(this)));
            if (J_X(count > J_X(GDShopDialog_capacity(this)))) {
                int32_t edge = x + width - 61;
                J_S(GDSettingsDialog_box(g, edge, J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 6)))), 39, 50, 0x316eaf));
                J_S(GDSettingsDialog_center(g, "^", edge + 20, J_X(J_X(y + J_L((*JAVA_AT(J_F(this->bounds), 6)))) + 25)));
                J_S(GDSettingsDialog_box(g, edge, y + height - 89, 39, 50, 0x316eaf));
                J_S(GDSettingsDialog_center(g, "v", edge + 20, y + height - 64));
                J_S(({ auto jo4 = J_X(J_X(java_concat(J_X(java_concat(J_X(({ auto jo5 = J_X(J_X(java_concat(java_string_of((J_X(J_F(this->offset) + 1))), " - "))); java_concat(jo5, java_string_of(J_X(JAVA_MIN(count, J_X(({ auto jo6 = J_X(J_F(this->offset)); jo6 + J_X(GDShopDialog_capacity(this)); })))))); })), " / ")), java_string_of(count)))); GDSettingsDialog_text(g, jo4, J_X(x + J_L((*JAVA_AT(J_F(this->bounds), 5)))), y + 139, 0xb5deff); }));
            }
        }
        jfinally2:
        java_try_leave(&jtry2);
        {
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setFont)) java_virtual_method(c23_receiver, "setFont", "setFont(Font|)", (void*) &Graphics_setFont))(c23_receiver, original); }));
            J_S(({ void* c23_receiver = (void*) (g); ((typeof(&Graphics_setColor2)) java_virtual_method(c23_receiver, "setColor@2", "setColor(int|)", (void*) &Graphics_setColor2))(c23_receiver, color); }));
        }
        java_try_rethrow(&jtry2);
        if (jexit2 == 1) { return; }
        }
}


JAVA_REFS_OF(GDShopDialog_Item, nullptr, JAVA_FIELD_OFFSET(GDShopDialog_Item, id), JAVA_FIELD_OFFSET(GDShopDialog_Item, title), JAVA_FIELD_OFFSET(GDShopDialog_Item, description), JAVA_FIELD_OFFSET(GDShopDialog_Item, icon), JAVA_FIELD_OFFSET(GDShopDialog_Item, category), JAVA_FIELD_OFFSET(GDShopDialog_Item, base), JAVA_FIELD_OFFSET(GDShopDialog_Item, currency), JAVA_FIELD_OFFSET(GDShopDialog_Item, lockReason), JAVA_FIELD_OFFSET(GDShopDialog_Item, multiplier), JAVA_FIELD_OFFSET(GDShopDialog_Item, level), JAVA_FIELD_OFFSET(GDShopDialog_Item, max), JAVA_FIELD_OFFSET(GDShopDialog_Item, equip), JAVA_FIELD_OFFSET(GDShopDialog_Item, locked), -1);

    
    
    

static void GDShopDialog_Item_staticInitBody(void) {
}

void GDShopDialog_Item_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDShopDialog$Item", GDShopDialog_Item_staticInitBody);
}

void GDShopDialog_Item_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDShopDialog_Item", nullptr);
    java_register_class_name("GDShopDialog_Item", "org.allbinary.game.canvas.GDShopDialog$Item");
    java_register_method("GDShopDialog_Item", "price", (void*) GDShopDialog_Item_price);
    java_register_method("GDShopDialog_Item", "price()", (void*) GDShopDialog_Item_price);
    java_register_method("GDShopDialog_Item", "price@1", (void*) GDShopDialog_Item_price);
    java_register_method("GDShopDialog_Item", "maxed", (void*) GDShopDialog_Item_maxed);
    java_register_method("GDShopDialog_Item", "maxed()", (void*) GDShopDialog_Item_maxed);
    java_register_method("GDShopDialog_Item", "maxed@1", (void*) GDShopDialog_Item_maxed);
    registered = true;
}

static void GDShopDialog_Item_initFields(GDShopDialog_Item* this) {
        
        
        
        
        
        
        J_S(J_SET(this->currency, "Coins"));
        J_S(J_SET(this->lockReason, ""));
        J_S(J_SET(this->multiplier, 1.0));
        
        J_S(J_SET(this->max, 1));
        
        
}
    

    void GDShopDialog_Item_init(GDShopDialog_Item* this, const char* id, const char* title, const char* description, int32_t price, const char* icon, const char* category) {
    GDShopDialog_Item_register();
    GDShopDialog_Item_staticInit();
        GDShopDialog_Item_initFields(this);
            J_S(J_SET(this->id, id));
            J_S(J_SET(this->title, title));
            J_S(J_SET(this->description, description));
            J_S(J_SET(this->base, J_X(JAVA_MAX(0, price))));
            J_S(J_SET(this->icon, icon));
            J_S(J_SET(this->category, category));
    }

    GDShopDialog_Item* GDShopDialog_Item_new(const char* id, const char* title, const char* description, int32_t price, const char* icon, const char* category) {
        GDShopDialog_Item* this = JAVA_NEW(GDShopDialog_Item);
        GDShopDialog_Item_init(this, id, title, description, price, icon, category);
        return this;
    }
    

    int32_t GDShopDialog_Item_price(GDShopDialog_Item* this) {
            return J_X(J_X(JAVA_TO_INT32(J_X(JAVA_MIN(J_X((Integer_staticInit(), Integer_MAX_VALUE)), J_X(JAVA_ROUND(J_X(((double) J_F(this->base)) * J_X(pow(J_F(this->multiplier), J_F(this->level)))))))))));
    }
    

    bool GDShopDialog_Item_maxed(GDShopDialog_Item* this) {
            return J_X(J_X(J_X(J_F(this->max) > 0) && J_X(J_F(this->level) >= J_F(this->max))));
    }

