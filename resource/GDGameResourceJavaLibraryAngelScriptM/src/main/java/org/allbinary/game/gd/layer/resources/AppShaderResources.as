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

class AppShaderResources : JObjectBase
{
    string LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER;
    string LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER;
    string[]@ VERTEX_ARRAY_AppShaderResources;
    string[]@ FRAGMENT_ARRAY_AppShaderResources;

    // Java field initializers run after the super constructor
    void jfields_AppShaderResources()
    {
    this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl";
    this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl";
    @this.VERTEX_ARRAY_AppShaderResources = array<string> = {this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER};
    @this.FRAGMENT_ARRAY_AppShaderResources = array<string> = {this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER};
    }

    AppShaderResources@ jinit_AppShaderResources()
    {
        this.jfields_AppShaderResources();
        return this;
    }
    

    string getVertexShader(int shaderIndex)
    {
        return this.VERTEX_ARRAY_AppShaderResources[shaderIndex];
    }
    

    string getFragmentShader(int shaderIndex)
    {
        return this.FRAGMENT_ARRAY_AppShaderResources[shaderIndex];
    }
}

namespace AppShaderResources
{

    bool jclinitDone;
    void jclinit()
    {
        if (jclinitDone) { return; }
        jclinitDone = true;
        @jcell_instance = AppShaderResources().jinit_AppShaderResources();
    }

    AppShaderResources@ jcell_instance;
    AppShaderResources@ get_instance() property { jclinit(); return jcell_instance; }
    void set_instance(AppShaderResources@ value) property { jclinit(); @jcell_instance = value; }
    

    AppShaderResources@ getInstance()
    {
        return AppShaderResources::instance;
    }
}

