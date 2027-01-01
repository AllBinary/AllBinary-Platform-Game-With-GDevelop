// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDPhysicsContacts.h"
#include "org/jbox2d/dynamics/Body.h"
#include "org/jbox2d/dynamics/contacts/ContactEdge.h"


JAVA_REFS_OF(GDPhysicsContacts, nullptr, JAVA_FIELD_OFFSET(GDPhysicsContacts, previous), JAVA_FIELD_OFFSET(GDPhysicsContacts, current), -1);





static void GDPhysicsContacts_staticInitBody(void) {
}

void GDPhysicsContacts_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDPhysicsContacts", GDPhysicsContacts_staticInitBody);
}

void GDPhysicsContacts_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDPhysicsContacts", nullptr);
    java_register_class_name("GDPhysicsContacts", "org.allbinary.game.canvas.GDPhysicsContacts");
    java_register_method("GDPhysicsContacts", "<new>", (void*) GDPhysicsContacts_new);
    java_register_method("GDPhysicsContacts", "begin", (void*) GDPhysicsContacts_begin);
    java_register_method("GDPhysicsContacts", "begin(Body|)", (void*) GDPhysicsContacts_begin);
    java_register_method("GDPhysicsContacts", "begin@2", (void*) GDPhysicsContacts_begin);
    java_register_method("GDPhysicsContacts", "sample", (void*) GDPhysicsContacts_sample);
    java_register_method("GDPhysicsContacts", "sample(Body|)", (void*) GDPhysicsContacts_sample);
    java_register_method("GDPhysicsContacts", "sample@2", (void*) GDPhysicsContacts_sample);
    java_register_method("GDPhysicsContacts", "touching", (void*) GDPhysicsContacts_touching);
    java_register_method("GDPhysicsContacts", "touching(Body|boolean|)", (void*) GDPhysicsContacts_touching);
    java_register_method("GDPhysicsContacts", "touching@3", (void*) GDPhysicsContacts_touching);
    registered = true;
}

static void GDPhysicsContacts_initFields(GDPhysicsContacts* this) {
    J_S(J_SET(this->previous, J_X(IdentityHashMap_new())));
    J_S(J_SET(this->current, J_X(IdentityHashMap_new())));
}

void GDPhysicsContacts_init(GDPhysicsContacts* this) {
    GDPhysicsContacts_register();
    GDPhysicsContacts_staticInit();
    GDPhysicsContacts_initFields(this);
}

GDPhysicsContacts* GDPhysicsContacts_new(void) {
    GDPhysicsContacts* this = JAVA_NEW(GDPhysicsContacts);
    GDPhysicsContacts_init(this);
    return this;
}


void GDPhysicsContacts_begin(GDPhysicsContacts* this, Body* body) {
        J_S(IdentityHashMap_clear(J_F(this->previous)));
        {
        J_VAR(ContactEdge*, edge, J_X(({ void* c23_receiver = (void*) (body); ((typeof(&Body_getContactList)) java_virtual_method(c23_receiver, "getContactList", "getContactList()", (void*) &Body_getContactList))(c23_receiver); })));
        for (; edge != nullptr; J_S(J_SETV(edge, J_F(edge->next)))) {
            if (J_X(({ void* c23_receiver = (void*) (J_F(edge->contact)); ((typeof(&Contact_isTouching)) java_virtual_method(c23_receiver, "isTouching", "isTouching()", (void*) &Contact_isTouching))(c23_receiver); }))) {
                J_S(IdentityHashMap_put(J_F(this->previous), J_F(edge->other), true));
            }
        }
        }
        J_S(IdentityHashMap_clear(J_F(this->current)));
}


void GDPhysicsContacts_sample(GDPhysicsContacts* this, Body* body) {
        {
        J_VAR(ContactEdge*, edge, J_X(({ void* c23_receiver = (void*) (body); ((typeof(&Body_getContactList)) java_virtual_method(c23_receiver, "getContactList", "getContactList()", (void*) &Body_getContactList))(c23_receiver); })));
        for (; edge != nullptr; J_S(J_SETV(edge, J_F(edge->next)))) {
            if (J_X(({ void* c23_receiver = (void*) (J_F(edge->contact)); ((typeof(&Contact_isTouching)) java_virtual_method(c23_receiver, "isTouching", "isTouching()", (void*) &Contact_isTouching))(c23_receiver); }))) {
                J_S(IdentityHashMap_put(J_F(this->current), J_F(edge->other), true));
            }
        }
        }
}


bool GDPhysicsContacts_touching(GDPhysicsContacts* this, Body* other, bool started) {
        return J_X(J_X(J_X(IdentityHashMap_containsKey(J_F(this->current), other)) && (J_X(!started || J_X(!J_X(IdentityHashMap_containsKey(J_F(this->previous), other)))))));
}

