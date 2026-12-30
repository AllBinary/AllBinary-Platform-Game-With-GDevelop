/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.game.gd.layer.resources

::AppShaderResources <- class(::JObject) {
    static jclassname = "AppShaderResources";
    static jpackage = "org.allbinary.game.gd.layer.resources";
    static jinterfaces = " ";
    static jclinitstate = [0, "AppShaderResources"];
    LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = null;
    LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = null;
    VERTEX_ARRAY = null;
    FRAGMENT_ARRAY = null;

    function initFields_AppShaderResources() {
        this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl";
        this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl";
        this.VERTEX_ARRAY = [this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER];
        this.FRAGMENT_ARRAY = [this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER];
    }

    function jinit_AppShaderResources_0() {
        if (::AppShaderResources.jclinitstate[0] != 3) ::jclinit(::AppShaderResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AppShaderResources();
        return this;
    }
    function staticGet_instance() {
        if (::AppShaderResources.jclinitstate[0] != 3) {
            ::jclinit(::AppShaderResources);
            if (!("AppShaderResources.instance" in ::jstatic)) {
                ::jstatic["AppShaderResources.instance"] <- null;
                ::jstatic["AppShaderResources.instance"] <- ::AppShaderResources().jinit_AppShaderResources_0();
            }
        }
        return ::jstatic["AppShaderResources.instance"];
    }
    function staticSet_instance(value) {
        if (::AppShaderResources.jclinitstate[0] != 3) ::jclinit(::AppShaderResources);
        ::jstatic["AppShaderResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AppShaderResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AppShaderResources.staticGet_instance();
    }
    

    function getVertexShader_1(shaderIndex) {
        return this.VERTEX_ARRAY[shaderIndex];
    }
    

    function getFragmentShader_1(shaderIndex) {
        return this.FRAGMENT_ARRAY[shaderIndex];
    }
}


