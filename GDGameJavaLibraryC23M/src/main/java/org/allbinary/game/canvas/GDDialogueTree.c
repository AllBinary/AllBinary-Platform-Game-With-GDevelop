// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDDialogueTree.h"
#include "org/json/me/JSONArray.h"
#include "org/json/me/JSONObject.h"
#if __has_include("org/allbinary/game/canvas/GDInstruction.h")
#include "org/allbinary/game/canvas/GDInstruction.h"
#endif
#if __has_include("org/allbinary/game/canvas/Any.h")
#include "org/allbinary/game/canvas/Any.h"
#endif
#if __has_include("org/json/me/Any.h")
#include "org/json/me/Any.h"
#endif
#if __has_include("org/json/me/Any.h")
#include "org/json/me/Any.h"
#endif
#if __has_include("org/allbinary/game/canvas/Any.h")
#include "org/allbinary/game/canvas/Any.h"
#endif
#if __has_include("org/json/me/Any.h")
#include "org/json/me/Any.h"
#endif
#if __has_include("org/json/me/Any.h")
#include "org/json/me/Any.h"
#endif
#if __has_include("org/allbinary/game/canvas/Any.h")
#include "org/allbinary/game/canvas/Any.h"
#endif
#if __has_include("org/json/me/Any.h")
#include "org/json/me/Any.h"
#endif
#if __has_include("org/json/me/Any.h")
#include "org/json/me/Any.h"
#endif


static HashMap* GDDialogueTree_RESOURCES;
static const char* GDDialogueTree_HEX = "0123456789abcdef";
JAVA_REFS_OF(GDDialogueTree, nullptr, JAVA_FIELD_OFFSET(GDDialogueTree, branches), JAVA_FIELD_OFFSET(GDDialogueTree, visited), JAVA_FIELD_OFFSET(GDDialogueTree, flags), JAVA_FIELD_OFFSET(GDDialogueTree, lines), JAVA_FIELD_OFFSET(GDDialogueTree, choices), JAVA_FIELD_OFFSET(GDDialogueTree, destinations), JAVA_FIELD_OFFSET(GDDialogueTree, enabled), JAVA_FIELD_OFFSET(GDDialogueTree, offsets), JAVA_FIELD_OFFSET(GDDialogueTree, directives), JAVA_FIELD_OFFSET(GDDialogueTree, commands), JAVA_FIELD_OFFSET(GDDialogueTree, nextDirective), JAVA_FIELD_OFFSET(GDDialogueTree, kind), JAVA_FIELD_OFFSET(GDDialogueTree, line), JAVA_FIELD_OFFSET(GDDialogueTree, command), JAVA_FIELD_OFFSET(GDDialogueTree, parameters), JAVA_FIELD_OFFSET(GDDialogueTree, cursor), JAVA_FIELD_OFFSET(GDDialogueTree, visible), JAVA_FIELD_OFFSET(GDDialogueTree, selected), JAVA_FIELD_OFFSET(GDDialogueTree, changed), JAVA_FIELD_OFFSET(GDDialogueTree, called), JAVA_FIELD_OFFSET(GDDialogueTree, waitUntil), -1);





static bool GDDialogueTree_condition(GDDialogueTree* this, const char* text);

static bool GDDialogueTree_active(GDDialogueTree* this);


static void GDDialogueTree_command(GDDialogueTree* this, const char* token, int64_t frame);





static void GDDialogueTree_select(GDDialogueTree* this, int32_t index, int64_t frame);

static void GDDialogueTree_runDirectives(GDDialogueTree* this, int64_t frame);

static const char* GDDialogueTree_saveState(GDDialogueTree* this);

static void GDDialogueTree_loadState(GDDialogueTree* this, const char* value);


static void GDDialogueTree_staticInitBody(void) {
    J_S(J_SET(GDDialogueTree_RESOURCES, J_X(HashMap_new())));
}

void GDDialogueTree_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDDialogueTree", GDDialogueTree_staticInitBody);
}

