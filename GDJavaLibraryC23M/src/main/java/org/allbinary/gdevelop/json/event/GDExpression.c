// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/event/GDExpression.h"





void GDExpression_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDExpression_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDExpression", nullptr);
    java_register_method("GDExpression", "toString", (void*) GDExpression_toString);
    java_register_method("GDExpression", "toString()", (void*) GDExpression_toString);
    java_register_method("GDExpression", "toString@1", (void*) GDExpression_toString);
}

static void GDExpression_initFields(GDExpression* this) {
    
}


void GDExpression_init(GDExpression* this, const char* plainString) {
    GDExpression_register();
    GDExpression_staticInit();
    GDExpression_initFields(this);
        this->plainString = plainString;
}

GDExpression* GDExpression_new(const char* plainString) {
    GDExpression* this = java_object_alloc(sizeof(GDExpression), "GDExpression");
    GDExpression_init(this, plainString);
    return this;
}


const char* GDExpression_toString(GDExpression* this) {
        return this->plainString;
}

