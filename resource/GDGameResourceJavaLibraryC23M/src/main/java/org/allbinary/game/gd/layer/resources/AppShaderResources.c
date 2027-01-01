// Generated Code Do Not Modify
#include "org/allbinary/game/gd/layer/resources/AppShaderResources.h"


static AppShaderResources* AppShaderResources_instance;
JAVA_REFS_OF(AppShaderResources, nullptr, JAVA_FIELD_OFFSET(AppShaderResources, LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER), JAVA_FIELD_OFFSET(AppShaderResources, LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER), JAVA_FIELD_OFFSET(AppShaderResources, VERTEX_ARRAY), JAVA_FIELD_OFFSET(AppShaderResources, FRAGMENT_ARRAY), -1);





static void AppShaderResources_staticInitBody(void) {
    J_S(J_SET(AppShaderResources_instance, J_X(AppShaderResources_new())));
}

void AppShaderResources_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.gd.layer.resources.AppShaderResources", AppShaderResources_staticInitBody);
}

void AppShaderResources_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("AppShaderResources", nullptr);
    java_register_class_name("AppShaderResources", "org.allbinary.game.gd.layer.resources.AppShaderResources");
    java_register_method("AppShaderResources", "<new>", (void*) AppShaderResources_new);
    java_register_method("AppShaderResources", "getVertexShader", (void*) AppShaderResources_getVertexShader);
    java_register_method("AppShaderResources", "getVertexShader(int|)", (void*) AppShaderResources_getVertexShader);
    java_register_method("AppShaderResources", "getVertexShader@2", (void*) AppShaderResources_getVertexShader);
    java_register_method("AppShaderResources", "getFragmentShader", (void*) AppShaderResources_getFragmentShader);
    java_register_method("AppShaderResources", "getFragmentShader(int|)", (void*) AppShaderResources_getFragmentShader);
    java_register_method("AppShaderResources", "getFragmentShader@2", (void*) AppShaderResources_getFragmentShader);
    registered = true;
}

static void AppShaderResources_initFields(AppShaderResources* this) {
    J_S(J_SET(this->LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER, "like2_fixed_pipeline_lighting_vertex_shader_glsl"));
    J_S(J_SET(this->LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER, "like2_fixed_pipeline_lighting_fragment_shader_glsl"));
    J_S(J_SET(this->VERTEX_ARRAY, J_X(((const char**) JAVA_ARRAY_FROM(const char*, 1, (const char*[]){ "like2_fixed_pipeline_lighting_vertex_shader_glsl" })))));
    J_S(J_SET(this->FRAGMENT_ARRAY, J_X(((const char**) JAVA_ARRAY_FROM(const char*, 1, (const char*[]){ "like2_fixed_pipeline_lighting_fragment_shader_glsl" })))));
}

void AppShaderResources_init(AppShaderResources* this) {
    AppShaderResources_register();
    AppShaderResources_staticInit();
    AppShaderResources_initFields(this);
}

AppShaderResources* AppShaderResources_new(void) {
    AppShaderResources* this = JAVA_NEW(AppShaderResources);
    AppShaderResources_init(this);
    return this;
}


AppShaderResources* AppShaderResources_getInstance(void) {
    AppShaderResources_staticInit();
        return J_X(J_LS(AppShaderResources_staticInit(), AppShaderResources_instance));
}


const char* AppShaderResources_getVertexShader(AppShaderResources* this, int32_t shaderIndex) {
        return J_X(J_L((*JAVA_AT(J_F(this->VERTEX_ARRAY), shaderIndex))));
}


const char* AppShaderResources_getFragmentShader(AppShaderResources* this, int32_t shaderIndex) {
        return J_X(J_L((*JAVA_AT(J_F(this->FRAGMENT_ARRAY), shaderIndex))));
}