void GDDialogueTree_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDDialogueTree", nullptr);
    java_register_class_name("GDDialogueTree", "org.allbinary.game.canvas.GDDialogueTree");
    java_register_method("GDDialogueTree", "<new>", (void*) GDDialogueTree_new);
    java_register_method("GDDialogueTree", "load", (void*) GDDialogueTree_load);
    java_register_method("GDDialogueTree", "load(String|)", (void*) GDDialogueTree_load);
    java_register_method("GDDialogueTree", "load@2", (void*) GDDialogueTree_load);
    java_register_method("GDDialogueTree", "read", (void*) GDDialogueTree_read);
    java_register_method("GDDialogueTree", "read(String|)", (void*) GDDialogueTree_read);
    java_register_method("GDDialogueTree", "read@2", (void*) GDDialogueTree_read);
    java_register_method("GDDialogueTree", "condition", (void*) GDDialogueTree_condition);
    java_register_method("GDDialogueTree", "condition(String|)", (void*) GDDialogueTree_condition);
    java_register_method("GDDialogueTree", "condition@2", (void*) GDDialogueTree_condition);
    java_register_method("GDDialogueTree", "active", (void*) GDDialogueTree_active);
    java_register_method("GDDialogueTree", "active()", (void*) GDDialogueTree_active);
    java_register_method("GDDialogueTree", "active@1", (void*) GDDialogueTree_active);
    java_register_method("GDDialogueTree", "start", (void*) GDDialogueTree_start);
    java_register_method("GDDialogueTree", "start(String|long|)", (void*) GDDialogueTree_start);
    java_register_method("GDDialogueTree", "start@3", (void*) GDDialogueTree_start);
    java_register_method("GDDialogueTree", "command", (void*) GDDialogueTree_command);
    java_register_method("GDDialogueTree", "command(String|long|)", (void*) GDDialogueTree_command);
    java_register_method("GDDialogueTree", "command@3", (void*) GDDialogueTree_command);
    java_register_method("GDDialogueTree", "next", (void*) GDDialogueTree_next);
    java_register_method("GDDialogueTree", "next(long|)", (void*) GDDialogueTree_next);
    java_register_method("GDDialogueTree", "next@2", (void*) GDDialogueTree_next);
    java_register_method("GDDialogueTree", "optionCount", (void*) GDDialogueTree_optionCount);
    java_register_method("GDDialogueTree", "optionCount()", (void*) GDDialogueTree_optionCount);
    java_register_method("GDDialogueTree", "optionCount@1", (void*) GDDialogueTree_optionCount);
    java_register_method("GDDialogueTree", "option", (void*) GDDialogueTree_option);
    java_register_method("GDDialogueTree", "option(int|)", (void*) GDDialogueTree_option);
    java_register_method("GDDialogueTree", "option@2", (void*) GDDialogueTree_option);
    java_register_method("GDDialogueTree", "expression", (void*) GDDialogueTree_expression);
    java_register_method("GDDialogueTree", "expression(String|String|)", (void*) GDDialogueTree_expression);
    java_register_method("GDDialogueTree", "expression@3", (void*) GDDialogueTree_expression);
    java_register_method("GDDialogueTree", "select", (void*) GDDialogueTree_select);
    java_register_method("GDDialogueTree", "select(int|long|)", (void*) GDDialogueTree_select);
    java_register_method("GDDialogueTree", "select@3", (void*) GDDialogueTree_select);
    java_register_method("GDDialogueTree", "runDirectives", (void*) GDDialogueTree_runDirectives);
    java_register_method("GDDialogueTree", "runDirectives(long|)", (void*) GDDialogueTree_runDirectives);
    java_register_method("GDDialogueTree", "runDirectives@2", (void*) GDDialogueTree_runDirectives);
    java_register_method("GDDialogueTree", "saveState", (void*) GDDialogueTree_saveState);
    java_register_method("GDDialogueTree", "saveState()", (void*) GDDialogueTree_saveState);
    java_register_method("GDDialogueTree", "saveState@1", (void*) GDDialogueTree_saveState);
    java_register_method("GDDialogueTree", "loadState", (void*) GDDialogueTree_loadState);
    java_register_method("GDDialogueTree", "loadState(String|)", (void*) GDDialogueTree_loadState);
    java_register_method("GDDialogueTree", "loadState@2", (void*) GDDialogueTree_loadState);
    java_register_method("GDDialogueTree", "execute", (void*) GDDialogueTree_execute);
    java_register_method("GDDialogueTree", "execute(GDInstruction|String|long|)", (void*) GDDialogueTree_execute);
    java_register_method("GDDialogueTree", "execute@4", (void*) GDDialogueTree_execute);
    registered = true;
}

static void GDDialogueTree_initFields(GDDialogueTree* this) {
    J_S(J_SET(this->branches, J_X(HashMap_new())));
    J_S(J_SET(this->visited, J_X(HashSet_new())));
    J_S(J_SET(this->flags, J_X(HashMap_new())));
    J_S(J_SET(this->lines, J_X(ArrayList_new())));
    J_S(J_SET(this->choices, J_X(ArrayList_new())));
    J_S(J_SET(this->destinations, J_X(ArrayList_new())));
    J_S(J_SET(this->enabled, J_X(ArrayList_new())));
    J_S(J_SET(this->offsets, J_X(ArrayList_new())));
    J_S(J_SET(this->directives, J_X(ArrayList_new())));
    J_S(J_SET(this->commands, J_X(HashMap_new())));
    
    J_S(J_SET(this->kind, ""));
    J_S(J_SET(this->line, ""));
    J_S(J_SET(this->command, ""));
    J_S(J_SET(this->parameters, ""));
    
    
    
    J_S(J_SET(this->changed, ((int64_t) (-1))));
    J_S(J_SET(this->called, ((int64_t) (-1))));
    
}

void GDDialogueTree_init(GDDialogueTree* this) {
    GDDialogueTree_register();
    GDDialogueTree_staticInit();
    GDDialogueTree_initFields(this);
}

