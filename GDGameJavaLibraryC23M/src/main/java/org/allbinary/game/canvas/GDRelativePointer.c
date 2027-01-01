// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDRelativePointer.h"
#include "org/allbinary/graphics/GPoint.h"


static constexpr double GDRelativePointer_DEFAULT_TOUCH_SPEED = 2.0;
JAVA_REFS_OF(GDRelativePointer, nullptr, JAVA_FIELD_OFFSET(GDRelativePointer, active), JAVA_FIELD_OFFSET(GDRelativePointer, contact), JAVA_FIELD_OFFSET(GDRelativePointer, releaseWithContact), JAVA_FIELD_OFFSET(GDRelativePointer, contactId), JAVA_FIELD_OFFSET(GDRelativePointer, x), JAVA_FIELD_OFFSET(GDRelativePointer, y), JAVA_FIELD_OFFSET(GDRelativePointer, sampled), JAVA_FIELD_OFFSET(GDRelativePointer, dx), JAVA_FIELD_OFFSET(GDRelativePointer, dy), JAVA_FIELD_OFFSET(GDRelativePointer, touchSpeed), -1);










static void GDRelativePointer_staticInitBody(void) {
}

void GDRelativePointer_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDRelativePointer", GDRelativePointer_staticInitBody);
}

void GDRelativePointer_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDRelativePointer", nullptr);
    java_register_class_name("GDRelativePointer", "org.allbinary.game.canvas.GDRelativePointer");
    java_register_method("GDRelativePointer", "<new>", (void*) GDRelativePointer_new);
    java_register_method("GDRelativePointer", "active", (void*) GDRelativePointer_active);
    java_register_method("GDRelativePointer", "active()", (void*) GDRelativePointer_active);
    java_register_method("GDRelativePointer", "active@1", (void*) GDRelativePointer_active);
    java_register_method("GDRelativePointer", "request", (void*) GDRelativePointer_request);
    java_register_method("GDRelativePointer", "request(int|int|)", (void*) GDRelativePointer_request);
    java_register_method("GDRelativePointer", "request@3", (void*) GDRelativePointer_request);
    java_register_method("GDRelativePointer", "exit", (void*) GDRelativePointer_exit);
    java_register_method("GDRelativePointer", "exit()", (void*) GDRelativePointer_exit);
    java_register_method("GDRelativePointer", "exit@1", (void*) GDRelativePointer_exit);
    java_register_method("GDRelativePointer", "reset", (void*) GDRelativePointer_reset);
    java_register_method("GDRelativePointer", "reset()", (void*) GDRelativePointer_reset);
    java_register_method("GDRelativePointer", "reset@1", (void*) GDRelativePointer_reset);
    java_register_method("GDRelativePointer", "pressed", (void*) GDRelativePointer_pressed);
    java_register_method("GDRelativePointer", "pressed(int|GPoint|)", (void*) GDRelativePointer_pressed);
    java_register_method("GDRelativePointer", "pressed@3", (void*) GDRelativePointer_pressed);
    java_register_method("GDRelativePointer", "moved", (void*) GDRelativePointer_moved);
    java_register_method("GDRelativePointer", "moved(int|GPoint|boolean|)", (void*) GDRelativePointer_moved);
    java_register_method("GDRelativePointer", "moved@4", (void*) GDRelativePointer_moved);
    java_register_method("GDRelativePointer", "hover", (void*) GDRelativePointer_hover);
    java_register_method("GDRelativePointer", "hover(int|int|)", (void*) GDRelativePointer_hover);
    java_register_method("GDRelativePointer", "hover@3", (void*) GDRelativePointer_hover);
    java_register_method("GDRelativePointer", "finishFrame", (void*) GDRelativePointer_finishFrame);
    java_register_method("GDRelativePointer", "finishFrame()", (void*) GDRelativePointer_finishFrame);
    java_register_method("GDRelativePointer", "finishFrame@1", (void*) GDRelativePointer_finishFrame);
    registered = true;
}

static void GDRelativePointer_initFields(GDRelativePointer* this) {
    
    
    
    
    
    
    
    
    
    J_S(J_SET(this->touchSpeed, J_F(GDRelativePointer_DEFAULT_TOUCH_SPEED)));
}

