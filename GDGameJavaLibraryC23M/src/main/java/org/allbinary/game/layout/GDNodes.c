// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDNodes.h"
#include "org/allbinary/thread/NullRunnable.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/game/layout/GDNode.h")
#include "org/allbinary/game/layout/GDNode.h"
#endif





void GDNodes_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDNodes_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDNodes", nullptr);
    java_register_method("GDNodes", "<new>", (void*) GDNodes_new);
    java_register_method("GDNodes", "process", (void*) GDNodes_process);
    java_register_method("GDNodes", "process()", (void*) GDNodes_process);
    java_register_method("GDNodes", "process@1", (void*) GDNodes_process);
    java_register_method("GDNodes", "clear", (void*) GDNodes_clear);
    java_register_method("GDNodes", "clear()", (void*) GDNodes_clear);
    java_register_method("GDNodes", "clear@1", (void*) GDNodes_clear);
}

static void GDNodes_initFields(GDNodes* this) {
    this->runnableList = BasicArrayListD_new();
}

void GDNodes_init(GDNodes* this) {
    GDNodes_register();
    GDNodes_staticInit();
    GDNodes_initFields(this);
}

GDNodes* GDNodes_new(void) {
    GDNodes* this = java_object_alloc(sizeof(GDNodes), "GDNodes");
    GDNodes_init(this);
    return this;
}


void GDNodes_process(GDNodes* this) {
        GDNode* gdNode = nullptr;
        int32_t size2 = ({ void* c23_receiver = (void*) (this->runnableList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        for (int32_t index = 0; index < size2; index++) {
            gdNode = ((GDNode*) ({ void* c23_receiver = (void*) (this->runnableList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
            Runnable_run(gdNode->currentRunnable);
        }
}


void GDNodes_clear(GDNodes* this) {
        GDNode* gdNode = nullptr;
        int32_t size2 = ({ void* c23_receiver = (void*) (this->runnableList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        for (int32_t index = 0; index < size2; index++) {
            gdNode = ((GDNode*) ({ void* c23_receiver = (void*) (this->runnableList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
            gdNode->currentRunnable = NullRunnable_getInstance();
        }
}