GDDialogueTree* GDDialogueTree_new(void) {
    GDDialogueTree* this = JAVA_NEW(GDDialogueTree);
    GDDialogueTree_init(this);
    return this;
}


// throws IOException
void GDDialogueTree_registerMethod(const char* name, const char** chunks) {
    GDDialogueTree_staticInit();
        int32_t count = 0;
        {
            J_VAR(void*, java_iterable_7, (void*) (chunks));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char*, chunk, java_iterator_7 == nullptr ? J_F(((const char**) java_iterable_7)[java_index_7]) : (const char*) java_iterator_next(java_iterator_7));
            if (J_X((J_X(J_X(((int32_t) strlen(chunk))) & 1)) != 0)) {
                java_throw(J_X(java_exception_new("IOException", "Incomplete dialogue data")));
            }
            J_S(count += J_X(J_X(((int32_t) strlen(chunk))) / 2));
            }
        }
        J_VAR(int8_t*, bytes, J_X(JAVA_ARRAY_NEW(int8_t, count)));
        int32_t index = 0;
        {
            J_VAR(void*, java_iterable_7, (void*) (chunks));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char*, chunk, java_iterator_7 == nullptr ? J_F(((const char**) java_iterable_7)[java_index_7]) : (const char*) java_iterator_next(java_iterator_7));
            for (int32_t i = 0; J_X(i < J_X(((int32_t) strlen(chunk)))); i += 2) {
                int32_t high = J_X(J_X(java_string_indexOf(J_F(GDDialogueTree_HEX), J_X(java_string_charAt(chunk, i)))));
                int32_t low = J_X(J_X(java_string_indexOf(J_F(GDDialogueTree_HEX), J_X(java_string_charAt(chunk, i + 1)))));
                if (high < 0 || low < 0) {
                    java_throw(J_X(java_exception_new("IOException", "Invalid dialogue data")));
                }
                J_S(J_SET((*JAVA_AT(bytes, index++)), ((int8_t) ((high << 4) | low))));
            }
            }
        }
        J_S(HashMap_put(J_LS(GDDialogueTree_staticInit(), GDDialogueTree_RESOURCES), name, J_X(java_string_new(bytes, "UTF-8"))));
}


// throws Exception
void GDDialogueTree_load(GDDialogueTree* this, const char* file) {
        if (J_X(J_X(J_X(J_X(J_X((file[0] == '\0')) || J_X((strstr(file, "..") != nullptr))) || J_X((strstr(file, ":") != nullptr))) || J_X((strstr(file, "/") != nullptr))) || J_X((strstr(file, "\\") != nullptr)))) {
            java_throw(J_X(java_exception_new("IOException", "Expected a local dialogue resource")));
        }
        if (J_X(!J_X(HashMap_containsKey(J_LS(GDDialogueTree_staticInit(), GDDialogueTree_RESOURCES), file)))) {
            java_throw(J_X(java_exception_new("IOException", J_X(java_concat("Missing dialogue file ", file)))));
        }
        J_S(((typeof(&GDDialogueTree_read)) java_virtual_method(this, "read", "read(String|)", (void*) &GDDialogueTree_read))(this, J_X(HashMap_get(J_LS(GDDialogueTree_staticInit(), GDDialogueTree_RESOURCES), file))));
}


// throws Exception
void GDDialogueTree_read(GDDialogueTree* this, const char* data) {
        J_VAR(JSONArray*, tree, J_X(JSONArray_new1_2(data)));
        J_S(HashMap_clear(J_F(this->branches)));
        J_S(J_SET(this->kind, ""));
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (tree); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); }))); i++) {
            J_VAR(JSONObject*, node, J_X(({ void* c23_receiver = (void*) (tree); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, i); })));
            J_S(({ auto jo1 = J_X(J_X(java_string_trim(J_X(({ void* c23_receiver = (void*) (node); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, "title"); }))))); HashMap_put(J_F(this->branches), jo1, J_X(({ void* c23_receiver = (void*) (node); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, "body"); }))); }));
        }
}


static bool GDDialogueTree_condition(GDDialogueTree* this, const char* text) {
        int32_t and = J_X(J_X(java_string_indexOf(text, " and ")));
        if (and >= 0) {
            return J_X(J_X(J_X(GDDialogueTree_condition(this, J_X(java_substring(text, 0, and)))) && J_X(GDDialogueTree_condition(this, J_X(java_substring_from(text, and + 5))))));
        }
        int32_t eq = J_X(J_X(java_string_indexOf(text, "==")));
        J_VAR(const char*, key, J_X(java_string_trim(J_X(java_string_replace((J_X((eq < 0 ? text : J_X(java_substring(text, 0, eq))))), "$", "")))));
        bool expected = J_X(J_X(eq < 0 || J_X(java_string_equalsIgnoreCase("true", J_X(java_string_trim(J_X(java_substring_from(text, eq + 2))))))));
        return J_X(J_X(J_X(((bool) java_unbox_int64_nullable(J_X(HashMap_getOrDefault(J_F(this->flags), key, false))))) == expected));
}


