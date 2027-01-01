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


GDConditionWithGroupActions* GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS;
JAVA_REFS_OF(GDConditionWithGroupActions, nullptr, JAVA_FIELD_OFFSET(GDConditionWithGroupActions, groupWithActionsList), JAVA_FIELD_OFFSET(GDConditionWithGroupActions, actionForGroupsList), -1);




static void GDConditionWithGroupActions_staticInitBody(void) {
    J_S(J_SET(GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS, J_X(GDConditionWithGroupActions_new())));
}

void GDConditionWithGroupActions_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.special.GDConditionWithGroupActions", GDConditionWithGroupActions_staticInitBody);
}

void GDConditionWithGroupActions_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDConditionWithGroupActions", nullptr);
    java_register_class_name("GDConditionWithGroupActions", "org.allbinary.game.layer.special.GDConditionWithGroupActions");
    java_register_method("GDConditionWithGroupActions", "<new>", (void*) GDConditionWithGroupActions_new);
    java_register_method("GDConditionWithGroupActions", "append", (void*) GDConditionWithGroupActions_append);
    java_register_method("GDConditionWithGroupActions", "append(StringMaker|)", (void*) GDConditionWithGroupActions_append);
    java_register_method("GDConditionWithGroupActions", "append@2", (void*) GDConditionWithGroupActions_append);
    registered = true;
}

static void GDConditionWithGroupActions_initFields(GDConditionWithGroupActions* this) {
    J_S(J_SET(this->groupWithActionsList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->actionForGroupsList, J_X(BasicArrayListD_new())));
}


void GDConditionWithGroupActions_init(GDConditionWithGroupActions* this) {
    GDConditionWithGroupActions_register();
    GDConditionWithGroupActions_staticInit();
    GDConditionWithGroupActions_initFields(this);
}

GDConditionWithGroupActions* GDConditionWithGroupActions_new(void) {
    GDConditionWithGroupActions* this = JAVA_NEW(GDConditionWithGroupActions);
    GDConditionWithGroupActions_init(this);
    return this;
}


void GDConditionWithGroupActions_append(GDConditionWithGroupActions* this, StringMaker* stringBuilder) {
        J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, "GDConditionWithGroupActions: "); }));
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->groupWithActionsList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, size); }));
        J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_X(CommonSeps_getInstance())->SPACE)); }));
        for (int32_t index = 0; index < size; index++) {
            J_S(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_X(java_to_string(J_X(({ void* c23_receiver = (void*) (J_F(this->groupWithActionsList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))); }));
        }
}

