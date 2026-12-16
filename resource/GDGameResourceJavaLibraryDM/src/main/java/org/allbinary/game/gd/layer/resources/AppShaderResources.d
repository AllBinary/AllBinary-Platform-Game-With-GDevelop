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
module org_allbinary_game_gd_layer_resources_AppShaderResources;

import jall;

class AppShaderResources : JObjectBase
{
    string LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl";
    string LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl";
    private string[] VERTEX_ARRAY;
    private string[] FRAGMENT_ARRAY;
    private static __gshared AppShaderResources jcell_instance;
    private static ref AppShaderResources instance() { jclinit(); return jcell_instance; }
private static __gshared bool jclinitDone;
static synchronized void jclinit()
{
    if (jclinitDone) { return; }
    jclinitDone = true;
    jcell_instance = new AppShaderResources();
}

// Java field initializers and instance initializer blocks run after the super constructor
private void jfields_AppShaderResources()
{
    this.VERTEX_ARRAY = jtyped(cast(string[])[this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER]);
    this.FRAGMENT_ARRAY = jtyped(cast(string[])[this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER]);
}

this()
{
    this.jfields_AppShaderResources();
}
    

    static AppShaderResources getInstance()
    {
        return AppShaderResources.instance;
    }
    

    string getVertexShader(int shaderIndex)
    {
        return this.VERTEX_ARRAY[shaderIndex];
    }
    

    string getFragmentShader(int shaderIndex)
    {
        return this.FRAGMENT_ARRAY[shaderIndex];
    }
}