static bool GDDialogueTree_active(GDDialogueTree* this) {
        return J_X(J_X(J_X(ArrayList_isEmpty(J_F(this->enabled))) || J_X(((bool) java_unbox_int64(J_X(ArrayList_get(J_F(this->enabled), J_X(J_X(ArrayList_size(J_F(this->enabled))) - 1))))))));
}


void GDDialogueTree_start(GDDialogueTree* this, const char* title, int64_t frame) {
        J_S(J_SET(this->kind, ""));
        if (J_X(!J_X(HashMap_containsKey(J_F(this->branches), title)))) {
            return;
        }
        J_S(HashSet_add(J_F(this->visited), title));
        J_S(ArrayList_clear(J_F(this->lines)));
        J_S(ArrayList_clear(J_F(this->enabled)));
        J_S(ArrayList_clear(J_F(this->choices)));
        J_S(ArrayList_clear(J_F(this->destinations)));
        J_S(J_SET(this->cursor, 0));
        J_S(J_SET(this->waitUntil, 0LL));
        J_S(J_SET(this->line, ""));
        J_S(J_SET(this->visible, 0));
        J_VAR(const char*, body, J_X(HashMap_get(J_F(this->branches), title)));
        for (int32_t at = 0; J_X(at < J_X(((int32_t) strlen(body)))); ) {
            int32_t end = J_X(J_X(java_string_indexOf(body, u'\n', at)));
            J_VAR(const char*, line, J_X(java_string_trim(J_X(java_substring(body, at, J_X((end < 0 ? J_X(((int32_t) strlen(body))) : end)))))));
            if (J_X(!J_X((line[0] == '\0')))) {
                J_S(ArrayList_add(J_F(this->lines), line));
            }
            J_S(at = J_X((end < 0 ? J_X(((int32_t) strlen(body))) : end + 1)));
        }
        J_S(((typeof(&GDDialogueTree_next)) java_virtual_method(this, "next", "next(long|)", (void*) &GDDialogueTree_next))(this, frame));
}


static void GDDialogueTree_command(GDDialogueTree* this, const char* token, int64_t frame) {
        int32_t space = J_X(J_X(java_string_indexOf(token, u' ')));
        J_VAR(const char*, name, J_X((space < 0 ? token : J_X(java_substring(token, 0, space)))));
        J_VAR(const char*, arguments, J_X((space < 0 ? "" : J_X(java_string_trim(J_X(java_substring_from(token, space + 1)))))));
        if (J_X(java_string_equals("if", name))) {
            J_S(ArrayList_add(J_F(this->enabled), J_X(((bool) ((bool) (J_X(GDDialogueTree_active(this)) && J_X(GDDialogueTree_condition(this, arguments))))))));
        } else if (J_X(J_X(java_string_equals("else", name)) && J_X(!J_X(ArrayList_isEmpty(J_F(this->enabled)))))) {
            bool prior = J_X(J_X(((bool) java_unbox_int64(J_X(ArrayList_remove(J_F(this->enabled), J_X(J_X(ArrayList_size(J_F(this->enabled))) - 1)))))));
            J_S(ArrayList_add(J_F(this->enabled), J_X(((bool) ((bool) (J_X(GDDialogueTree_active(this)) && !prior))))));
        } else if (J_X(J_X(java_string_equals("endif", name)) && J_X(!J_X(ArrayList_isEmpty(J_F(this->enabled)))))) {
            J_S(ArrayList_remove(J_F(this->enabled), J_X(J_X(ArrayList_size(J_F(this->enabled))) - 1)));
        } else if (J_X(GDDialogueTree_active(this))) {
            int32_t separator = J_X(J_X(java_string_indexOf(arguments, " to ")));
            if (J_X(J_X(java_string_equals("set", name)) && separator > 0)) {
                J_S(({ auto jo2 = J_X(J_X(java_string_trim(J_X(java_string_replace(J_X(java_substring(arguments, 0, separator)), "$", ""))))); HashMap_put(J_F(this->flags), jo2, J_X(java_string_equalsIgnoreCase("true", J_X(java_string_trim(J_X(java_substring_from(arguments, separator + 4))))))); }));
            } else if (J_X(java_string_equals("wait", name))) {
                J_S(J_SET(this->waitUntil, J_X(({ auto jo1 = J_X(J_X(java_current_time_millis())); jo1 + ((int64_t) J_X(java_parse_int32(arguments, 10))); }))));
            } else {
                if (J_X(J_F(this->called) != frame)) {
                    J_S(HashMap_clear(J_F(this->commands)));
                }
                J_S(HashMap_put(J_F(this->commands), name, arguments));
                J_S(J_SET(this->command, name));
                J_S(J_SET(this->parameters, arguments));
                J_S(J_SET(this->called, frame));
            }
        }
}


