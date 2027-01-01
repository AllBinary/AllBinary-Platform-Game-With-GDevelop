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
JAVA_REFS_OF(GDNodeUtil, nullptr, JAVA_FIELD_OFFSET(GDNodeUtil, NULL_GDNODE), JAVA_FIELD_OFFSET(GDNodeUtil, gdNodesList), -1);




static void GDNodeUtil_staticInitBody(void) {
    J_S(J_SET(GDNodeUtil_instance, J_X(GDNodeUtil_new())));
}

void GDNodeUtil_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDNodeUtil", GDNodeUtil_staticInitBody);
}

void GDNodeUtil_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDNodeUtil", nullptr);
    java_register_class_name("GDNodeUtil", "org.allbinary.game.layout.GDNodeUtil");
    java_register_method("GDNodeUtil", "<new>", (void*) GDNodeUtil_new);
    java_register_method("GDNodeUtil", "getOrCreateInstance", (void*) GDNodeUtil_getOrCreateInstance);
    java_register_method("GDNodeUtil", "getOrCreateInstance(int|)", (void*) GDNodeUtil_getOrCreateInstance);
    java_register_method("GDNodeUtil", "getOrCreateInstance@2", (void*) GDNodeUtil_getOrCreateInstance);
    registered = true;
}

static void GDNodeUtil_initFields(GDNodeUtil* this) {
    J_S(J_SET(this->NULL_GDNODE, J_X(GDNode_new(J_X((Integer_staticInit(), Integer_MIN_VALUE))))));
    J_S(J_SET(this->gdNodesList, J_X(BasicArrayListD_new())));
}

void GDNodeUtil_init(GDNodeUtil* this) {
    GDNodeUtil_register();
    GDNodeUtil_staticInit();
    GDNodeUtil_initFields(this);
}

GDNodeUtil* GDNodeUtil_new(void) {
    GDNodeUtil* this = JAVA_NEW(GDNodeUtil);
    GDNodeUtil_init(this);
    return this;
}


GDNodeUtil* GDNodeUtil_getInstance(void) {
    GDNodeUtil_staticInit();
        return J_X(J_LS(GDNodeUtil_staticInit(), GDNodeUtil_instance));
}


GDNodes* GDNodeUtil_getOrCreateInstance(GDNodeUtil* this, int32_t index) {
        while (J_X(index > J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gdNodesList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) - 1))) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->gdNodesList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(GDNodes_new())); }));
        }
        return J_X(J_X(((GDNodes*) J_X(({ void* c23_receiver = (void*) (J_F(this->gdNodesList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })))));
}

