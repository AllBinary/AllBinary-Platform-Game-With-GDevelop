/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.gd.layer.resources;


/**  *  * @author User  */
@groovy.transform.CompileStatic
public class AppShaderResources {
    private static final AppShaderResources instance = new AppShaderResources();

    /**      * @return the instance      */
    public static AppShaderResources getInstance() {
        return AppShaderResources.instance;
    }

    //    public final String SIMPLE_VERTEX_SHADER_GSN = "simple_vertex_shader_gsn_glsl";
    public final String LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER = 'like2_fixed_pipeline_lighting_vertex_shader_glsl';

    //    public final String SIMPLE_TEXTURE_FRAGMENT_SHADER_GSN = "simple_texture_fragment_shader_gsn_glsl";
    public final String LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER = 'like2_fixed_pipeline_lighting_fragment_shader_glsl';

    //shadow_vertex_pre_shader_glsl
    private final String[] VERTEX_ARRAY = new String[] {this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER};

    private final String[] FRAGMENT_ARRAY = new String[] {this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER};

    public String getVertexShader(final int shaderIndex) {
        //        return this.SIMPLE_VERTEX_SHADER_110_COMPATIBILITY;
        return this.VERTEX_ARRAY[shaderIndex];
    }

    public String getFragmentShader(final int shaderIndex) {
        //        return this.SIMPLE_FRAGMENT_SHADER_110_COMPATIBILITY;
        return this.FRAGMENT_ARRAY[shaderIndex];
    }

}