void GDDialogueTree_next(GDDialogueTree* this, int64_t frame) {
        J_S(J_SET(this->kind, ""));
        J_S(ArrayList_clear(J_F(this->choices)));
        J_S(ArrayList_clear(J_F(this->destinations)));
        while (J_X(({ auto jo2 = J_X(J_F(this->cursor)); (bool) (jo2 < J_X(ArrayList_size(J_F(this->lines)))); }))) {
            J_VAR(const char*, value, J_X(ArrayList_get(J_F(this->lines), this->cursor++)));
            while (J_X(J_X(java_string_startsWith(value, "<<")) && J_X((strstr(value, ">>") != nullptr)))) {
                int32_t end = J_X(J_X(java_string_indexOf(value, ">>")));
                J_S(GDDialogueTree_command(this, J_X(java_string_trim(J_X(java_substring(value, 2, end)))), frame));
                J_S(J_SETV(value, J_X(java_string_trim(J_X(java_substring_from(value, end + 2))))));
            }
            if (J_X(J_X(!J_X(GDDialogueTree_active(this))) || J_X((value[0] == '\0')))) {
                continue;
            }
            int32_t option = J_X(J_X(java_string_indexOf(value, "[[")));
            if (option > 0) {
                J_S(ArrayList_add(J_F(this->lines), J_F(this->cursor), J_X(java_substring_from(value, option))));
                J_S(J_SETV(value, J_X(java_string_trim(J_X(java_substring(value, 0, option))))));
            }
            if (J_X(J_X(java_string_startsWith(value, "[[")) && J_X((strstr(value, "]]") != nullptr)))) {
                while (J_X(J_X(java_string_startsWith(value, "[[")) && J_X((strstr(value, "]]") != nullptr)))) {
                    int32_t close = J_X(J_X(java_string_indexOf(value, "]]")));
                    J_VAR(const char*, item, J_X(java_string_trim(J_X(java_substring(value, 2, close)))));
                    int32_t bar = J_X(J_X(java_string_indexOf(item, u'|')));
                    J_S(ArrayList_add(J_F(this->choices), J_X((bar < 0 ? item : J_X(java_string_trim(J_X(java_substring(item, 0, bar))))))));
                    J_S(ArrayList_add(J_F(this->destinations), J_X(java_string_trim(J_X(java_substring_from(item, bar + 1))))));
                    J_S(J_SETV(value, J_X(java_string_trim(J_X(java_substring_from(value, close + 2))))));
                }
                if (J_X(J_X(({ auto jo1 = J_X(J_F(this->cursor)); (bool) (jo1 < J_X(ArrayList_size(J_F(this->lines)))); })) && J_X(java_string_startsWith(J_X(ArrayList_get(J_F(this->lines), J_F(this->cursor))), "[[")))) {
                    continue;
                }
                J_S(J_SET(this->kind, "options"));
                J_S(J_SET(this->selected, 0));
                J_S(J_SET(this->changed, frame));
                return;
            }
            J_S(J_SET(this->kind, "text"));
            J_S(ArrayList_clear(J_F(this->offsets)));
            J_S(ArrayList_clear(J_F(this->directives)));
            J_S(J_SET(this->nextDirective, 0));
            J_VAR(StringBuilder*, content, J_X(StringBuilder_new()));
            int32_t start = 0;
            while (J_X(start < J_X(((int32_t) strlen(value))))) {
                int32_t open = J_X(J_X(java_string_indexOf(value, "<<", start)));
                int32_t close = J_X(J_X((open < 0 ? -1 : J_X(java_string_indexOf(value, ">>", open + 2)))));
                if (close < 0) {
                    J_S(StringBuilder_append(content, J_X(java_substring_from(value, start))));
                    break;
                }
                J_S(StringBuilder_append(content, J_X(java_substring(value, start, open))));
                J_S(ArrayList_add(J_F(this->offsets), J_X(AbstractStringBuilder_length(content))));
                J_S(ArrayList_add(J_F(this->directives), J_X(java_string_trim(J_X(java_substring(value, open + 2, close))))));
                start = close + 2;
            }
            J_S(J_SET(this->line, J_X(java_to_string(content))));
            J_S(J_SET(this->visible, 0));
            return;
        }
}


int32_t GDDialogueTree_optionCount(GDDialogueTree* this) {
        return J_X(J_X(ArrayList_size(J_F(this->choices))));
}


const char* GDDialogueTree_option(GDDialogueTree* this, int32_t index) {
        return J_X(J_X((J_X(index >= 0 && J_X(index < J_X(ArrayList_size(J_F(this->choices))))) ? J_X(ArrayList_get(J_F(this->choices), index)) : "")));
}


