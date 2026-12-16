// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDNodeUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/game/layout/GDNode.h")
#include "org/allbinary/game/layout/GDNode.h"
#endif
#if __has_include("org/allbinary/game/layout/GDNodes.h")
#include "org/allbinary/game/layout/GDNodes.h"
#endif


static GDNodeUtil* GDNodeUtil_instance;



void GDNodeUtil_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDNodeUtil_instance = GDNodeUtil_new();
}

void GDNodeUtil_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDNodeUtil", nullptr);
    java_register_method("GDNodeUtil", "<new>", (void*) GDNodeUtil_new);
    java_register_method("GDNodeUtil", "getOrCreateInstance", (void*) GDNodeUtil_getOrCreateInstance);
    java_register_method("GDNodeUtil", "getOrCreateInstance(int|)", (void*) GDNodeUtil_getOrCreateInstance);
    java_register_method("GDNodeUtil", "getOrCreateInstance@2", (void*) GDNodeUtil_getOrCreateInstance);
}

static void GDNodeUtil_initFields(GDNodeUtil* this) {
    this->NULL_GDNODE = GDNode_new((Integer_staticInit(), Integer_MIN_VALUE));
    this->gdNodesList = BasicArrayListD_new();
}

void GDNodeUtil_init(GDNodeUtil* this) {
    GDNodeUtil_register();
    GDNodeUtil_staticInit();
    GDNodeUtil_initFields(this);
}

GDNodeUtil* GDNodeUtil_new(void) {
    GDNodeUtil* this = java_object_alloc(sizeof(GDNodeUtil), "GDNodeUtil");
    GDNodeUtil_init(this);
    return this;
}


GDNodeUtil* GDNodeUtil_getInstance(void) {
    GDNodeUtil_staticInit();
        return (GDNodeUtil_staticInit(), GDNodeUtil_instance);
}


GDNodes* GDNodeUtil_getOrCreateInstance(GDNodeUtil* this, int32_t index) {
        while (index > ({ void* c23_receiver = (void*) (this->gdNodesList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }) - 1) {
            ({ void* c23_receiver = (void*) (this->gdNodesList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, GDNodes_new()); });
        }
        return ((GDNodes*) ({ void* c23_receiver = (void*) (this->gdNodesList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
}

