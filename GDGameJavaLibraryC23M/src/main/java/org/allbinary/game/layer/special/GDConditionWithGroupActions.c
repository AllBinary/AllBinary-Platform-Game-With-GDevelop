// Generated Code Do Not Modify
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/string/CommonSeps.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif
#if __has_include("org/allbinary/game/layer/special/Any.h")
#include "org/allbinary/game/layer/special/Any.h"
#endif
#if __has_include("org/allbinary/logic/string/Any.h")
#include "org/allbinary/logic/string/Any.h"
#endif
#if __has_include("org/allbinary/string/Any.h")
#include "org/allbinary/string/Any.h"
#endif
#if __has_include("org/allbinary/util/Any.h")
#include "org/allbinary/util/Any.h"
#endif
#if __has_include("org/allbinary/util/Any.h")
#include "org/allbinary/util/Any.h"
#endif
#if __has_include("opengles/Any.h")
#include "opengles/Any.h"
#endif


GDConditionWithGroupActions* GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS;



void GDConditionWithGroupActions_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS = GDConditionWithGroupActions_new();
}

void GDConditionWithGroupActions_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDConditionWithGroupActions", nullptr);
    java_register_method("GDConditionWithGroupActions", "<new>", (void*) GDConditionWithGroupActions_new);
    java_register_method("GDConditionWithGroupActions", "append", (void*) GDConditionWithGroupActions_append);
    java_register_method("GDConditionWithGroupActions", "append(StringMaker|)", (void*) GDConditionWithGroupActions_append);
    java_register_method("GDConditionWithGroupActions", "append@2", (void*) GDConditionWithGroupActions_append);
}

static void GDConditionWithGroupActions_initFields(GDConditionWithGroupActions* this) {
    this->groupWithActionsList = BasicArrayListD_new();
    this->actionForGroupsList = BasicArrayListD_new();
}


void GDConditionWithGroupActions_init(GDConditionWithGroupActions* this) {
    GDConditionWithGroupActions_register();
    GDConditionWithGroupActions_staticInit();
    GDConditionWithGroupActions_initFields(this);
}

GDConditionWithGroupActions* GDConditionWithGroupActions_new(void) {
    GDConditionWithGroupActions* this = java_object_alloc(sizeof(GDConditionWithGroupActions), "GDConditionWithGroupActions");
    GDConditionWithGroupActions_init(this);
    return this;
}


void GDConditionWithGroupActions_append(GDConditionWithGroupActions* this, StringMaker* stringBuilder) {
        ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, "GDConditionWithGroupActions: "); });
        int32_t size = ({ void* c23_receiver = (void*) (this->groupWithActionsList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, size); });
        ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, CommonSeps_getInstance()->SPACE); });
        for (int32_t index = 0; index < size; index++) {
            ({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, java_string_of(({ void* c23_receiver = (void*) (this->groupWithActionsList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))); });
        }
}