const char* GDDialogueTree_expression(GDDialogueTree* this, const char* function, const char* argument) {
        {
            J_VAR(const char*, c23Text2, function);
            { J_VAR0(const char**, parts); J_VAR0(StringBuilder*, text); switch (J_X((J_X(java_string_equals(c23Text2, "LineText")) ? 0 : J_X((J_X(java_string_equals(c23Text2, "ClippedLineText")) ? 1 : J_X((J_X(java_string_equals(c23Text2, "CommandParameter")) ? 2 : J_X((J_X(java_string_equals(c23Text2, "VerticalOptionsList")) ? 3 : -1))))))))) {
                case 0:
                    return J_X(J_F(this->line));
                case 1:
                    return J_X(J_X(java_substring(J_F(this->line), 0, J_F(this->visible))));
                case 2:
                    if (J_X(java_string_equals("-1", argument))) {
                        return J_X(J_F(this->command));
                    }
                    J_S(J_SETV(parts, J_X(java_string_split(J_F(this->parameters), " "))));
                    int32_t index = J_X(J_X(java_parse_int32(argument, 10)));
                    return J_X(J_X((J_X(index >= 0 && J_X(index < J_X(java_array_length(parts)))) ? J_F((*JAVA_AT(parts, index))) : "")));
                case 3:
                    J_S(J_SETV(text, J_X(StringBuilder_new())));
                    for (int32_t i = 0; J_X(i < J_X(ArrayList_size(J_F(this->choices)))); i++) {
                        if (i > 0) {
                            J_S(StringBuilder_append(text, u'\n'));
                        }
                        J_S(({ auto jo1 = J_X(J_X(StringBuilder_append(text, J_X((J_X(i == J_F(this->selected)) ? argument : " "))))); StringBuilder_append(jo1, J_X(ArrayList_get(J_F(this->choices), i))); }));
                    }
                    return J_X(J_X(java_to_string(text)));
                default:
                    return "";
            } }
        }
}


static void GDDialogueTree_select(GDDialogueTree* this, int32_t index, int64_t frame) {
        int32_t count = J_X(J_X(ArrayList_size(J_F(this->choices))));
        if (count == 0) {
            return;
        }
        int32_t next = J_X(J_X(java_int32_remainder((J_X((J_X(java_int32_remainder(index, count))) + count)), count)));
        if (J_X(J_F(this->selected) != next)) {
            J_S(J_SET(this->selected, next));
            J_S(J_SET(this->changed, frame));
        }
}


static void GDDialogueTree_runDirectives(GDDialogueTree* this, int64_t frame) {
        while (J_X(J_X(({ auto jo1 = J_X(J_F(this->nextDirective)); (bool) (jo1 < J_X(ArrayList_size(J_F(this->offsets)))); })) && J_X(({ auto jo2 = J_X(J_X(((int32_t) java_unbox_int64(J_X(ArrayList_get(J_F(this->offsets), J_F(this->nextDirective))))))); (bool) (jo2 <= J_F(this->visible)); })))) {
            J_S(GDDialogueTree_command(this, J_X(ArrayList_get(J_F(this->directives), this->nextDirective++)), frame));
        }
}


// throws Exception
static const char* GDDialogueTree_saveState(GDDialogueTree* this) {
        J_VAR(JSONObject*, data, J_X(JSONObject_new()));
        J_VAR(JSONObject*, variables, J_X(JSONObject_new()));
        J_VAR(JSONObject*, seen, J_X(JSONObject_new()));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(HashMap_keySet(J_F(this->flags)))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char*, name, java_iterator_7 == nullptr ? J_F(((const char**) java_iterable_7)[java_index_7]) : (const char*) java_iterator_next(java_iterator_7));
            J_S(JSONObject_put(variables, name, J_X(JAVA_BOX(J_X(HashMap_get(J_F(this->flags), name))))));
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->visited)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char*, name, java_iterator_7 == nullptr ? J_F(((const char**) java_iterable_7)[java_index_7]) : (const char*) java_iterator_next(java_iterator_7));
            J_S(JSONObject_put(seen, name, true));
            }
        }
        J_S(JSONObject_put(data, "variables", J_X(JAVA_BOX(variables))));
        J_S(JSONObject_put(data, "visited", J_X(JAVA_BOX(seen))));
        return J_X(J_X(java_to_string(data)));
}


