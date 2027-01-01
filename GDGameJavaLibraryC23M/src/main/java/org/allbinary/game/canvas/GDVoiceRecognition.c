// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDVoiceRecognition.h"


JAVA_REFS_OF(GDVoiceRecognition, nullptr, JAVA_FIELD_OFFSET(GDVoiceRecognition, status), JAVA_FIELD_OFFSET(GDVoiceRecognition, error), JAVA_FIELD_OFFSET(GDVoiceRecognition, result), JAVA_FIELD_OFFSET(GDVoiceRecognition, success), JAVA_FIELD_OFFSET(GDVoiceRecognition, failed), -1);











static void GDVoiceRecognition_staticInitBody(void) {
}

void GDVoiceRecognition_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDVoiceRecognition", GDVoiceRecognition_staticInitBody);
}

void GDVoiceRecognition_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDVoiceRecognition", nullptr);
    java_register_class_name("GDVoiceRecognition", "org.allbinary.game.canvas.GDVoiceRecognition");
    java_register_method("GDVoiceRecognition", "<new>", (void*) GDVoiceRecognition_new);
    java_register_method("GDVoiceRecognition", "listen", (void*) GDVoiceRecognition_listen);
    java_register_method("GDVoiceRecognition", "listen(String|)", (void*) GDVoiceRecognition_listen);
    java_register_method("GDVoiceRecognition", "listen@2", (void*) GDVoiceRecognition_listen);
    java_register_method("GDVoiceRecognition", "begin", (void*) GDVoiceRecognition_begin);
    java_register_method("GDVoiceRecognition", "begin(String|)", (void*) GDVoiceRecognition_begin);
    java_register_method("GDVoiceRecognition", "begin@2", (void*) GDVoiceRecognition_begin);
    java_register_method("GDVoiceRecognition", "reject", (void*) GDVoiceRecognition_reject);
    java_register_method("GDVoiceRecognition", "reject(String|)", (void*) GDVoiceRecognition_reject);
    java_register_method("GDVoiceRecognition", "reject@2", (void*) GDVoiceRecognition_reject);
    java_register_method("GDVoiceRecognition", "recognized", (void*) GDVoiceRecognition_recognized);
    java_register_method("GDVoiceRecognition", "recognized(String|)", (void*) GDVoiceRecognition_recognized);
    java_register_method("GDVoiceRecognition", "recognized@2", (void*) GDVoiceRecognition_recognized);
    java_register_method("GDVoiceRecognition", "success", (void*) GDVoiceRecognition_success);
    java_register_method("GDVoiceRecognition", "success()", (void*) GDVoiceRecognition_success);
    java_register_method("GDVoiceRecognition", "success@1", (void*) GDVoiceRecognition_success);
    java_register_method("GDVoiceRecognition", "failed", (void*) GDVoiceRecognition_failed);
    java_register_method("GDVoiceRecognition", "failed()", (void*) GDVoiceRecognition_failed);
    java_register_method("GDVoiceRecognition", "failed@1", (void*) GDVoiceRecognition_failed);
    java_register_method("GDVoiceRecognition", "status", (void*) GDVoiceRecognition_status);
    java_register_method("GDVoiceRecognition", "status()", (void*) GDVoiceRecognition_status);
    java_register_method("GDVoiceRecognition", "status@1", (void*) GDVoiceRecognition_status);
    java_register_method("GDVoiceRecognition", "error", (void*) GDVoiceRecognition_error);
    java_register_method("GDVoiceRecognition", "error()", (void*) GDVoiceRecognition_error);
    java_register_method("GDVoiceRecognition", "error@1", (void*) GDVoiceRecognition_error);
    java_register_method("GDVoiceRecognition", "result", (void*) GDVoiceRecognition_result);
    java_register_method("GDVoiceRecognition", "result()", (void*) GDVoiceRecognition_result);
    java_register_method("GDVoiceRecognition", "result@1", (void*) GDVoiceRecognition_result);
    registered = true;
}

static void GDVoiceRecognition_initFields(GDVoiceRecognition* this) {
    J_S(J_SET(this->status, ""));
    J_S(J_SET(this->error, ""));
    J_S(J_SET(this->result, ""));
    
    
}

void GDVoiceRecognition_init(GDVoiceRecognition* this) {
    GDVoiceRecognition_register();
    GDVoiceRecognition_staticInit();
    GDVoiceRecognition_initFields(this);
}

GDVoiceRecognition* GDVoiceRecognition_new(void) {
    GDVoiceRecognition* this = JAVA_NEW(GDVoiceRecognition);
    GDVoiceRecognition_init(this);
    return this;
}


void GDVoiceRecognition_listen(GDVoiceRecognition* this, const char* language) {
        J_S(GDVoiceRecognition_reject(this, "Speech recognition unavailable"));
}


void GDVoiceRecognition_begin(GDVoiceRecognition* this, const char* message) {
        J_S(J_SET(this->success, false));
        J_S(J_SET(this->failed, false));
        J_S(J_SET(this->error, ""));
        J_S(J_SET(this->result, ""));
        J_S(J_SET(this->status, message));
}


void GDVoiceRecognition_reject(GDVoiceRecognition* this, const char* message) {
        J_S(GDVoiceRecognition_begin(this, message));
        J_S(J_SET(this->error, message));
        J_S(J_SET(this->failed, true));
}


void GDVoiceRecognition_recognized(GDVoiceRecognition* this, const char* text) {
        J_S(GDVoiceRecognition_begin(this, "Recognized"));
        J_S(J_SET(this->result, text));
        J_S(J_SET(this->success, true));
}


bool GDVoiceRecognition_success(GDVoiceRecognition* this) {
        return J_X(J_F(this->success));
}


bool GDVoiceRecognition_failed(GDVoiceRecognition* this) {
        return J_X(J_F(this->failed));
}


const char* GDVoiceRecognition_status(GDVoiceRecognition* this) {
        return J_X(J_F(this->status));
}


const char* GDVoiceRecognition_error(GDVoiceRecognition* this) {
        return J_X(J_F(this->error));
}


const char* GDVoiceRecognition_result(GDVoiceRecognition* this) {
        return J_X(J_F(this->result));
}

