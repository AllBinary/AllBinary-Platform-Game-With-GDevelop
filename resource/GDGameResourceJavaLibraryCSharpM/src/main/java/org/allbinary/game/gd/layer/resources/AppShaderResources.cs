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

using System;
using System.Linq;

namespace org.allbinary.game.gd.layer.resources;

public class AppShaderResources
{
    private static readonly AppShaderResources instance = new AppShaderResources();
    public static AppShaderResources getInstance()
    {
        return AppShaderResources.instance;
    }

    public readonly string LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = "like2_fixed_pipeline_lighting_vertex_shader_glsl";
    public readonly string LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = "like2_fixed_pipeline_lighting_fragment_shader_glsl";
    private readonly string[] VERTEX_ARRAY;
    private readonly string[] FRAGMENT_ARRAY;
    public virtual string getVertexShader(int shaderIndex)
    {
        return this.VERTEX_ARRAY[shaderIndex];
    }

    public virtual string getFragmentShader(int shaderIndex)
    {
        return this.FRAGMENT_ARRAY[shaderIndex];
    }

    public AppShaderResources()
    {
        this.VERTEX_ARRAY = new string[] { this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER };
        this.FRAGMENT_ARRAY = new string[] { this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER };
    }

}

