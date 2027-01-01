// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDNodes.h"
#include "org/allbinary/thread/NullRunnable.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/game/layout/GDNode.h")
#include "org/allbinary/game/layout/GDNode.h"
#endif


JAVA_REFS_OF(GDNodes, nullptr, JAVA_FIELD_OFFSET(GDNodes, runnableList), -1);




static void GDNodes_staticInitBody(void) {
}

void GDNodes_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDNodes", GDNodes_staticInitBody);
}

void GDNodes_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDNodes", nullptr);
    java_register_class_name("GDNodes", "org.allbinary.game.layout.GDNodes");
    java_register_method("GDNodes", "<new>", (void*) GDNodes_new);
    java_register_method("GDNodes", "process", (void*) GDNodes_process);
    java_register_method("GDNodes", "process()", (void*) GDNodes_process);
    java_register_method("GDNodes", "process@1", (void*) GDNodes_process);
    java_register_method("GDNodes", "clear", (void*) GDNodes_clear);
    java_register_method("GDNodes", "clear()", (void*) GDNodes_clear);
    java_register_method("GDNodes", "clear@1", (void*) GDNodes_clear);
    registered = true;
}

static void GDNodes_initFields(GDNodes* this) {
    J_S(J_SET(this->runnableList, J_X(BasicArrayListD_new())));
}

void GDNodes_init(GDNodes* this) {
    GDNodes_register();
    GDNodes_staticInit();
    GDNodes_initFields(this);
}

GDNodes* GDNodes_new(void) {
    GDNodes* this = JAVA_NEW(GDNodes);
    GDNodes_init(this);
    return this;
}


void GDNodes_process(GDNodes* this) {
        J_VAR0(GDNode*, gdNode);
        int32_t size2 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->runnableList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        for (int32_t index = 0; index < size2; index++) {
            J_S(J_SETV(gdNode, J_X(((GDNode*) J_X(({ void* c23_receiver = (void*) (J_F(this->runnableList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))));
            J_S(Runnable_run(J_F(gdNode->currentRunnable)));
        }
}


void GDNodes_clear(GDNodes* this) {
        J_VAR0(GDNode*, gdNode);
        int32_t size2 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->runnableList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        for (int32_t index = 0; index < size2; index++) {
            J_S(J_SETV(gdNode, J_X(((GDNode*) J_X(({ void* c23_receiver = (void*) (J_F(this->runnableList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))));
            J_S(J_SET(gdNode->currentRunnable, J_X(NullRunnable_getInstance())));
        }
}

