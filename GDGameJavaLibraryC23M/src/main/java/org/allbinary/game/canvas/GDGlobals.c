// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGlobals.h"
#include "org/allbinary/game/identification/GroupFactory.h"
#include "org/allbinary/logic/NullUtil.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/util/ArrayUtil.h"



void GDGlobals_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGlobals_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGlobals", nullptr);
    java_register_method("GDGlobals", "<new>", (void*) GDGlobals_new);
}

static void GDGlobals_initFields(GDGlobals* this) {
    this->nullUtil = NullUtil_getInstance();
    this->arrayUtil = ArrayUtil_getInstance();
    this->groupFactory = GroupFactory_getInstance();
    this->commonStrings = CommonStrings_getInstance();
}

void GDGlobals_init(GDGlobals* this) {
    GDGlobals_register();
    GDGlobals_staticInit();
    GDGlobals_initFields(this);
}

GDGlobals* GDGlobals_new(void) {
    GDGlobals* this = java_object_alloc(sizeof(GDGlobals), "GDGlobals");
    GDGlobals_init(this);
    return this;
}