// throws Exception
static void GDDialogueTree_loadState(GDDialogueTree* this, const char* value) {
        if (J_X((value[0] == '\0'))) {
            return;
        }
        J_VAR(JSONObject*, data, J_X(JSONObject_new1_3(value)));
        J_VAR(JSONObject*, variables, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, "variables"); })));
        J_VAR(JSONObject*, seen, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, "visited"); })));
        J_S(HashMap_clear(J_F(this->flags)));
        J_S(HashSet_clear(J_F(this->visited)));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(({ void* c23_receiver = (void*) (variables); ((typeof(&JSONObject_keysAsArray)) java_virtual_method(c23_receiver, "keysAsArray", "keysAsArray()", (void*) &JSONObject_keysAsArray))(c23_receiver); }))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(void*, key, java_iterator_7 == nullptr ? J_F(((void**) java_iterable_7)[java_index_7]) : (void*) java_iterator_next(java_iterator_7));
            J_S(({ auto jo1 = J_X(J_X(java_to_string(key))); HashMap_put(J_F(this->flags), jo1, J_X(java_string_equalsIgnoreCase("true", J_X(java_to_string(J_X(({ void* c23_receiver = (void*) (variables); ((typeof(&JSONObject_get)) java_virtual_method(c23_receiver, "get", "get(String|)", (void*) &JSONObject_get))(c23_receiver, J_X(java_to_string(key))); }))))))); }));
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(({ void* c23_receiver = (void*) (seen); ((typeof(&JSONObject_keysAsArray)) java_virtual_method(c23_receiver, "keysAsArray", "keysAsArray()", (void*) &JSONObject_keysAsArray))(c23_receiver); }))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(void*, key, java_iterator_7 == nullptr ? J_F(((void**) java_iterable_7)[java_index_7]) : (void*) java_iterator_next(java_iterator_7));
            if (J_X((strcmp(J_X(java_to_string(J_X(({ void* c23_receiver = (void*) (seen); ((typeof(&JSONObject_get)) java_virtual_method(c23_receiver, "get", "get(String|)", (void*) &JSONObject_get))(c23_receiver, J_X(java_to_string(key))); })))), "true") == 0))) {
                J_S(HashSet_add(J_F(this->visited), J_X(java_to_string(key))));
            }
            }
        }
}


