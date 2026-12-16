/*  * AllBinary Open License Version 1  * Copyright (c) 2025 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.game.gd.layer.resources


/**  *  * @author User  */
class AppShaderResources {
    import _root_.org.allbinary.game.gd.layer.resources.AppShaderResources.{*}

    //    public final String SIMPLE_VERTEX_SHADER_GSN = "simple_vertex_shader_gsn_glsl";
    val LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER : String = "like2_fixed_pipeline_lighting_vertex_shader_glsl"

    //    public final String SIMPLE_TEXTURE_FRAGMENT_SHADER_GSN = "simple_texture_fragment_shader_gsn_glsl";
    val LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER : String = "like2_fixed_pipeline_lighting_fragment_shader_glsl"

    //shadow_vertex_pre_shader_glsl
    private val VERTEX_ARRAY : Array[String] = Array[String](this.LIKE2_FIXED_PIPLINE_LIGHTING_VERTEX_SHADER)

    private val FRAGMENT_ARRAY : Array[String] = Array[String](this.LIKE2_FIXED_PIPLINE_LIGHTING_FRAGMENT_SHADER)

    def getVertexShader(shaderIndex : Int) : String = {
        //        return this.SIMPLE_VERTEX_SHADER_110_COMPATIBILITY;
        return this.VERTEX_ARRAY(shaderIndex)
    }

    def getFragmentShader(shaderIndex : Int) : String = {
        //        return this.SIMPLE_FRAGMENT_SHADER_110_COMPATIBILITY;
        return this.FRAGMENT_ARRAY(shaderIndex)
    }

}

object AppShaderResources {
    private val instance : AppShaderResources = new AppShaderResources()

    /**      * @return the instance      */
    def getInstance() : AppShaderResources = {
        return AppShaderResources.instance
    }

}


