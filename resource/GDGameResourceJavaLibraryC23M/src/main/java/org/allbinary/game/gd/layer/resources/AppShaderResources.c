// Generated Code Do Not Modify
#include "org/allbinary/game/gd/layer/resources/AppShaderResources.h"


static AppShaderResources* AppShaderResources_instance;




void AppShaderResources_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    AppShaderResources_instance = AppShaderResources_new();
}

void AppShaderResources_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("AppShaderResources", nullptr);
    java_register_method("AppShaderResources", "<new>", (void*) AppShaderResources_new);
    java_register_method("AppShaderResources", "getVertexShader", (void*) AppShaderResources_getVertexShader);
    java_register_method("AppShaderResources", "getVertexShader(int|)", (void*) AppShaderResources_getVertexShader);
    java_register_method("AppShaderResources", "getVertexShader@2", (void*) AppShaderResources_getVertexShader);
    java_register_method("AppShaderResources", "getFragmentShader", (void*) AppShaderResources_getFragmentShader);
    java_register_method("AppShaderResources", "getFragmentShader(int|)", (void*) AppShaderResources_getFragmentShader);
    java_register_method("AppShaderResources", "getFragmentShader@2", (void*) AppShaderResources_getFragmentShader);
}

static void AppShaderResources_initFields(AppShaderResources* this) {
    this->LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl";
    this->LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl";
    this->VERTEX_ARRAY = ((const char**) java_array_from(sizeof(const char*), sizeof((const char*[]){ this->LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER }) / sizeof(const char*), (const char*[]){ this->LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER }));
    this->FRAGMENT_ARRAY = ((const char**) java_array_from(sizeof(const char*), sizeof((const char*[]){ this->LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER }) / sizeof(const char*), (const char*[]){ this->LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER }));
}

void AppShaderResources_init(AppShaderResources* this) {
    AppShaderResources_register();
    AppShaderResources_staticInit();
    AppShaderResources_initFields(this);
}

AppShaderResources* AppShaderResources_new(void) {
    AppShaderResources* this = java_object_alloc(sizeof(AppShaderResources), "AppShaderResources");
    AppShaderResources_init(this);
    return this;
}


AppShaderResources* AppShaderResources_getInstance(void) {
    AppShaderResources_staticInit();
        return (AppShaderResources_staticInit(), AppShaderResources_instance);
}


const char* AppShaderResources_getVertexShader(AppShaderResources* this, int32_t shaderIndex) {
        return this->VERTEX_ARRAY[shaderIndex];
}


const char* AppShaderResources_getFragmentShader(AppShaderResources* this, int32_t shaderIndex) {
        return this->FRAGMENT_ARRAY[shaderIndex];
}