// throws Exception
bool GDDialogueTree_execute(GDDialogueTree* this, GDInstruction* instruction, const char* type, int64_t frame) {
        {
            J_VAR(const char*, c23Text1, type);
            { J_VAR0(const char*, requested); J_VAR0(const char*, path); J_VAR0(void*, owner); switch (J_X((J_X(java_string_equals(c23Text1, "KeyPressed")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "KeyReleased")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "LoadDialogueFromJsonFile")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "StartDialogueFromBranch")) ? 3 : J_X((J_X(java_string_equals(c23Text1, "IsDialogueRunning")) ? 4 : J_X((J_X(java_string_equals(c23Text1, "IsDialogueLineType")) ? 5 : J_X((J_X(java_string_equals(c23Text1, "IsCommandCalled")) ? 6 : J_X((J_X(java_string_equals(c23Text1, "GoToNextLine")) ? 7 : J_X((J_X(java_string_equals(c23Text1, "HasClippedTextScrollingCompleted")) ? 8 : J_X((J_X(java_string_equals(c23Text1, "CompleteClippedTextScrolling")) ? 9 : J_X((J_X(java_string_equals(c23Text1, "ScrollClippedText")) ? 10 : J_X((J_X(java_string_equals(c23Text1, "SelectPreviousOption")) ? 11 : J_X((J_X(java_string_equals(c23Text1, "SelectNextOption")) ? 12 : J_X((J_X(java_string_equals(c23Text1, "SelectOption")) ? 13 : J_X((J_X(java_string_equals(c23Text1, "ConfirmSelectOption")) ? 14 : J_X((J_X(java_string_equals(c23Text1, "HasSelectedOptionChanged")) ? 15 : J_X((J_X(java_string_equals(c23Text1, "WasBranchVisited")) ? 16 : J_X((J_X(java_string_equals(c23Text1, "SetBooleanVariable")) ? 17 : J_X((J_X(java_string_equals(c23Text1, "CompareDialogueStateBooleanVariable")) ? 18 : J_X((J_X(java_string_equals(c23Text1, "SaveState")) ? 19 : J_X((J_X(java_string_equals(c23Text1, "LoadState")) ? 20 : J_X((J_X(java_string_equals(c23Text1, "ClearState")) ? 21 : -1))))))))))))))))))))))))))))))))))))))))))))) {
                case 0:
                    return J_X(J_X(({ auto jo1 = J_X(J_F(instruction->base.state)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDInstructionState_held)) java_virtual_method(c23_receiver, "held", "held(String|)", (void*) &GDInstructionState_held))(c23_receiver, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))); }); })));
                case 1:
                    return J_X(J_X(({ auto jo2 = J_X(J_F(instruction->base.state)); ({ void* c23_receiver = (void*) (jo2); ((typeof(&GDInstructionState_justReleased)) java_virtual_method(c23_receiver, "justReleased", "justReleased(String|)", (void*) &GDInstructionState_justReleased))(c23_receiver, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))); }); })));
                case 2:
                    J_S(((typeof(&GDDialogueTree_load)) java_virtual_method(this, "load", "load(String|)", (void*) &GDDialogueTree_load))(this, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))));
                    break;
                case 3:
                    J_S(((typeof(&GDDialogueTree_start)) java_virtual_method(this, "start", "start(String|long|)", (void*) &GDDialogueTree_start))(this, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))); })), frame));
                    break;
                case 4:
                    return J_X(J_X(!J_X((J_F(this->kind)[0] == '\0'))));
                case 5:
                    return J_X(J_X(({ auto jo3 = J_X(J_F(this->kind)); java_string_equals(jo3, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))); }))); })));
                case 6:
                    J_S(J_SETV(requested, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))); }))));
                    if (J_X(J_X(J_F(this->called) != frame) || J_X(!J_X(HashMap_containsKey(J_F(this->commands), requested))))) {
                        return false;
                    }
                    J_S(J_SET(this->command, requested));
                    J_S(J_SET(this->parameters, J_X(HashMap_get(J_F(this->commands), requested))));
                    return true;
                case 7:
                    J_S(((typeof(&GDDialogueTree_next)) java_virtual_method(this, "next", "next(long|)", (void*) &GDDialogueTree_next))(this, frame));
                    break;
                case 8:
                    return J_X(J_X(J_F(this->visible) >= J_X(((int32_t) strlen(J_F(this->line))))));
                case 9:
                    J_S(J_SET(this->visible, J_X(((int32_t) strlen(J_F(this->line))))));
                    J_S(GDDialogueTree_runDirectives(this, frame));
                    break;
                case 10:
                    if (J_X(J_X(J_F(this->visible) < J_X(((int32_t) strlen(J_F(this->line))))) && J_X(({ auto jo4 = J_X(J_X(java_current_time_millis())); (bool) (jo4 >= J_F(this->waitUntil)); })))) {
                        uint16_t first = J_X(J_X(({ auto jo5 = J_X(J_F(this->line)); java_string_charAt(jo5, this->visible++); })));
                        if (J_X(first >= 0xd800 && first <= 0xdbff && J_X(J_F(this->visible) < J_X(((int32_t) strlen(J_F(this->line))))))) {
                            this->visible++;
                        }
                        J_S(GDDialogueTree_runDirectives(this, frame));
                    }
                    break;
                case 11:
                    J_S(GDDialogueTree_select(this, J_X(J_F(this->selected) - 1), frame));
                    break;
                case 12:
                    J_S(GDDialogueTree_select(this, J_X(J_F(this->selected) + 1), frame));
                    break;
                case 13:
                    J_S(GDDialogueTree_select(this, J_X(java_double_to_int32(J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_n)) java_virtual_method(c23_receiver, "n", "n(int|)", (void*) &GDInstruction_n))(c23_receiver, 0); })))), frame));
                    break;
                case 14:
                    if (J_X(!J_X(ArrayList_isEmpty(J_F(this->destinations))))) {
                        J_S(((typeof(&GDDialogueTree_start)) java_virtual_method(this, "start", "start(String|long|)", (void*) &GDDialogueTree_start))(this, J_X(ArrayList_get(J_F(this->destinations), J_F(this->selected))), frame));
                    }
                    break;
                case 15:
                    return J_X(J_X(frame == J_F(this->changed)));
                case 16:
                    return J_X(J_X(HashSet_contains(J_F(this->visited), J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))); })))));
                case 17:
                    J_S(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))); }))); HashMap_put(J_F(this->flags), jo6, J_X(java_string_equalsIgnoreCase("true", J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); }))))); }));
                    break;
                case 18:
                    return J_X(J_X(({ auto jo7 = J_X(J_X(((bool) java_unbox_int64_nullable(J_X(HashMap_getOrDefault(J_F(this->flags), J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstructionOperands_text)) java_virtual_method(c23_receiver, "text", "text(String|)", (void*) &GDInstructionOperands_text))(c23_receiver, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))); })), false)))))); (bool) (jo7 == J_X((strcmp(J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 1); })), "true") == 0))); })));
                case 19:
                    J_S(({ auto jo8 = J_X(J_F(instruction->base.variables)); auto jo9 = J_X(J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstructionOperands_owner)) java_virtual_method(c23_receiver, "owner", "owner(String|)", (void*) &GDInstructionOperands_owner))(c23_receiver, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))); }))); auto jo10 = J_X(J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))); ({ void* c23_receiver = (void*) (jo8); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, jo9, jo10, J_X(GDDialogueTree_saveState(this))); }); }));
                    break;
                case 20:
                    J_S(J_SETV(path, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstruction_p)) java_virtual_method(c23_receiver, "p", "p(int|)", (void*) &GDInstruction_p))(c23_receiver, 0); }))));
                    J_S(J_SETV(owner, J_X(({ void* c23_receiver = (void*) (instruction); ((typeof(&GDInstructionOperands_owner)) java_virtual_method(c23_receiver, "owner", "owner(String|)", (void*) &GDInstructionOperands_owner))(c23_receiver, path); }))));
                    if (J_X(({ void* c23_receiver = (void*) (J_F(instruction->base.variables)); ((typeof(&GDInstructionVariables_has)) java_virtual_method(c23_receiver, "has", "has(Any|String|)", (void*) &GDInstructionVariables_has))(c23_receiver, owner, path); }))) {
                        J_S(GDDialogueTree_loadState(this, J_X(java_to_string(J_X(({ void* c23_receiver = (void*) (J_F(instruction->base.variables)); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, owner, path); }))))));
                    }
                    break;
                case 21:
                    J_S(HashMap_clear(J_F(this->flags)));
                    J_S(HashSet_clear(J_F(this->visited)));
                    break;
                default:
                    return false;
            } }
        }
        return true;
}