void GDRelativePointer_init(GDRelativePointer* this) {
    GDRelativePointer_register();
    GDRelativePointer_staticInit();
    GDRelativePointer_initFields(this);
}

GDRelativePointer* GDRelativePointer_new(void) {
    GDRelativePointer* this = JAVA_NEW(GDRelativePointer);
    GDRelativePointer_init(this);
    return this;
}


bool GDRelativePointer_active(GDRelativePointer* this) {
        return J_X(J_F(this->active));
}


void GDRelativePointer_request(GDRelativePointer* this, int32_t mouseX, int32_t mouseY) {
        if (J_F(this->active)) {
            return;
        }
        J_S(J_SET(this->active, true));
        J_S(J_SET(this->releaseWithContact, J_F(this->contact)));
        if (J_X(!J_F(this->contact))) {
            J_S(J_SET(this->x, mouseX));
            J_S(J_SET(this->y, mouseY));
        }
        J_S(J_SET(this->sampled, true));
        J_S(J_SET(this->dx, 0.0));
        J_S(J_SET(this->dy, 0.0));
}


void GDRelativePointer_exit(GDRelativePointer* this) {
        J_S(J_SET(this->active, false));
        J_S(J_SET(this->releaseWithContact, false));
        J_S(J_SET(this->dx, 0.0));
        J_S(J_SET(this->dy, 0.0));
}


void GDRelativePointer_reset(GDRelativePointer* this) {
        J_S(((typeof(&GDRelativePointer_exit)) java_virtual_method(this, "exit", "exit()", (void*) &GDRelativePointer_exit))(this));
        J_S(J_SET(this->contact, false));
        J_S(J_SET(this->sampled, false));
        J_S(J_SET(this->touchSpeed, J_F(GDRelativePointer_DEFAULT_TOUCH_SPEED)));
}


void GDRelativePointer_pressed(GDRelativePointer* this, int32_t id, GPoint* point) {
        if (J_X(J_F(this->contact) && J_X(J_F(this->contactId) != id))) {
            return;
        }
        J_S(J_SET(this->contact, true));
        J_S(J_SET(this->contactId, id));
        J_S(J_SET(this->x, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))));
        J_S(J_SET(this->y, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))));
        J_S(J_SET(this->sampled, true));
}


void GDRelativePointer_moved(GDRelativePointer* this, int32_t id, GPoint* point, bool ended) {
        if (J_X(J_X(!J_F(this->contact)) || J_X(id != J_F(this->contactId)))) {
            return;
        }
        if (J_F(this->active)) {
            J_S(({ auto jold = J_L(this->dx); this->dx = (typeof_unqual(this->dx)) (jold + (J_X(({ auto jo1 = J_X((J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo2 - J_F(this->x); })))); ((double) jo1) * J_F(this->touchSpeed); })))); }));
            J_S(({ auto jold = J_L(this->dy); this->dy = (typeof_unqual(this->dy)) (jold + (J_X(({ auto jo3 = J_X((J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo4 - J_F(this->y); })))); ((double) jo3) * J_F(this->touchSpeed); })))); }));
        }
        J_S(J_SET(this->x, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))));
        J_S(J_SET(this->y, J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))));
        J_S(J_SET(this->sampled, true));
        if (ended) {
            J_S(J_SET(this->contact, false));
            if (J_F(this->releaseWithContact)) {
                J_S(((typeof(&GDRelativePointer_exit)) java_virtual_method(this, "exit", "exit()", (void*) &GDRelativePointer_exit))(this));
            }
        }
}


void GDRelativePointer_hover(GDRelativePointer* this, int32_t mouseX, int32_t mouseY) {
        if (J_X(J_X(J_X(!J_F(this->active)) || J_F(this->contact)) || J_F(this->sampled))) {
            return;
        }
        J_S(this->dx += J_X(mouseX - J_F(this->x)));
        J_S(this->dy += J_X(mouseY - J_F(this->y)));
        J_S(J_SET(this->x, mouseX));
        J_S(J_SET(this->y, mouseY));
        J_S(J_SET(this->sampled, true));
}


void GDRelativePointer_finishFrame(GDRelativePointer* this) {
        J_S(J_SET(this->sampled, false));
        J_S(J_SET(this->dx, 0.0));
        J_S(J_SET(this->dy, 0.0));
}

